---
layout: page
title: BedrockTogether FAQ
nav_title: FAQ
nav_order: 5
include_in_header: true
description: "Is BedrockTogether free? Is it safe? Does it work on Nintendo Switch? Do I need a PC? Answers to the questions we get asked most."
seo:
  type: WebPage
---

# Frequently Asked Questions

## Is BedrockTogether free?

Yes. The app is free on the App Store and Google Play, and is paid
for by ads. **BedrockTogether Pro** is a one-time payment, with no subscription: it
removes ads, lets you save unlimited favourite servers (the free app allows 2) and
hides the Partnered Servers list. On Android, Pro is a separate app on
[Google Play]({{ site.playstore_pro_link }}); on iOS it is an in-app purchase under
**Info → Ad-free Version**. In Pro the button reads "Run" instead of "Watch Ad and Run".

## Do I need a PC?

No. Everything runs on your phone. Older ways of getting console Minecraft onto a custom
server needed a computer running a proxy, or a change to your console's DNS settings.
BedrockTogether needs neither.

## Do I need Game Pass / PlayStation Plus / Nintendo Switch Online? {#subscription}

Yes. Every console needs its online multiplayer subscription to join servers. Xbox: an Xbox Game Pass membership that includes online multiplayer. PlayStation: PlayStation Plus. Nintendo Switch: Nintendo Switch Online.

## Do I need to change my console's DNS settings?

No, and you should undo them if an older guide had you set them. BedrockTogether does not
use DNS.

## Which consoles does it work on?

