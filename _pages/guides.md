---
layout: page
title: "Minecraft Server Guides for Console"
nav_title: Guides
nav_order: 4
nav_title: Servers
include_in_header: true
description: "Step-by-step guides for joining specific Minecraft Bedrock servers from PS5, Xbox and Switch with BedrockTogether, plus Aternos hosting."
permalink: /guides/
seo:
  type: WebPage
---

# Minecraft server guides for console

Each guide gives the verified address and port, the steps for your console and what to do
if the join fails. For general help, see the console guides for
[Xbox](/how-to-join-minecraft-server-xbox/),
[PlayStation](/how-to-join-minecraft-server-playstation/) and
[Nintendo Switch](/how-to-join-minecraft-server-nintendo-switch/), or
[troubleshooting](/troubleshooting/).

{%- assign guide_servers = site.data.servers | where: "published", true -%}
<div class="compatTableWrap guideTableWrap">
<table class="compatTable guideTable">
	<caption>Server guides: Bedrock address, port and consoles</caption>
	<thead>
		<tr>
			<th scope="col">Server</th>
			<th scope="col">Bedrock address</th>
			<th scope="col">Port</th>
			<th scope="col">Consoles</th>
			<th scope="col">Last checked</th>
		</tr>
	</thead>
	<tbody>
	{%- for g in guide_servers %}
		<tr>
			<th scope="row">{% if g.kind == "host" %}<a href="{{ '/guides/' | append: g.slug | append: '/' | relative_url }}">{{ g.name }}</a>{% else %}<a href="{{ '/servers/' | append: g.slug | append: '/' | relative_url }}">{{ g.name }}</a>{% endif %}</th>
			{%- if g.kind == "host" %}
			<td>Your own (Aternos Server page)</td>
			<td>Shown on the Server page (Geyser: 19132)</td>
			{%- else %}
			<td><code>{{ g.bedrock_address }}</code></td>
			<td><code>{{ g.bedrock_port }}</code></td>
			{%- endif %}
			<td>{% for c in g.consoles %}{% case c %}{% when "xbox" %}Xbox{% when "playstation" %}PlayStation{% when "switch" %}Switch{% else %}{{ c }}{% endcase %}{% unless forloop.last %}, {% endunless %}{% endfor %}</td>
			<td>{{ g.checked | date: "%-d %B %Y" }}</td>
		</tr>
	{%- endfor %}
	</tbody>
</table>
</div>

Every console needs its online multiplayer subscription ([details](/faq/#subscription)).

To join, copy the address and port into BedrockTogether's **LAN** tab, then find the game
under **Play → Worlds** in Minecraft on Xbox, PlayStation and Switch.
