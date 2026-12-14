---
layout: page
title: "Minecraft Server Guides for Console"
nav_title: Guides
nav_order: 5.5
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

<ul>
{%- assign guide_servers = site.data.servers | where: "published", true -%}
{%- for g in guide_servers %}
  <li>{% if g.kind == "host" %}<a href="{{ '/guides/' | append: g.slug | append: '/' | relative_url }}">{{ g.name }}</a>{% else %}<a href="{{ '/servers/' | append: g.slug | append: '/' | relative_url }}">{{ g.name }}</a>{% endif %}: {{ g.summary }}</li>
{%- endfor %}
</ul>
