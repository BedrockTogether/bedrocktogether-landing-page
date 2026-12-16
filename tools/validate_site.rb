#!/usr/bin/env ruby
# frozen_string_literal: true

# Validates the server-guide data and the built Jekyll site. Ruby stdlib only.
#
#   ruby tools/validate_site.rb <built _site dir> [--data path/to/servers.yml] [--repo path]
#
# Exits non-zero on any failure. --data and --repo exist for tools/test_validate.sh.

require "yaml"
require "date"
require "set"
require "uri"

SITE_URL = "https://bedrocktogether.net"
CONSOLES = %w[xbox playstation switch].freeze
HOSTNAME = /\A(?=.{1,253}\z)[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?(\.[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?)*\z/i.freeze
SLUG = /\A[a-z0-9-]+\z/.freeze

site_dir = nil
repo = File.expand_path("..", __dir__)
data_path = nil
args = ARGV.dup
until args.empty?
  a = args.shift
  case a
  when "--data" then data_path = args.shift
  when "--repo" then repo = File.expand_path(args.shift)
  else site_dir = File.expand_path(a)
  end
end
abort "usage: validate_site.rb <built site dir> [--data file] [--repo dir]" unless site_dir && Dir.exist?(site_dir)
data_path ||= File.join(repo, "_data", "servers.yml")

$errors = []
def fail!(msg)
  $errors << msg
end

def load_yaml(path)
  YAML.safe_load(File.read(path), permitted_classes: [Date, Time], aliases: true)
rescue StandardError => e
  fail!("cannot read #{path}: #{e.message}")
  nil
end

def present?(v)
  !(v.nil? || (v.respond_to?(:empty?) && v.empty?))
end

# ---------------------------------------------------------------- data checks
records = load_yaml(data_path)
records = [] unless records.is_a?(Array)

slugs = Set.new
records.each_with_index do |r, i|
  tag = "servers.yml[#{i}] #{r.is_a?(Hash) ? r['slug'].inspect : '?'}"
  unless r.is_a?(Hash)
    fail!("#{tag}: record is not a mapping")
    next
  end
  slug = r["slug"]
  if !slug.is_a?(String) || slug !~ SLUG
    fail!("#{tag}: slug must match ^[a-z0-9-]+$")
  elsif !slugs.add?(slug)
    fail!("#{tag}: duplicate slug")
  end
  fail!("#{tag}: published must be true or false") unless [true, false].include?(r["published"])
  Array(r["consoles"]).each do |c|
    fail!("#{tag}: unknown console #{c.inspect}") unless CONSOLES.include?(c)
  end
  fail!("#{tag}: consoles must be a list") unless r["consoles"].nil? || r["consoles"].is_a?(Array)
  fail!("#{tag}: join_link must be true or false") unless [nil, true, false].include?(r["join_link"])
  if r["join_link"] == true && !(r["published"] == true && r["kind"] == "server")
    fail!("#{tag}: join_link needs a published kind: server record (a host has no shared address)")
  end
  fail!("#{tag}: modes must be a list of strings") unless r["modes"].nil? || (r["modes"].is_a?(Array) && r["modes"].all? { |m| m.is_a?(String) && !m.empty? })
  next unless r["published"] == true

  %w[slug name kind summary operator_url source_url source_quote checked consoles].each do |f|
    fail!("#{tag}: published record is missing #{f}") unless present?(r[f])
  end
  fail!("#{tag}: kind must be server or host") unless %w[server host].include?(r["kind"])
  %w[operator_url source_url].each do |f|
    next unless present?(r[f])
    begin
      u = URI.parse(r[f].to_s)
      fail!("#{tag}: #{f} must be an https URL") unless u.is_a?(URI::HTTPS) && present?(u.host)
    rescue URI::InvalidURIError
      fail!("#{tag}: #{f} is not a valid URL")
    end
  end
  d = r["checked"]
  d = (Date.iso8601(d) rescue nil) if d.is_a?(String)
  d = d.to_date if d.is_a?(Time)
  if !d.is_a?(Date)
    fail!("#{tag}: checked is not a valid date")
  elsif d > Date.today
    fail!("#{tag}: checked is in the future")
  end
  if r["kind"] == "server"
    addr = r["bedrock_address"]
    fail!("#{tag}: bedrock_address must be a bare hostname (no scheme, no path)") unless addr.is_a?(String) && addr =~ HOSTNAME
    port = r["bedrock_port"]
    fail!("#{tag}: bedrock_port must be an Integer 1..65535") unless port.is_a?(Integer) && port.between?(1, 65_535)
  elsif r["kind"] == "host"
    fail!("#{tag}: a host record must not have a shared address or port") if present?(r["bedrock_address"]) || present?(r["bedrock_port"])
  end
end

# compatibility data (statuses and enums)
compat_path = File.join(repo, "_data", "compatibility.yml")
compat = File.exist?(compat_path) ? load_yaml(compat_path) : []
Array(compat).each_with_index do |c, i|
  tag = "compatibility.yml[#{i}]"
  fail!("#{tag}: bad app_platform") unless %w[ios android].include?(c["app_platform"])
  fail!("#{tag}: bad console") unless CONSOLES.include?(c["console"])
  fail!("#{tag}: bad method") unless %w[LAN Friends none].include?(c["method"])
  fail!("#{tag}: bad supported") unless %w[yes no beta].include?(c["supported"]) # quoted strings: bare yes/no parse as booleans
  fail!("#{tag}: bad status #{c['status'].inspect}") unless %w[code-verified documented device-tested owner-confirmed].include?(c["status"])
  fail!("#{tag}: account_warning must be true or false") unless [true, false].include?(c["account_warning"])
  fail!("#{tag}: Friends records must carry the account warning") if c["method"] == "Friends" && c["account_warning"] != true
end

# page files <-> records
page_slugs = {}
Dir.glob(File.join(repo, "{_servers,_pages}", "*.md")).sort.each do |f|
  txt = File.read(f)
  next unless txt =~ /\A---\s*\n(.*?)\n---/m
  fm = (YAML.safe_load(Regexp.last_match(1), permitted_classes: [Date, Time], aliases: true) rescue nil)
  next unless fm.is_a?(Hash) && fm["server_slug"]
  page_slugs[fm["server_slug"]] = f
end
page_slugs.each do |slug, f|
  fail!("#{f}: server_slug #{slug.inspect} is not in servers.yml") unless slugs.include?(slug)
end
records.each do |r|
  next unless r.is_a?(Hash) && r["published"] == true
  fail!("published record #{r['slug'].inspect} has no page file with a matching server_slug") unless page_slugs.key?(r["slug"])
end

# ---------------------------------------------------------- built-site checks
drafts = records.select { |r| r.is_a?(Hash) && r["published"] == false && r["slug"].is_a?(String) }.map { |r| r["slug"] }

html_files = Dir.glob(File.join(site_dir, "**", "*.html")).sort
sitemap_file = File.join(site_dir, "sitemap.xml")
sitemap_urls = File.exist?(sitemap_file) ? File.read(sitemap_file).scan(%r{<loc>([^<]+)</loc>}).flatten : (fail!("sitemap.xml missing"); [])

def file_for(site_dir, path)
  path = path.sub(%r{\A/}, "")
  cands = [File.join(site_dir, path)]
  cands << File.join(site_dir, path, "index.html") if path.empty? || path.end_with?("/") || File.extname(path).empty?
  cands.find { |c| File.file?(c) }
end

drafts.each do |slug|
  sitemap_urls.each { |u| fail!("draft #{slug} is in sitemap.xml: #{u}") if u.include?("/#{slug}/") }
  Dir.glob(File.join(site_dir, "**", "*")).each do |p|
    fail!("draft #{slug} has an output path: #{p}") if File.basename(p).start_with?(slug) || p.split("/").include?(slug)
  end
  html_files.each do |f|
    fail!("draft #{slug} is linked from #{f}") if File.read(f) =~ %r{href="[^"]*/(servers|guides)/#{Regexp.escape(slug)}/?["#]}
  end
end

titles = {}
descs = {}
sitemap_urls.each do |u|
  unless u.start_with?(SITE_URL)
    fail!("sitemap URL outside #{SITE_URL}: #{u}")
    next
  end
  path = u.sub(SITE_URL, "")
  fail!("sitemap URL has no trailing slash: #{u}") unless path.end_with?("/")
  fail!("404 page is in the sitemap: #{u}") if path =~ /404/
  f = file_for(site_dir, path)
  unless f
    fail!("sitemap URL has no built file: #{u}")
    next
  end
  h = File.read(f)
  n = h.scan(/<h1[\s>]/).size
  fail!("#{u}: expected exactly one <h1>, found #{n}") unless n == 1
  t = h[%r{<title>(.*?)</title>}m, 1]
  if t.nil? || t.strip.empty? then fail!("#{u}: missing <title>")
  elsif titles[t] then fail!("#{u}: duplicate <title> with #{titles[t]}")
  else titles[t] = u
  end
  desc = h[/<meta name="description" content="([^"]*)"/, 1]
  if desc.nil? || desc.strip.empty? then fail!("#{u}: missing meta description")
  elsif descs[desc] then fail!("#{u}: duplicate meta description with #{descs[desc]}")
  else descs[desc] = u
  end
  canon = h[/<link rel="canonical" href="([^"]*)"/, 1]
  fail!("#{u}: canonical is #{canon.inspect}, expected #{u}") unless canon == u
