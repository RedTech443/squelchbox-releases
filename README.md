<p align="center"><img src="img/squelchbox-icon.png" width="128" alt="SquelchBox icon"></p>

<h1 align="center">SquelchBox</h1>

<p align="center"><b>A radio control deck and net-control station for Windows and Mac</b><br>
Yaesu FTDX10 · Yaesu FT-710 · Yaesu FT-891 · Icom IC-7300 / IC-7300 MK2</p>

<p align="center">
  <a href="https://github.com/RedTech443/squelchbox-releases/releases/latest/download/SquelchBox-Setup.exe"><b>⬇ Download for Windows</b></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/RedTech443/squelchbox-releases/releases/latest/download/SquelchBox-macos-arm64.dmg"><b>⬇ Download for Mac (Apple Silicon)</b></a>
  &nbsp;·&nbsp;
  <a href="#connecting-over-the-network-raspberry-pi"><b>🍓 Raspberry Pi (radio over the network)</b></a>
</p>

<p align="center"><img src="img/dashboard.png" width="900" alt="SquelchBox Console screen"></p>

SquelchBox runs your radio from the computer over its USB cable, or over your home network with the radio plugged into a Raspberry Pi: tuning, meters, a live scope and waterfall, recording, and transmitting with a PC headset. It's also a full net-control station, with a check-in log, a database of everyone who's checked in, and a stream mode made for broadcasting the net live. Squelch the duck is the mascot: he's the app's icon, and you can put him in front of the waterfall in stream mode (Settings → Look; off unless you turn him on).

It has two screens: the **Console** (above), with every control, meter and the waterfall, and **Gallery** (below), full-screen artwork with a glowing audio bar that dances to whatever you're receiving.

<p align="center"><img src="img/gallery.png" width="900" alt="SquelchBox Gallery screen: a dark city skyline with the audio bar moving to the received audio"></p>

## What it does

