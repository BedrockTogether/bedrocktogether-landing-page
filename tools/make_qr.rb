#!/usr/bin/env ruby
# frozen_string_literal: true

# Writes the QR images for every share link in _data/servers.yml (join_link: true):
#   assets/qr/<slug>.svg  shown on desktop next to the join card, lazy-loaded
#   assets/qr/<slug>.png  600 px, the owner kit's download
# Each encodes https://bedrocktogether.net/join/<slug>/ and nothing else. Generated here,
# committed, never at request time and never by a third-party service. The SVG carries the
# URL in data-url so tools/validate_site.rb can check it still matches the record.
#
#   gem install rqrcode     (once; or: gem install -i /some/dir rqrcode && GEM_PATH=/some/dir ...)
#   ruby tools/make_qr.rb [--check]
#
# --check writes nothing and exits non-zero if any image is missing or stale.

require "yaml"
require "date"
require "rqrcode"

SITE_URL = "https://bedrocktogether.net"
repo = File.expand_path("..", __dir__)
check = ARGV.include?("--check")
records = YAML.safe_load(File.read(File.join(repo, "_data", "servers.yml")), permitted_classes: [Date, Time])
out_dir = File.join(repo, "assets", "qr")
Dir.mkdir(out_dir) unless Dir.exist?(out_dir)

stale = []
records.select { |r| r["published"] == true && r["kind"] == "server" && r["join_link"] == true }.each do |r|
  slug = r["slug"]
  abort "bad slug #{slug.inspect}" unless slug =~ /\A[a-z0-9-]+\z/
  url = "#{SITE_URL}/join/#{slug}/"
  qr = RQRCode::QRCode.new(url, level: :m)
  svg = qr.as_svg(module_size: 4, offset: 16, color: "000", shape_rendering: "crispEdges", use_path: true, viewbox: true, standalone: true)
  svg = svg.sub("<svg ", %(<svg data-url="#{url}" role="img" aria-label="QR code for #{url}" ))
  svg = svg.sub(/(<svg[^>]*>)/, "\\1<title>QR code for #{url}</title>")
  png = qr.as_png(size: 600, border_modules: 4, color: "black", fill: "white").to_s

  svg_path = File.join(out_dir, "#{slug}.svg")
  png_path = File.join(out_dir, "#{slug}.png")
  if check
    stale << svg_path unless File.exist?(svg_path) && File.read(svg_path) == svg
    stale << png_path unless File.exist?(png_path)
  else
    File.write(svg_path, svg)
    File.binwrite(png_path, png)
    puts "wrote #{slug}: #{url}"
  end
end
if check
  abort "stale or missing QR images (run ruby tools/make_qr.rb):\n  #{stale.join("\n  ")}" unless stale.empty?
  puts "QR images up to date"
end