Xbox One, Xbox Series S and Series X, PlayStation 4 and PlayStation 5, and Nintendo
Switch all work with the LAN method, from the iPhone or the Android app: the server shows
up in Minecraft under **Play**, then **Worlds**, with your phone on the same Wi-Fi. On
Android the beta [Friends broadcast](/how-to-join-minecraft-server-nintendo-switch/#read-this-before-you-start)
is an alternative on all three consoles when LAN does not show the game. It needs a
separate Microsoft account and is not in the iPhone and iPad app.

{% include compatibility.html %}

## Which Minecraft and phone versions are supported?

Minecraft **1.26.70 and newer**. Your phone needs Android 8.0 or newer, or iOS 15 or
newer.

## Why doesn't the normal method work on Nintendo Switch?
<a id="why-doesnt-the-normal-method-work-on-nintendo-switch"></a>

It does. The normal LAN method works on Nintendo Switch, from the iPhone and the Android
app: the server appears in Minecraft under **Play**, then **Worlds**, as on Xbox and
PlayStation. Follow the [Switch guide](/how-to-join-minecraft-server-nintendo-switch/). The
Android Friends method is only an alternative, and it carries an account warning.

## Will I get banned for using this?

Two different answers, depending on the method.

**The LAN method** (Xbox, PlayStation) uses Minecraft's ordinary local-network
discovery — the same thing that happens when someone in your house opens a world to LAN.

**The broadcast method** (the Friends tab, Android) works by emulating a game client against
Xbox Live. This may break Xbox Live's terms of service, and the account you sign in with
could be banned. Always sign in with a **separate, throwaway Microsoft account**, never
the one you play on. The app warns you about this before sign-in, and we mean it.

## Do the phone and the console need to be on the same Wi-Fi?

For the LAN method (Xbox, PlayStation and Switch), yes. That is the whole mechanism, and on iOS
the Local Network permission must be allowed. For the Android Friends broadcast
the phone needs internet but does not need to be on the console's network, because the
broadcast goes over Xbox Live. That part has not yet been device-tested.

## Do I have to leave the app open the whole time I play?

No. Keep BedrockTogether open and on screen until you have joined the server, because it
stops when you switch away from it. Once you are in and playing, the app has finished its
work and you can close it. Allowing notifications does not keep it running.

## What port should I use?

`19132` unless the server tells you otherwise. That is the default for Minecraft Bedrock
servers. That is the port of the *server* you join. Separately, the phone uses UDP port
`7551` to show the LAN world to your console; if the app says that port is in use, fully
close Minecraft on that device and any other server apps, then start again.

## Where do I find servers to play on?

Any public Bedrock server address works. On Android and iPhone the **Servers** tab is a
searchable catalog (it may not be available to everyone yet), with sponsored and partner
rows marked, and live player counts that are measured from your own device — "Offline"
means your device could not reach that server.
The app also lists Partnered Servers on the main screen (Pro hides that list), and you
can save your own favourites (2 in the free app, unlimited in Pro).

## Can I use my own server?

Yes. Enter its address and port like any other. If you want a server that stays online
around the clock, the app has a partner offer under **Create your own server**.

## Is this an official Minecraft app?

No. BedrockTogether is not affiliated with or endorsed by Microsoft, Mojang, Xbox, Sony
or Nintendo.

## It isn't working. What now?

Work through the [troubleshooting page](/troubleshooting/) — it covers essentially every
report we receive. If you are still stuck, the [Discord]({{ site.discord_link }}) is the
fastest way to reach us.

See also: [Xbox guide](/how-to-join-minecraft-server-xbox/) ·
[PlayStation guide](/how-to-join-minecraft-server-playstation/) ·
[Switch guide](/how-to-join-minecraft-server-nintendo-switch/) ·
[Troubleshooting](/troubleshooting/)

<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "FAQPage",
  "mainEntity": [
    {
      "@type": "Question",
      "name": "Is BedrockTogether free?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Yes. The app is free on the App Store and Google Play and is paid for by ads. BedrockTogether Pro is a one-time payment that removes ads, allows unlimited favourite servers and hides the Partnered Servers list. On Android it is a separate app on Google Play; on iOS it is an in-app purchase."
      }
    },
    {
      "@type": "Question",
      "name": "Do I need a PC to join a Minecraft server on console?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "No. Everything runs on your phone. BedrockTogether needs neither a computer running a proxy nor a change to your console's DNS settings."
      }
    },
    {
      "@type": "Question",
      "name": "Which consoles does BedrockTogether work on?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Xbox One, Xbox Series S and Series X, PlayStation 4 and PlayStation 5 work with the LAN method. Nintendo Switch works with the LAN method too, on iPhone and Android, under Play, Worlds. On Android the Friends broadcast is a beta alternative that needs a separate Microsoft account. Minecraft 1.26.70 or newer is required."
      }
    },
    {
      "@type": "Question",
      "name": "Does the LAN method work on Nintendo Switch?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Yes. The LAN method works on Nintendo Switch from iPhone and Android: the server appears in Minecraft under Play, Worlds, with the phone on the same Wi-Fi. The Android Friends broadcast is only an alternative."
      }
    },
    {
      "@type": "Question",
      "name": "Will I get banned for using BedrockTogether?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "The LAN method used on Xbox and PlayStation relies on Minecraft's ordinary local-network discovery. The Friends broadcast method (Android) emulates a game client against Xbox Live, which may break Xbox Live's terms of service, and the account signed in could be banned. Always use a separate throwaway Microsoft account for broadcasting, never your main one."
      }
    },
    {
      "@type": "Question",
      "name": "Do the phone and the console need to be on the same Wi-Fi network?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "For the LAN method (Xbox, PlayStation and Switch), yes, that is the whole mechanism. For the Android Friends broadcast, the phone needs internet but not the console's network, because the broadcast goes over Xbox Live; this has not yet been device-tested."
      }
    },
    {
      "@type": "Question",
      "name": "Which Minecraft version does BedrockTogether support?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Minecraft 1.26.70 and newer. The phone needs Android 8.0 or newer, or iOS 15 or newer."
      }
    },
    {
      "@type": "Question",
      "name": "Do I have to leave the app open while I play?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Keep the app open and on screen until you have joined the server, because it stops when you switch away. Once you are in and playing you can close the app."
      }
    },
    {
      "@type": "Question",
      "name": "What port do Minecraft Bedrock servers use?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Port 19132 is the default for Minecraft Bedrock servers. Use that unless the server publishes a different one."
      }
    },
    {
      "@type": "Question",
      "name": "Is BedrockTogether an official Minecraft app?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "No. BedrockTogether is not affiliated with or endorsed by Microsoft, Mojang, Xbox, Sony or Nintendo."
      }
    }
  ]
}
</script>