end
fail!("a 404.html page is expected") unless File.file?(File.join(site_dir, "404.html"))

# internal links, including #fragments
id_cache = {}
ids_for = lambda do |f|
  id_cache[f] ||= File.read(f).scan(/\b(?:id|name)="([^"]+)"/).flatten.to_set
end
# every published server record is a row in the built /guides/ table
published_records = records.select { |r| r.is_a?(Hash) && r["published"] == true }
guides_html = file_for(site_dir, "/guides/")
if guides_html.nil?
  fail!("built /guides/index.html is missing")
else
  gh = File.read(guides_html)
  published_records.each do |r|
    row = gh.scan(%r{<tr>\s*<th scope="row">(.*?)</th>}m).flatten.find { |c| c.include?(">#{r['name']}</a>") }
    fail!("/guides/ table has no row for published server #{r['slug']}") unless row
  end
end
# HTML that markdown escaped into visible text (e.g. a <div> glued to a paragraph)
html_files.each do |f|
  # textarea contents are shown as source on purpose (the owner kit's HTML snippet)
  hit = File.read(f).gsub(%r{<textarea\b.*?</textarea>}m, "")[/&lt;\/?(div|table|section|nav|aside|ul|ol|p|a)[\s&]/]
  fail!("#{f.sub(site_dir, '')}: escaped HTML tag shown as text: #{hit}") if hit