**Radio control**
- Big frequency display: scroll a digit to tune, or double-click the waterfall.
- Mode, band and memory buttons, AF / RF / squelch, NB, DNR, NAR, ATT, IPO and AGC.
- **Mouse wheel on every slider**: scroll over any slider in the app (Gallery's too) to nudge it one step at a time.
- **RF power**: see and set the transmit power (5–100 W) with the **PWR** slider under *Transmit* on the Console, and the radio's own **MIC** gain with the slider below it.
- Analog S-meter and modulation meter, plus PO, SWR, ALC and VDD while transmitting. Switch the meter between S, COMP, ALC, PO, SWR, VDD and ID.
- **11 m channel selector** under the frequency: scroll it, use the arrows, or click and type a channel (1–40 plus the alpha channels 3A, 7A, 11A, 15A and 19A). The arrows wrap round: up from 40 goes to 1, down from 1 goes to 40. Click anywhere else and the box closes.
- **TUNE** button under *Transmit*: click to switch the radio's antenna tuner on or off, hold to start a tune.
- **Right-click** NB, DNR, ATT, IPO or AGC for its level and settings.
- The S-meter shows the real signal: turning **RF gain** down no longer makes it climb (Settings → Display can switch back to the radio's own reading).
- Finds your radio automatically (radio type, port and speed). It connects when you press **Connect** (or by itself at start-up if you tick that in Settings → Radio), and the scope and waterfall start as soon as the radio is connected.
- **Network connection:** plug the radio into a Raspberry Pi and run it from anywhere in the house, like Yaesu's LAN remote. Controls, receive audio and transmit audio all go over your network. Pick **pi-lan network** at the top of the window and SquelchBox finds the Pi; no pairing code needed.
- **Share the radio through FLRIG:** if you use FLRIG with WSJT-X, GridTracker, Log4OM and so on, SquelchBox can join in through FLRIG instead of taking the COM port, so all of them work at the same time.
- Backs up the radio's memories and menu settings to a file.
- **Being tried out** (written from the manuals, not yet tested on the hardware): Yaesu's **SCU-LAN10** network box as a connection, and an **SDRplay RSP1A** band view that shows the band around the radio's frequency on the waterfall and in Gallery.
- **Help pop-ups**: rest the mouse on any control for 5 seconds and a short note says what it does (Settings → Display turns them off or changes the wait).

**Scope and waterfall**
- Live spectrum and waterfall of the received audio, laid out around the dial frequency and fitted to the receive filter.
- Colour themes, including S-meter themes where a colour always means the same signal strength.
- **Squelch in the app** (on by default; the **APP** button beside the SQL slider turns it off and on): keeps the scope and waterfall live while squelched. The SQL slider draws a squelch line on the scope (amber = closed, green = open) and the app mutes Listen until a signal crosses it. The radio’s own squelch is held open, so turn its speaker down.
- **Drag bar** between the scope and the waterfall: drag it to give strong signals more room, or the waterfall more history. Double-click it to reset.
- **Your voice while transmitting**: when you talk through the app, the spectrum (and Gallery's bar) shows your own voice like an EQ instead of a frozen receive picture. When you key from the radio's own mic, tick *Turn on the radio's monitor while transmitting* (Settings → Transmit view) so the radio sends your voice back to the computer.
- **Display settings**: choose which parts of the Console show (meters, function lights, TX bars, scope settings, audio controls and more); everything you turn off gives the waterfall more room.

**Receive audio**
- Noise reduction, low / high cut, automatic and manual notch, 5-band EQ and AGC, with presets for SSB, AM, FM, CW and data.
- Choose where you hear the radio (the **Output** picker under the audio input): speakers, headset or any other output.
- **Mute** (beside *Listen*, and in Gallery's slide-out): one click silences both the radio's own speaker and Listen on the computer, and the button turns red. Click it again to put both back. Works with every radio SquelchBox drives.

**Transmit from the PC**
- Use a PC headset or microphone, with an 8-band EQ, compressor, low / high cut and a mic test that doesn't transmit.
- Push-to-talk (hold, or click on / click off) with a time-out timer, and **VOX** with sensitivity, hang time and anti-clip.
- **Space bar push-to-talk**: hold the space bar anywhere in the window (not while typing in a box). It can be turned off on the TX tab.
- **Mic playback output**: hear yourself and the mic test on a different output from the radio, for example a headset.
- Switches the radio's transmit audio to USB when the app transmits, and back to the radio's own mic 2 seconds after it stops, so the radio's PTT and hand mic work as normal in between. To keep the radio on PC audio (for example to send PC audio with the radio's own PTT or a foot switch), press **Use PC audio**, or tick *Send PC audio whenever the radio transmits*, on the TX tab.
- Transmit limits: by default only the US amateur bands (160–6 m) are allowed. See [Bands, 11 m and your responsibility](#bands-11-m-and-your-responsibility).

**Chat**
- The **💬 Chat** button opens the net ops' Discord channel inside SquelchBox, so you can talk to the other operators during a net. Set your chat name in Settings → Chat.

**Recording**
- Record received audio, play it back and save it.
- **Play a recording on the air** (optional, off by default): keys the transmitter, sends the recording instead of the mic and unkeys at the end, with its own TX level. Transmit limits and the time-out still apply.

**Net control**
- Check-in log: Radio, Drive-by and Web (Facebook) check-ins, with the time, frequency, channel and signal filled in.
- Built-in database of every net, person and check-in. First-timers are flagged automatically and returning people are welcomed back with their name and location. Notes per person and per check-in, past nets by date, and a People tab with each person's history (the Net Log and People tabs come with the AM Radio Roundup theme).
- Saves a CSV copy of every net, and can import saved CSV nets (for example a typed-up paper sheet).
- **Share the check-in list on Facebook**: one click copies a tidy list of who checked in (numbered, first-timers starred, names optional), or copies it and opens your Facebook group or page so you just paste and post.

**Stream mode** (for Facebook Live and similar, captured with OBS)

<p align="center"><img src="img/stream.png" width="900" alt="SquelchBox stream mode"></p>

- A clean broadcast screen: big frequency and channel, meters, waterfall, a live check-in board and a **NOW TALKING** banner.
- Squelch stands in front of the waterfall and his eyes follow the mouse (switchable).
- An **ON THE AIR** light while transmitting, and full-screen or 1080p window buttons.

**Gallery**
- Full-screen artwork with a glowing audio bar that moves with what you're receiving (flat when the band is quiet), plus the frequency, mode, band or CB channel, and S-meter.
- **Move the bar**: drag the bar line up or down to put it anywhere on the picture (or use *Bar position* under Display); double-click it to put it back.
- Six bar styles (neon lines, glow mountains, rainbow EQ blocks, classic spectrum, silk wave, dot matrix), dark or light, art dimming and an automatic picture change.
- 151 built-in pictures (street art, Aztec / Mexican / tribal, abandoned places, and 50 dark city skylines and streets at night) or your own.
- ▲ ▼ buttons (or scroll over the frequency) step one CB channel at a time, wrapping from 40 to 1, and a **HOLD TO TALK** button sits bottom right.
- A small tab on the right edge slides out (hover over it) Connect / audio / Listen, your real radio controls, TX and audio, and all settings.
- Made to run smoothly on any computer, with no graphics card needed.

**Themes**
- Console: SquelchBox blue, Night (red, easy on the eyes) and Green screen, plus **AM Radio Roundup**.
- **Radio screen**: with an FTDX10, FT-710, FT-891 or IC-7300 connected, the middle of the window looks like the radio's own display, and its buttons and FUNC menu work. FTDX10 owners also get the SQ9PD mod layout and a *Full radio* look for the whole window.
- Your own call-sign text or header image and logo, and a switch to show or hide the radio type (e.g. FTDX10) in the top bar.
- **Theme packs**: Settings → App theme → **Import theme…** adds a theme someone shared (a `.sbtheme` file): its colours, waterfall colours, pictures and its own Gallery showcase. **Export…** saves one to share.
- **Display size**: Ctrl + / Ctrl − / Ctrl 0 (or Ctrl + mouse wheel) makes everything bigger or smaller. The window also fits high-resolution screens with Windows scaling.

**Updates and logs**
- Updates itself from this page, checking every download against its checksum. It looks for a new version every 30 minutes and whenever you come back to the window. When one is out, a glowing gold **Update available** button appears at the top right (and in Gallery's slide-out). It opens the **About** window: the version you have, the new version and what's new in it, and **Download and update now**. Click the version number at any time to open About and check.
- A new log every time it starts (the last 10 are kept), with optional detailed logging of every radio command for tracking down problems.

## Bands, 11 m and your responsibility

SquelchBox is made for amateur radio operators. It works on every HF band the radio covers, 160 m through 10 m (and 6 m on radios that have it), in SSB, CW, AM, FM and data modes. The screenshots show a 20 m SSB net on 14.250 MHz with made-up call signs.

Out of the box it only transmits inside the US amateur bands. **Settings ⚙ → Transmit → Allow transmit on all frequencies** removes that limit, and SquelchBox will then transmit anywhere the radio itself allows, **including 11 m (CB) and other frequencies outside the amateur bands**. The 11 m channel selector is there for listening and for operators who are allowed to use it.

**You alone are responsible for what you transmit.** An amateur licence doesn't cover 11 m or other non-amateur frequencies, and many amateur radios aren't certified for those services, so transmitting there can be illegal where you live. Check your licence, your country's rules, the band plan and the power limits before you key up. SquelchBox and its author accept no responsibility for how it's used.

## Waterfall from the FTDX10's ACC socket: credit to SP3RL

The Yaesu FTDX10 and FTDX101 don't send their band scope over the USB cable; only control and audio go there. The scope picture comes out of the rear 13-pin **ACC** socket, in an encoded form a computer can't read by itself (it's what Yaesu's SCU-LAN10 network box uses). That's why SquelchBox's waterfall on an FTDX10 normally comes from the receive audio (about 3 kHz wide) unless an SCU-LAN10 is connected.

**SP3RL**, author of *DX10 Console*, worked out how to read that signal with a small ESP32-S3 board and a 13-pin ACC cable, and published a free, step-by-step guide with the wiring, the firmware and a one-click flashing tool: [Radio waterfall in DX10 Console (ESP32, ACC 13-pin cable, firmware)](https://dx10console.pl/wodospad.html) (Polish, with an English version from the language menu). It's careful work that deserves the credit. If you build one, follow that guide closely, especially its safety section: one pin on the ACC socket carries 13.8 V and will destroy the board if it's connected. SquelchBox doesn't read that bridge yet.

## Install

### Windows 10 / 11

1. Download **[SquelchBox-Setup.exe](https://github.com/RedTech443/squelchbox-releases/releases/latest/download/SquelchBox-Setup.exe)**.
2. Run it. If Windows SmartScreen warns you, choose **More info → Run anyway** (the installer isn't code-signed yet).
3. It installs for your Windows user only, with no admin password needed, and adds SquelchBox to the Start menu and Squelch to your desktop. If the WebView2 runtime is missing, it installs that too (it's already part of Windows 11).

Your settings, net database and logs are kept in `%LOCALAPPDATA%\SquelchBox`. To remove SquelchBox: **Settings → Apps → Installed apps → SquelchBox → Uninstall**. Your data is kept, so reinstalling picks up where you left off.

### Mac (Apple Silicon: M1 or newer)

1. Download **[SquelchBox-macos-arm64.dmg](https://github.com/RedTech443/squelchbox-releases/releases/latest/download/SquelchBox-macos-arm64.dmg)**.
2. Open it and drag **SquelchBox** onto **Applications**.
3. The first time, right-click SquelchBox in Applications and choose **Open**, then **Open** again (the app isn't notarised by Apple yet).
4. Allow microphone access when asked. It's needed for the radio's USB audio.

Your settings and net database are kept in `~/Library/Application Support/SquelchBox`.

### Connecting the radio

Plug the radio into the computer with a USB cable and start SquelchBox. It finds the radio's port and speed by itself; you can also choose them at the top of the window, and the radio type in **Settings → Radio**.

- **FTDX10**, **FT-710** and **IC-7300**: one USB cable carries both control and audio. The FT-710 shows two COM ports: pick the **Enhanced** one.
- **FT-891**: its USB port carries control only, so receive and transmit audio need a separate audio interface on the rear DATA jack.

### Connecting over the network (Raspberry Pi)

Instead of plugging the radio into your computer, you can plug it into a **Raspberry Pi** (Pi 3, 4, 5, Zero 2 or Pi 2 v1.2, with Raspberry Pi OS) and SquelchBox, on Windows or Mac, reaches it over your home network.

1. **On the Pi**, open a terminal (or SSH in) and run this one line:
   ```sh
   curl -fsSL https://raw.githubusercontent.com/RedTech443/squelchbox-releases/main/install-pi.sh | sudo sh
   ```
   It works out which Pi you have, downloads the latest SquelchBox Pi from the Releases page, checks its checksum, and sets up a service that starts with the Pi and finds the radio and its USB audio. At the end it prints the Pi's address. There's no pairing code to type (since SquelchBox Pi 1.3.1).

   Without the one-liner: download `squelchbox-pi-armv7.tar.gz` (32-bit Raspberry Pi OS) or `squelchbox-pi-arm64.tar.gz` (64-bit: `uname -m` says `aarch64`) from the Releases page, copy it to the Pi, then run `tar xzf squelchbox-pi-*.tar.gz && cd squelchbox-pi-*/ && sudo sh install.sh`.
2. **In SquelchBox:** pick **pi-lan network** in the connection list at the top of the window (it's always there). The first time, that opens **Settings ⚙ → Radio** on **Network** and searches your network for the Pi; pick it, or type its address (for example `10.1.2.165`). Press **Test**, then **Connect**. The top bar then shows **Pi-Lan 10.1.2.165**, and the audio input and TX audio output switch to **Network (SquelchBox Pi)** by themselves.

<p align="center"><img src="img/guide-pi.png" width="900" alt="Settings, Radio: connecting to a SquelchBox Pi, with its parts labelled"></p>

If the Pi's address changes, type the new one and press Connect again. A DHCP reservation in your router keeps the address fixed. If the network drops while you're transmitting, the Pi unkeys the radio within 3 seconds.

One SquelchBox at a time can use the Pi. If you open SquelchBox on a second computer, it takes over, and the first one stops and shows *in use by the SquelchBox at …; press Connect to take it back*. To update the Pi software, press **Update Pi** in Settings → Radio when SquelchBox offers it, or run the install line again. A Pi set up before SquelchBox Pi 1.3.1 still asks for its old pairing code until it's updated. Use this on your home network only: don't open port 7355 to the internet. To reach home from elsewhere, use a VPN.

### Sharing the radio with WSJT-X, logging programs and others (FLRIG)

Only one program can open the radio's COM port. If you already run **FLRIG** so that WSJT-X, GridTracker, Log4OM and others can share the radio, SquelchBox can go through FLRIG too:

1. Start FLRIG as usual (connected to the radio).
2. In SquelchBox, pick **FLRIG Local** in the connection list at the top of the window, or open **Settings ⚙ → Radio → Connection** and choose **FLRIG**. Leave the address `127.0.0.1` and port `12345` (FLRIG's defaults; type another computer's address to use FLRIG running there), press **Test**, then **Connect**.
3. Pick the radio's USB audio under the scope as usual: audio doesn't go through FLRIG.

Everything on the main screen works through FLRIG. The meters update a little slower than on a direct USB connection, so SquelchBox leaves FLRIG time for its other programs. SquelchBox only unkeys a transmission it started itself, so it never cuts off WSJT-X. Yaesu radios only for now. To go back, choose **USB** under Connection.

### Other files on the Releases page

`SquelchBox.exe` and `SquelchBox-macos-arm64.zip` are what the built-in updater downloads; you don't need them for a new install. `squelchbox-pi-*.tar.gz` is the Raspberry Pi side of the network connection. `SHA256SUMS.txt` lists the checksum of every file.

## How to use

### The Console: radio controls

<p align="center"><img src="img/guide-controls.png" width="1000" alt="Console screen with the radio controls labelled"></p>

1. **Connect.** Pick the port (or **FLRIG Local**, or **pi-lan network** for your Pi) at the top and click **Connect**. The scope and waterfall start once the radio is connected; click **Listen** to hear it. To connect automatically every time, tick *Connect to the radio when SquelchBox starts* in Settings → Radio. **Release** frees the port so another program can use the radio.
2. **Tune.** Scroll the mouse wheel over any digit of the frequency, type a frequency in **Tune** (`14.074` or `7074`), use the band and memory arrows, or double-click the waterfall.
3. **Change channel on 11 m.** Hover over the channel under the frequency and scroll, click the small arrows, or click it and type a channel (`26`, `7A`, `CH 34`), then press Enter (Esc or a click anywhere else closes the box). Up from channel 40 goes to 1, and down from 1 goes to 40.
4. **Choose the meter.** The small buttons under the S-meter switch it between S, COMP, ALC, PO, SWR, VDD and ID.
5. **Set up the receiver.** Mode buttons, AF / RF / squelch sliders and NB, DNR, NAR, ATT, IPO and AGC are on the left. The **APP** button beside SQL switches between squelch in the app (the default) and the radio's own squelch; see below. **PWR** under *Transmit* shows and sets the radio's RF power (5–100 W).
6. **Settings (gear).** Theme (Console colours, AM Radio Roundup or Gallery), radio type, Squelch on or off (and whether his eyes follow the mouse), showing the radio type in the top bar, transmit limits, updates and logs.
7. **CAT tab** (top left): send your own CAT commands to the radio and read the log. Transmit and memory or menu writes are blocked there.
8. **TUNE** (under *Transmit*): click to switch the antenna tuner on or off, hold to tune.
9. **Not sure what something does?** Rest the mouse on it for 5 seconds.

### Gallery

<p align="center"><img src="img/guide-gallery.png" width="1000" alt="Gallery screen with the slide-out panel open, its parts labelled"></p>

1. **Open it** from Settings → App theme → **Gallery**. SquelchBox opens on the Console again next time, unless you tick *Open in Gallery when SquelchBox starts* (gear → Display).
2. **The audio bar** follows the radio's receive audio, the same audio as the scope. If it says *No receive audio yet*, press **Start audio** (or **Connect** if the radio isn't connected).
3. **Tune** with the ▲ ▼ buttons under the frequency, or scroll over the frequency. On 11 m they step one channel at a time (19 → 20 → 21, and 40 → 1), elsewhere by your tuning step.
4. **Move the bar.** Drag the bar line up or down to put it where it suits the picture; double-click it to put it back. *Bar position* under Display does the same. While you transmit from the app, the bar shows your own voice.
5. **Talk** with **HOLD TO TALK** (bottom right) or the space bar. The same transmit limits and time-out apply as on the Console.
6. **The tab** on the right edge slides out when you hover over it:
   - **Connect, Start audio and Listen**.
   - **Radio**: your real mode, tune, receiver and power controls.
   - **TX & audio**: push-to-talk, mic, RX audio and recording.
   - **Display**: bar style, bar position, dark or light, art dimming, picture change, and whether to show the radio type and CB channel.
   - **Artwork**: pick one of the 151 pictures (by category), or **Add your own** (right-click one of yours to remove it).
   - **All settings**, and **Back to Console**.

### Squelch and the scope

<p align="center"><img src="img/guide-squelch.png" width="1000" alt="Squelch line on the scope, the APP button and the drag bar, labelled"></p>

1. **Set the squelch** with the **SQL** slider. With **APP** lit (the default), the slider moves a dashed line across the scope instead of closing the radio's squelch, so the scope and waterfall keep showing every signal.
2. **Read the line.** It's amber with *closed* while signals are below it and Listen is muted, and turns green with *open* when a signal crosses it. The **BUSY** light follows it too.
3. **The radio's own squelch is held open** while APP is on, so its speaker isn't squelched: turn the radio's volume down and listen through SquelchBox. Click **APP** to go back to the radio's squelch (the waterfall then goes quiet whenever the radio squelches, because the radio mutes its USB audio).
4. **Resize the scope.** Drag the bar between the signal and the waterfall up or down to see the whole of a strong signal or more waterfall history. It's remembered; double-click the bar to reset it.

### Audio and transmitting

<p align="center"><img src="img/guide-audio.png" width="1000" alt="Main screen with the audio and transmit controls labelled"></p>

1. **Hear the radio.** Under the scope, pick the radio's USB audio (on the FTDX10 it's *USB AUDIO CODEC*, through a Pi it's *Network (SquelchBox Pi)*) and click **Listen**. The **Output** picker below it chooses where you hear it. **Restart** restarts the scope if it ever stalls.
2. **Clean up receive audio** on the **RX Audio** tab: noise reduction, low / high cut, notch, a 5-band EQ and AGC, with presets for each mode.
3. **Set up your microphone** on the **TX** tab: choose the mic and gain, then shape your audio with the **TX audio EQ** (8 bands, compressor, low / high cut and presets).
4. **Check how you sound** with **Hold to test mic**. It records and plays back what you would send, without keying the radio. **Mic playback** (under *Monitor & routing*) chooses where the mic test and *Hear yourself* play, for example a headset.
5. **Transmit.** Hold **Hold to talk** or the **space bar** (or tick *Click on / click off* to tap on and off), or turn on **VOX** and set its sensitivity and hang time. The time-out stops a stuck transmission. SquelchBox only transmits inside the allowed bands. Untick *Space bar* if you'd rather the space bar didn't transmit.
6. **Record** what you hear with **● REC**, and send a recording over the air from the **Record** tab (see below).

### Recording, and playing a recording on the air

<p align="center"><img src="img/guide-record.png" width="560" alt="Record tab with its parts labelled"></p>

1. **Record what you hear.** Click **● REC** under the scope, or **● Record** on the **Record** tab. Set the longest recording with *Max* (1 second to 5 minutes). Each recording is saved as a WAV file named with the date, time, frequency and mode.
2. **Play, save or delete** from the list: ▶ plays it on your speakers, **Save as** saves a copy anywhere, ✕ deletes it (click twice). A white bar under the player shows how far a recording has played, with the elapsed and total time, both here and when it's sent on the air.
3. **Send a recording over the air** (optional). Tick *Allow sending a recording over the air*, and each recording gets a red **TX ▶** button. Click it twice to send: SquelchBox keys the radio, plays the recording into it instead of your mic (you hear it too) and unkeys when it ends. Click **■ Stop TX** or the PTT button to stop early.
4. Set **TX level** for recordings; it's separate from your mic gain. Band lock, transmit limits and the TX time-out still apply, and a recording longer than your time-out isn't sent.

### Stream mode: running a net live

<p align="center"><img src="img/guide-stream.png" width="1000" alt="Stream mode with its parts labelled"></p>

1. Click **Stream** in the top bar (or press **F9**) to switch to the broadcast screen. Capture the window in OBS for Facebook Live or similar.
2. **Check people in** by typing a handle in the box at the bottom right and pressing Enter. First-timers are flagged, and returning people are welcomed with their name and location. Drag names on the board to reorder them.
3. **Click a name** on the board to show it in the **NOW TALKING** banner; press Esc to clear it.
4. The frequency, 11 m channel and meter buttons work the same as on the Console, so you can change channel or meter view on air.
5. To leave, move the mouse to the **top-right corner** and click **Exit stream mode** (or press **F9**). The same corner has **Full screen** and a **1080p window** button for a clean capture.

### Net log, and sharing the check-ins on Facebook

Switch to the **AM Radio Roundup** theme (Settings → App theme) to get the **Net Log** and **People** tabs on the left of the Console: tonight's check-ins, past nets by date, CSV import and export, and each person's history. Every net is also saved as a CSV file.


1. After the net, click **Post to Facebook** under tonight's list (or open a past net and click **facebook**).
2. Check the post in the preview. Choose numbering, names and locations (off by default, since the post is public), Drive-by / Web tags and first-timer stars, and change the title or closing line. You can also edit the text directly.
3. Paste your Facebook group or page address into **Facebook link** once; it's remembered.
4. Click **Copy and open Facebook**. Your group or page opens in your browser (sign in if asked): click *Write something…*, press **Ctrl+V** (**⌘V** on a Mac) and post. **Copy** just puts the list on the clipboard.

Facebook doesn't allow apps to post to personal profiles or groups, which is why you paste the post yourself.

## Status

SquelchBox is in regular use on a Yaesu FTDX10 under Windows 11 and on a Mac (the screenshots are from version 1.10.42 on Windows, connected to a simulated FTDX10 on a simulated Raspberry Pi, so nothing was transmitted; the call signs are made up). The Icom IC-7300 is now in use on the air too (1.10.36 and 1.10.37 fixed transmit after recordings and handing the radio back to its own mic, both found on an IC-7300). FT-710 and FT-891 support was written from the manufacturers' manuals and tested against simulated radios, but **not yet on a real radio**. The Mac version has been used on the air with an FTDX10 through the Raspberry Pi connection. The Raspberry Pi network connection was tested with an FTDX10 on a Pi 3B (control, receive audio, reconnecting and transmit audio reaching the radio). It has also been used to receive and transmit on the air from a Mac. Gallery was checked live on an FTDX10: all six bar styles run at a steady 60 frames a second.

## Licence

**All rights reserved.** You may download and run the official releases for free, for your own personal, non-commercial use. You may **not** copy, modify, redistribute or reuse any part of it, including the code, artwork (Squelch the duck and the AM Radio Roundup artwork), names or logos, without written permission. See [LICENSE](LICENSE).

The software can key a transmitter. You alone are responsible for operating lawfully, including holding the right licence for every frequency, mode and power level you use. Use it at your own risk.
