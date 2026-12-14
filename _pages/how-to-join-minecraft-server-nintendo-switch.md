---
layout: page
title: How to Join a Minecraft Server on Nintendo Switch
nav_title: Switch
nav_order: 3
include_in_header: true
description: "Join any Minecraft Bedrock server on Nintendo Switch from your iPhone or Android phone. BedrockTogether shows the server as a LAN game under Play, Worlds. The Android Friends method (beta) is an alternative."
seo:
  type: Article
---

# How to Join a Minecraft Server on Nintendo Switch

<div class="answerBlock" markdown="1">
**Short answer:** yes, on both iPhone and Android. BedrockTogether runs on your phone and shows
your server as a LAN game in Minecraft on Switch, under **Play → Worlds**, exactly as on
Xbox and PlayStation. Your phone and the Switch must be on the same Wi-Fi. On Android, the
**Friends** method (beta) is an alternative, but it needs a separate Microsoft account.
</div>

{% include compatibility.html console="switch" %}

Minecraft on Switch lists LAN games, and BedrockTogether pretends to be one. You join it and
the app transfers you to the real server. No PC, no DNS changes, no router settings.

## What you need

* A Nintendo Switch, Switch Lite or Switch OLED with Minecraft Bedrock Edition
* An iPhone, iPad or Android phone with BedrockTogether installed
* Both devices on **the same Wi-Fi network**
* Minecraft **1.26.70 or newer**, and Android 8.0+ or iOS 15+ on your phone
* **Nintendo Switch Online** (needed to join servers)
* The server's **IP address and port** (most Bedrock servers use port `19132`)

## Step by step (LAN, iPhone and Android)

1. **Connect your phone and your Switch to the same Wi-Fi.** A guest network, or a phone
   still on mobile data, will not work.
2. **Open BedrockTogether** and stay on the **LAN** tab.
3. **Type the server address** into the IP field and the port into the port field.
   If the server lists no port, use `19132`.
4. **Tap "Watch Ad and Run"** (in Pro: "Run"). The app confirms that the server is running.
   Leave the app open and your phone awake for now.
5. **On your Switch, start Minecraft** and open **Play**, then the **Worlds** tab. Your
   server appears there as a joinable LAN game.
6. **Select it.** You will be transferred straight to the real server.

Once you are in the server and playing, you can close the app on your phone.

If the game does not appear, see [the LAN game does not appear](/troubleshooting/#lan-game-missing).

## Does it work on iPhone? {#iphone}

Yes. The LAN method works on iPhone and iPad exactly as on Android. iOS asks for the
**Local Network** permission the first time; allow it. The Friends method below is Android
only, but you do not need it for the Switch.

## Does my phone need the same Wi-Fi? {#same-wifi}

For the LAN method, yes: the phone and the Switch must be on the same Wi-Fi network, with
no VPN on the phone. For the Android Friends method it is not needed, because the
broadcast goes over Xbox Live. We have not yet device-tested that.

## Do I need to keep the app open? {#keep-app-open}

Yes, until you are in the server. Keep BedrockTogether open and on screen while you join
from the Switch: the app stops the LAN game (or the broadcast) when you switch away from
it. Once you are in and playing, you can close the app.

## Android alternative: the Friends method (beta)

If the LAN game does not show up, for example because your Wi-Fi isolates devices, the
Android app (free and Pro) has a **Friends** tab. It broadcasts your server over Xbox Live
so that it appears in Minecraft's in-game **Friends** tab. It is still marked **BETA** and
can be switched off remotely. It is not in the iPhone and iPad app.

### Read this before you start {#read-this-before-you-start}

> **Use a separate Microsoft account. Not your main one.**
>
> Broadcasting to Xbox Live works by emulating a game client. This may break Xbox
> Live's terms of service, and **the account you sign in with could be banned.** Sign
> in with a different Microsoft / Xbox account than the one you play Minecraft on.
>
> This is the same warning the app shows you before sign-in. We would rather you read
> it twice than lose an account you care about.

If that trade-off is not acceptable to you, do not use this method. LAN carries no such
caveat.

### What you need for Friends

* An Android phone (Android 8.0 or newer) with BedrockTogether installed
* **A throwaway Microsoft account** with an Xbox profile (gamertag) on it
* The server's IP address and port

### Steps for Friends

1. **Open BedrockTogether** and switch to the **Friends** tab.
2. **Enter the server IP and port** you want to play on.
3. **Tap "Sign in and Broadcast".** Read the warning, then continue.
4. **Sign in with your separate Microsoft account.** The app shows a code and opens the
   Microsoft sign-in page with the code already filled in. Sign in there, then come
   back to the app.
5. **If you are told the account has no gamertag:** open `xbox.com`, sign in with that
   same account, pick a gamertag, then return to the app and broadcast again.
6. **Tap "Broadcast to Friends".**
7. **On your Switch, open Minecraft** → **Play** → the **Friends** tab. The broadcast
   account's game appears there. Join it and you will be transferred to the server.

Tap **Stop Broadcast** in the app when you are finished.

### Notes and limits for Friends

* **The account must be a friend of the account you play on.** Add the broadcast
  gamertag as a friend from your Switch first, otherwise its game will not be listed.
  While the broadcast runs, the app accepts friend requests automatically (about every
  20 seconds), so give it a moment after you send one.
* **The free app shows a rewarded ad before the broadcast starts.** BedrockTogether Pro
  does not.
* **Some accounts cannot broadcast.** The app tells you if a guardian must allow online
  play (`account.microsoft.com/family`), if the account has an unfinished step, if Xbox
  Live is unavailable in your country, or if the account is signed in on too many
  devices.
* **It is beta.** Broadcasting is occasionally unavailable; the app will tell you when
  that happens.
* **If the account does get banned,** do not reuse it. Sign out and use another
  separate account.

## Frequently asked

**Do I need an extra account?** Not for LAN. Only the Android Friends method needs a
separate Microsoft account.

**Will this get me banned?** The LAN method uses Minecraft's ordinary local-network
discovery. The Friends warning is about the account doing the *broadcasting*, which is
the one running inside the app. That is why it should never be your main account.

**Joining a specific server?** See the [server guides](/guides/) for OPBlocks, DonutSMP
and Aternos, or the [troubleshooting page](/troubleshooting/) if the game does not show
up.

See also: [Xbox guide](/how-to-join-minecraft-server-xbox/) ·
[PlayStation guide](/how-to-join-minecraft-server-playstation/) ·
[Troubleshooting](/troubleshooting/) · [FAQ](/faq/)

*BedrockTogether is not affiliated with or endorsed by Nintendo, Microsoft, Mojang or
Xbox.*