end

# rendered compatibility tables: one cell per platform, no unmatched rows
html_files.each do |f|
  File.read(f).scan(%r{<table class="compatTable">.*?</table>}m).each do |tbl|
    rel = f.sub(site_dir, "")
    fail!("#{rel}: compatibility table has an unmatched cell (Not listed)") if tbl.include?("Not listed")
    tbl.scan(%r{<tr>.*?</tr>}m).each do |row|
      cells = row.scan(/<t[hd][\s>]/).size
      fail!("#{rel}: compatibility table row has #{cells} cells, expected 3") unless cells == 3
    end
  end
end

html_files.each do |f|
  page_dir = File.dirname(f)
  rel_page = "/" + f.sub(site_dir + "/", "").sub(/index\.html\z/, "")
  File.read(f).scan(/<a\s[^>]*?href="([^"]*)"/).flatten.each do |href|
    next if href.empty? || href =~ %r{\A([a-z][a-z0-9+.-]*:|//)}i
    pth, frag = href.split("#", 2)
    pth = pth.to_s.split("?", 2)[0].to_s
    target =
      if pth.empty? then f
      elsif pth.start_with?("/") then file_for(site_dir, pth)
      else file_for(site_dir, File.expand_path(pth, "/" + File.dirname(rel_page + "x").sub(%r{\A/}, "")).to_s)
      end
    unless target
      fail!("#{rel_page}: broken internal link #{href}")
      next
    end
    next if frag.nil? || frag.empty?
    next unless target.end_with?(".html")
    fail!("#{rel_page}: link #{href} points to a missing #fragment") unless ids_for.call(target).include?(URI.decode_www_form_component(frag))
  end
end

# ------------------------------------------------------------- share links (/join/)
joinable = records.select { |r| r.is_a?(Hash) && r["published"] == true && r["kind"] == "server" && r["join_link"] == true }
join_slugs = joinable.map { |r| r["slug"] }.to_set
join_pages = {}
Dir.glob(File.join(repo, "_join", "*.md")).sort.each do |f|
  fm = File.read(f)[/\A---\s*\n(.*?)\n---/m, 1]
  fm = fm && (YAML.safe_load(fm, permitted_classes: [Date, Time]) rescue nil)
  slug = fm.is_a?(Hash) ? fm["join_slug"] : nil
  fail!("#{f}: join_slug #{slug.inspect} is not a record with join_link: true") unless join_slugs.include?(slug)
  fail!("#{f}: file name must be <join_slug>.md") unless File.basename(f, ".md") == slug
  fail!("#{f}: a join page must set noindex: true and sitemap: false") unless fm.is_a?(Hash) && fm["noindex"] == true && fm["sitemap"] == false
  join_pages[slug] = f
end
joinable.each do |r|
  slug = r["slug"]
  url = "#{SITE_URL}/join/#{slug}/"
  fail!("join_link record #{slug}: no _join/#{slug}.md") unless join_pages.key?(slug)
  svg = File.join(repo, "assets", "qr", "#{slug}.svg")
  if !File.exist?(svg) then fail!("join_link record #{slug}: assets/qr/#{slug}.svg missing (ruby tools/make_qr.rb)")
  elsif File.read(svg)[/data-url="([^"]*)"/, 1] != url then fail!("assets/qr/#{slug}.svg does not encode #{url} (ruby tools/make_qr.rb)")
  end
  fail!("join_link record #{slug}: assets/qr/#{slug}.png missing") unless File.exist?(File.join(repo, "assets", "qr", "#{slug}.png"))
  built = file_for(site_dir, "/join/#{slug}/")
  if built.nil?
    fail!("built /join/#{slug}/ is missing")
  else
    h = File.read(built)
    fail!("/join/#{slug}/ is not noindex") unless h.include?('<meta name="robots" content="noindex">')
    fail!("/join/#{slug}/ does not link to its guide") unless h.include?(%(href="/servers/#{slug}/"))
    fail!("/join/#{slug}/ does not show the record's address") unless h.include?(">#{r['bedrock_address']}</code>")
  end
end
Dir.glob(File.join(site_dir, "join", "*")).each do |d|
  slug = File.basename(d)
  fail!("built /join/#{slug}/ has no join_link record (withdrawn links must not be built)") unless join_slugs.include?(slug)
end
sitemap_urls.each { |u| fail!("share link in sitemap: #{u}") if u.include?("/join/") || u.include?("/connect/") }
connect = file_for(site_dir, "/connect/")
if connect.nil?
  fail!("built /connect/ is missing")
else
  ch = File.read(connect)
  fail!("/connect/ is not noindex") unless ch.include?('<meta name="robots" content="noindex">')
  fail!("/connect/ must warn that the server is not checked") unless ch.include?("Not checked by BedrockTogether")
end
# registry for the apps: exactly the joinable records, with their values
api = File.join(site_dir, "api", "servers.json")
if !File.exist?(api)
  fail!("built /api/servers.json is missing")
else
  begin
    require "json"
    j = JSON.parse(File.read(api))
    got = Array(j["servers"]).map { |x| [x["slug"], x["name"], x["address"], x["port"]] }.sort
    want = joinable.map { |r| [r["slug"], r["name"], r["bedrock_address"], r["bedrock_port"]] }.sort
    fail!("/api/servers.json does not match the join_link records: #{got.inspect} vs #{want.inspect}") unless got == want
    fail!("/api/servers.json version must be 1") unless j["version"] == 1
  rescue JSON::ParserError => e
    fail!("/api/servers.json is not valid JSON: #{e.message}")
  end
end
aasa = File.join(site_dir, ".well-known", "apple-app-site-association")
if !File.exist?(aasa)
  fail!("built /.well-known/apple-app-site-association is missing")
else
  begin
    a = JSON.parse(File.read(aasa))
    comps = a.dig("applinks", "details").to_a.flat_map { |d| d["components"].to_a.map { |c| c["/"] } }
    fail!("apple-app-site-association must only claim /join/ and /connect/ paths: #{comps.inspect}") if comps.empty? || comps.any? { |c| !c.to_s.start_with?("/join/", "/connect/") }
  rescue JSON::ParserError => e
    fail!("apple-app-site-association is not valid JSON: #{e.message}")
  end
end

if $errors.empty?
  puts "validate_site: OK (#{records.size} server records, #{sitemap_urls.size} sitemap pages, #{html_files.size} html files)"
else
  warn "validate_site: #{$errors.size} problem(s)"
  $errors.each { |e| warn " - #{e}" }
  exit 1
end
