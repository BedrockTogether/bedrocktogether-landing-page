---
layout: page
title: How to Join a Minecraft Server on Nintendo Switch
nav_title: Switch
nav_order: 3
include_in_header: true
description: "Nintendo Switch cannot see LAN games. The Android app's Friends method (beta) lists your server in Minecraft's Friends tab. Not on iPhone. Read the warning first."
seo:
  type: Article
---

# How to Join a Minecraft Server on Nintendo Switch

<div class="answerBlock" markdown="1">
**Short answer:** yes, on Android (confirmed by the BedrockTogether owner, not device-tested by us). The Android app's **Friends** method (beta) can put a
server in Minecraft's in-game Friends tab on Nintendo Switch. It does **not** work on
iPhone or iPad, and the LAN method does not work on Switch at all, because Minecraft on
Switch does not show LAN games.
</div>

{% include compatibility.html console="switch" %}

BedrockTogether broadcasts your server over Xbox Live so that it shows up in Minecraft's
in-game **Friends** tab, which the Switch *does* read. This is the **Friends** tab in
the app, and it is still marked **BETA**. It can also be switched off remotely if
something goes wrong.

## Read this before you start {#read-this-before-you-start}

> **Use a separate Microsoft account. Not your main one.**
>
> Broadcasting to Xbox Live works by emulating a game client. This may break Xbox
> Live's terms of service, and **the account you sign in with could be banned.** Sign
> in with a different Microsoft / Xbox account than the one you play Minecraft on.
>
> This is the same warning the app shows you before sign-in. We would rather you read
> it twice than lose an account you care about.

If that trade-off is not acceptable to you, do not use this method. On Xbox and
PlayStation the [LAN method](/how-to-join-minecraft-server-xbox/) carries no such
caveat, and you should prefer it there.

## Does it work on iPhone? {#iphone}

No. The Friends method is only in the Android app (free and Pro). The iPhone and iPad app
has the LAN method only, and the LAN method cannot work on Switch. If you only have an
iPhone, use an Android phone for the Switch.

## Does my phone need the same Wi-Fi? {#same-wifi}

For the Friends method the phone needs an internet connection but does not need to be on
the Switch's network, because the broadcast goes over Xbox Live. We have checked this
against the app code but have **not yet device-tested** it. If you are not sure, put
both on the same Wi-Fi.

## Do I need to keep the app open? {#keep-app-open}

Yes, until you are in the server. Keep BedrockTogether open and on screen while you join
from the Switch: the app stops the broadcast when you switch away from it. Allowing
notifications does not change that. Closing the app after you are playing is expected to
work, but that part is **not yet device-tested**.

## What you need

* A Nintendo Switch, Switch Lite or Switch OLED with Minecraft Bedrock Edition
* An Android phone (Android 8.0 or newer) with BedrockTogether installed
* Minecraft **1.26.70 or newer**
* **A throwaway Microsoft account** with an Xbox profile (gamertag) on it
* The server's IP address and port

## Step by step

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

## Notes and limits

* **The account must be a friend of the account you play on.** Add the broadcast
  gamertag as a friend from your Switch first, otherwise its game will not be listed.
  While the broadcast runs, the app accepts friend requests automatically (about every
  20 seconds), so give it a moment after you send one.
* **Keep the app open until you are in the server.** It stops the broadcast if you switch
  away from it. If Android asks for notification permission, that is only used while you
  sign in; it does not keep the broadcast running.
* **The free app shows a rewarded ad before the broadcast starts.** BedrockTogether Pro
  does not.
* **Some accounts cannot broadcast.** The app tells you if a guardian must allow online
  play (`account.microsoft.com/family`), if the account has an unfinished step, if Xbox
  Live is unavailable in your country, or if the account is signed in on too many
  devices.
* **On Xbox and PlayStation, LAN is the primary method.** The Friends method also works
  there (confirmed by the BedrockTogether owner, not device-tested by us), but it carries
  the account warning above, so try the [Xbox guide](/how-to-join-minecraft-server-xbox/)
  or [PlayStation guide](/how-to-join-minecraft-server-playstation/) first and use Friends
  if the LAN game does not show.
* **It is beta.** Broadcasting is occasionally unavailable; the app will tell you when
  that happens.
* **If the account does get banned,** do not reuse it. Sign out and use another
  separate account.

## Frequently asked

**Is there a way to do this without an extra account?** Not on Switch. The console gives
no LAN listing and no server address field, so Xbox Live is the only route in.

**Will my main account get banned for joining?** The warning is about the account doing
the *broadcasting*, which is the one running inside the app. That is why it should never
be your main account.

**Does the Switch need to be on the same Wi-Fi?** See [the answer above](#same-wifi).

**Joining a specific server?** See the [server guides](/guides/) for OPBlocks and Aternos,
or the [troubleshooting page](/troubleshooting/#friends-broadcast-missing) if the
broadcast does not show up.

See also: [Xbox guide](/how-to-join-minecraft-server-xbox/) ·
[PlayStation guide](/how-to-join-minecraft-server-playstation/) ·
[Troubleshooting](/troubleshooting/#friends-broadcast-missing) · [FAQ](/faq/)

*BedrockTogether is not affiliated with or endorsed by Nintendo, Microsoft, Mojang or
Xbox.*
