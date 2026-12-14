---
layout: page
title: BedrockTogether Troubleshooting
nav_title: Troubleshooting
nav_order: 5
include_in_header: true
description: "Server not showing up in Minecraft? Kicked out on join? Fixes for the most common BedrockTogether problems on Xbox, PlayStation and Nintendo Switch."
seo:
  type: WebPage
---

# Troubleshooting

Start here before contacting support. Almost every report we get is one of the four
cases below. Pick the one that matches what you see:

* [The LAN game does not appear](#lan-game-missing)
* [The game is visible but the join fails](#join-fails)
* [The Friends broadcast is missing (Android)](#friends-broadcast-missing)
* [It stopped working after a Minecraft update](#after-minecraft-update)

## The LAN game does not appear {#lan-game-missing}
<a id="the-server-does-not-show-up-in-the-worlds-tab"></a>

This is the most common problem, and it is almost always the network rather than the
app. It applies to the LAN method on Xbox, PlayStation and Nintendo Switch.

**First check:** the phone and the console must really be on the same network. Not just
"both on Wi-Fi at home". Many routers broadcast a main network and a **guest network**
under different names, and devices on the guest network cannot see each other. Check
the exact network name on both devices. If your phone is on mobile data, or on a VPN,
the console will not see it either, so turn the VPN off.

**Expected result:** after you tap "Watch Ad and Run" (in Pro: "Run"), the server is
listed in Minecraft under **Play**, then the **Worlds** tab, as a LAN game.

**Next step:** work through these in order.

* **Check your router is not isolating clients.** Look in your router settings for *AP
  isolation*, *client isolation*, *Wireless isolation* or *Guest mode* and turn it off
  for the network both devices use. This is on by default on a lot of hotel, dorm and
  campus Wi-Fi, and you usually cannot change it there. On Android you can try the
  [Friends method](/how-to-join-minecraft-server-nintendo-switch/#read-this-before-you-start) instead, which does
  not rely on the local network. It is beta and works on Xbox, PlayStation and Switch,
  but it carries an account-ban warning.
* **Keep the app open and on screen.** The app stops the LAN world as soon as it leaves
  the screen. If you locked your phone or switched to another app, the LAN world
  disappears. Keep BedrockTogether open and the screen awake until you are in the
  server. After that you can close it.
* **Check "Visible to LAN Players" in Minecraft.** In Minecraft's multiplayer settings,
  make sure **Visible to LAN Players** is turned ON.
* **On iOS, check the Local Network permission.** iOS asks once for permission to find
  devices on your local network. If you tapped "Don't Allow", nothing will ever show up.
  Fix it in **Settings → BedrockTogether → Local Network**.
* **On Nintendo Switch, look under Play, Worlds.** The Switch shows the LAN game in the
  same **Worlds** tab as Xbox and PlayStation, with the phone on the same Wi-Fi. See the
  [Switch guide](/how-to-join-minecraft-server-nintendo-switch/).
* **The app says the port is already in use.** The LAN world is advertised from your
  phone on UDP port `7551`, and only one app can use it at a time. Fully close Minecraft
  on that device and any other server apps, then start BedrockTogether again.
* **Check your Minecraft version.** BedrockTogether supports Minecraft **1.26.70 and
  newer**. See [after a Minecraft update](#after-minecraft-update).

Still no game? Follow the console guide: [Xbox](/how-to-join-minecraft-server-xbox/) or
[PlayStation](/how-to-join-minecraft-server-playstation/), then ask on the
[Discord]({{ site.discord_link }}).

## The game is visible but the join fails {#join-fails}
<a id="the-server-appears-but-i-get-kicked-out-when-i-join"></a>
<a id="i-get-unable-to-connect-to-world"></a>
<a id="sorry-we-couldnt-validate-your-login"></a>
<a id="minecraft-keeps-locating-server"></a>

Your console found the LAN game. If joining fails, check the address, port and game
version, then work through the causes below. Seeing the game only shows that the console
found it; the transfer to the server happens when you join.

**First check:** the subscription. Without it Minecraft cannot join online servers. Xbox needs an Xbox Game Pass membership that includes online multiplayer, PlayStation needs PlayStation Plus, and Nintendo Switch needs Nintendo Switch Online.

Next, the address and port you entered in the app. Most Bedrock servers use
`19132`. If the server publishes a different port, it must be entered exactly.

**Expected result:** you are transferred straight to the real server. If the server
is offline or refuses you, the join fails instead.

**Next step:** go through the causes below.

* **The server is offline** or is refusing connections. Try it from another device.
* **The server is on a different Minecraft version.** After Mojang ships a new Bedrock
  release, servers need a few days to catch up. If Minecraft on your console just
  updated and the server has not, or the other way round, connections fail until both
  sides match.
* **The server has a whitelist** and your account is not on it.
* **"Unable to connect to world".** This is the generic Minecraft message for "the
  transfer target refused me", so it points at the destination server rather than at the
  app. The app's own help also suggests setting your skin to Alex or Steve, restarting
  Minecraft, restarting your router, or logging in with a different Microsoft account.
  On PlayStation, go to your console **Settings → Account management → Restore
  Licenses**.
* **"Sorry, we couldn't validate your login".** Restart Minecraft, or log in to a
  different Microsoft account.
* **Minecraft keeps "locating server".** Try a different server.

See the console guide for the steps: [Xbox](/how-to-join-minecraft-server-xbox/),
[PlayStation](/how-to-join-minecraft-server-playstation/) or
[Switch](/how-to-join-minecraft-server-nintendo-switch/). If it still fails, ask on the
[Discord]({{ site.discord_link }}).

## The Friends broadcast is missing (Android) {#friends-broadcast-missing}
<a id="broadcast-problems-friends-tab-android"></a>

The Xbox Live Friends broadcast is an **Android-only** alternative to LAN and still beta. On
iPhone and iPad use the LAN method. Remember the warning: sign in only with a **separate** Microsoft
account, never your main one, because the account you sign in with could be banned.

**First check:** the broadcasting gamertag has to be a friend of the account you play on.
Add it from your console first.

**Expected result:** while the broadcast is running, the app accepts friend requests
automatically (about every 20 seconds), and the game appears in Minecraft's **Friends**
tab on your console.

**Next step:** match what the app shows.

* **"Your Microsoft account doesn't have an Xbox profile."** Open `xbox.com`, sign in
  with that same account, choose a gamertag, then broadcast again.
* **The broadcast account got banned.** Do not reuse it. Sign out and use another
  separate account. This is why the app warns you never to sign in with your main one.
* **"Broadcasting is temporarily unavailable."** A server-side outage on our end. Try
  again later.
* **A message about a guardian, an unfinished account step, your region, or too many
  devices.** The app shows the reason: a guardian must allow online play at
  `account.microsoft.com/family`; finish any pending step at `account.microsoft.com`;
  Xbox Live may not be available in your country; or sign out on another device.
* **"Your sign-in expired."** Sign out and sign in again.
* **The broadcast stopped.** Keep the app open and on screen until you are in the
  server. The broadcast stops when the app leaves the screen. Allowing notifications
  does not keep it running.

Steps and the account warning are in the [Switch guide's Friends section](/how-to-join-minecraft-server-nintendo-switch/).
If the broadcast still does not show, ask on the [Discord]({{ site.discord_link }}).

## It stopped working after a Minecraft update {#after-minecraft-update}

**First check:** BedrockTogether supports Minecraft **1.26.70 and newer**, and older
console clients are rejected. Update Minecraft on your console to the latest version, and
update BedrockTogether from the App Store or Google Play.

**Expected result:** the LAN game (or the Friends broadcast) appears again and the join
works.

**Next step:** if the console and app are current but the join still fails, the server
may not have caught up with the new Bedrock release yet. Servers need a few days after
Mojang ships a release; connections fail until both sides match. Try another server to
confirm. Then see [the game is visible but the join fails](#join-fails) or ask on the
[Discord]({{ site.discord_link }}), and see the [Xbox](/how-to-join-minecraft-server-xbox/),
[PlayStation](/how-to-join-minecraft-server-playstation/) or
[Switch](/how-to-join-minecraft-server-nintendo-switch/) guide.

## Ads and the paid version

* **Too many ads while troubleshooting.** BedrockTogether Pro removes them. On Android
  Pro is a separate app on [Google Play]({{ site.playstore_pro_link }}); on iOS it is an
  in-app purchase under **Info → Ad-free Version**. It is a one-time payment, with no
  subscription.
* **"You need premium to save more than 2 servers."** Pro lets you save unlimited
  favourite servers. Pro also hides the Partnered Servers list.

## Diagnostics report

If support asks for a log: open **Info → Diagnostics** (on Android, **Info → Settings → Diagnostics**), turn on **Enable diagnostic
logging**, try joining once, then use **Share diagnostic report**. Reports leave out
credentials, player names and network addresses, are kept on your device for at most 7
days, and nothing is uploaded automatically — you choose whether and where to send it.
Turn logging off again when you are done.

## Requirements

* Android 8.0 or newer, or iOS 15 or newer
* Minecraft 1.26.70 or newer
* The console's online multiplayer subscription. Xbox: an Xbox Game Pass membership that includes online multiplayer. PlayStation: PlayStation Plus. Nintendo Switch: Nintendo Switch Online.

## Still stuck?

Join the [Discord]({{ site.discord_link }}) or email
[{{ site.email_address }}](mailto:{{ site.email_address }}). Please include your
console, your phone's OS, and which method (LAN or Friends) you were using — it saves a
round trip.

See also: [Xbox guide](/how-to-join-minecraft-server-xbox/) ·
[PlayStation guide](/how-to-join-minecraft-server-playstation/) ·
[Switch guide](/how-to-join-minecraft-server-nintendo-switch/) · [FAQ](/faq/)
