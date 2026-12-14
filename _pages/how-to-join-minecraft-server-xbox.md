---
layout: page
title: How to Join a Minecraft Server on Xbox
nav_title: Xbox
nav_order: 1
include_in_header: true
description: "Join any Minecraft Bedrock server on Xbox One, Series S and Series X. BedrockTogether makes the server appear as a LAN game — no PC, no DNS changes, no router settings."
seo:
  type: Article
---

# How to Join a Minecraft Server on Xbox

Minecraft Bedrock Edition on Xbox has no "Add Server" button. The console will only
show you featured partner servers — but it *will* show any Minecraft world running on
your local network. BedrockTogether uses that: it runs on your phone, pretends to be a
LAN world, and transfers you to the real server the moment you join.

No PC. No DNS rerouting. No router configuration.

**Works on:** Xbox One, Xbox One S, Xbox One X, Xbox Series S, Xbox Series X.

## What you need

* An Xbox with Minecraft Bedrock Edition
* An iPhone, iPad or Android phone with [BedrockTogether](#get-the-app) installed
* Both devices on **the same Wi-Fi network**
* Minecraft **1.26.70 or newer**, and Android 8.0+ or iOS 15+ on your phone
* **An Xbox Game Pass membership that includes online multiplayer** (needed to join servers)
* The server's **IP address and port** (most Bedrock servers use port `19132`)

## Step by step

1. **Connect your phone and your Xbox to the same Wi-Fi.** This is the step people get
   wrong most often — a guest network, or a phone still on mobile data, will not work.
2. **Open BedrockTogether** and stay on the **LAN** tab.
3. **Type the server address** into the IP field and the port into the port field.
   If the server lists no port, use `19132`.
4. **Tap "Watch Ad and Run"** (in Pro: "Run"). The app confirms: *Server is running and will transfer
   to <span>&lt;ip&gt;:&lt;port&gt;</span>*. Leave the app open and your phone awake for now.
5. **On your Xbox, start Minecraft** and open the **Play** menu, then the **Worlds**
   tab. Your server appears there as a joinable LAN game.
6. **Select it.** You will be transferred straight to the real server.

Once you are in the server and playing, you can close the app on your phone.

## If the server does not appear

The usual causes are the phone and console being on different networks, client
isolation switched on in the router, or the app being put to sleep in the background.
Each of those has a fix in [the LAN game does not appear](/troubleshooting/#lan-game-missing). If the game appears but the join fails, see [the join fails](/troubleshooting/#join-fails).

## Frequently asked

**Do I need a PC?** No. The phone does everything the PC used to do.

**Do I need to change my Xbox DNS settings?** No. Older guides told you to point your
console's DNS at a third-party server. BedrockTogether does not use DNS at all, so
there is nothing to change and nothing to undo.

**Will this get me banned?** The LAN method uses Minecraft's ordinary local-network
discovery — the same mechanism as playing on a world hosted by someone in your house.
See the [FAQ](/faq/) for the separate warning that applies to the Android Friends
method.

**Can my friends join too?** Each player runs BedrockTogether on their own phone and
joins the same server address.

**LAN not showing up?** On Android the beta [Friends method](/how-to-join-minecraft-server-nintendo-switch/#read-this-before-you-start) is an alternative. It needs a separate Microsoft account because the account you sign in with could be banned. Read the warning first.

**Joining a specific server?** See the [server guides](/guides/), for example
[OPBlocks](/servers/opblocks/) or [Aternos](/guides/aternos/). After a Minecraft update,
see [troubleshooting](/troubleshooting/#after-minecraft-update).

## Get the app

BedrockTogether is free on the App Store and Google Play. BedrockTogether Pro removes
ads (one-time payment): on Android it is a separate app on
[Google Play]({{ site.playstore_pro_link }}), on iOS an in-app purchase under
**Info → Ad-free Version**.

See also: [PlayStation guide](/how-to-join-minecraft-server-playstation/) ·
[Nintendo Switch guide](/how-to-join-minecraft-server-nintendo-switch/) ·
[Troubleshooting](/troubleshooting/) · [FAQ](/faq/)

*BedrockTogether is not affiliated with or endorsed by Microsoft, Mojang or Xbox.*
