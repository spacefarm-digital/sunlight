<div align="center">

<img src="docs/images/icon.png" width="128" height="128" alt="Sunlight's icon: a black sun on yellow">

# Sunlight

**The first camera-based infinite canvas window manager for Mac**<br>
Free, open source and yours forever.

[![Version 0.3.2 beta](https://img.shields.io/badge/version-0.3.2%20beta-f5c518)](#its-a-beta)
[![macOS 15+](https://img.shields.io/badge/macOS-15%2B-black?logo=apple)](#requirements)
[![Apple silicon](https://img.shields.io/badge/Apple%20silicon-only-black)](#requirements)
[![MIT licence](https://img.shields.io/badge/licence-MIT-blue)](LICENSE)

[**Download for Mac (beta)**](https://github.com/spacefarm-digital/sunlight-releases/releases/latest/download/Sunlight.dmg)
&nbsp;·&nbsp; [Homebrew](#install)
&nbsp;·&nbsp; [Watch the film](https://youtu.be/NSerIT8zRpw)
&nbsp;·&nbsp; [sunlight.software](https://sunlight.software)

<br>

<img src="docs/images/hero.gif" width="800" alt="Sunlight in action: the canvas pulls back to show every window, zooms in on a group, clicks into Safari at full size, then ⌘Tab flies across the canvas to another window and the Mission Control key shows everything again">

</div>

## What is this?

Your Mac stacks windows on top of each other like a pile of pizza boxes. Sunlight lays them all out on a
canvas that goes on forever instead. Every window you have open stays on it, live, right where you put it.
Pinch out and your whole day is in front of you. Click one and you're in it, the real window at its real
size. No seam, no "preview", you just keep working.

⌘Tab, the Dock, Mission Control and Show Desktop all still work, they just fly a camera around the canvas
now. So it's still your Mac. It just has a lot more room.

<p align="center">
  <a href="https://youtu.be/NSerIT8zRpw"><img src="docs/images/film.jpg" width="640" alt="Watch the 1 minute 23 second Sunlight film on YouTube: the canvas full of windows with the Sunlight icon in the middle"></a>
</p>

## The good stuff

<table>
<tr>
<td width="50%" valign="top">
<img src="docs/images/feature-zoom.gif" alt="Pulling back from one window to the whole canvas, then zooming in on a group and panning along it"><br>
<b>See everything.</b> Pinch out and every window you have is right there, laid out where you left it.
Pinch back in, two-finger scroll around, or pan with four fingers from anywhere, even over a window.
</td>
<td width="50%" valign="top">
<img src="docs/images/feature-clickin.gif" alt="A double-click on Safari brings it to the middle at full size, and the page scrolls"><br>
<b>Click into any window.</b> Click a window and you're in it where it is. Double-click and it comes to the
middle. It's the real window, not a picture of it, so just keep typing.
</td>
</tr>
<tr>
<td width="50%" valign="top">
<img src="docs/images/feature-switch.gif" alt="⌘Tab with Sunlight's app strip on the left: the camera flies to Maps, then to the Preview window, then the Mission Control key shows everything"><br>
<b>⌘Tab and Mission Control just work.</b> Switch apps any way you like (⌘Tab, the Dock, Spotlight) and the
camera flies over to that window. The Mission Control key (F3) or a four-finger tap shows everything,
and again takes you back.
</td>
<td width="50%" valign="top">
<img src="docs/images/feature-guides.gif" alt="Dragging Calculator and a TextEdit window around the canvas: they snap to alignment guides and the grid"><br>
<b>Neat without trying.</b> Windows snap to guides and a grid as you drag them, and resize from their
edges right on the canvas. Your desk, but it tidies itself (a bit).
</td>
</tr>
<tr>
<td width="50%" valign="top">
<img src="docs/images/feature-magnet.gif" alt="Dragging an Xcode window into a Terminal window pushes the Terminal window out of the way"><br>
<b>Windows that make room.</b> Turn on magnetic windows (Settings › Windows) and a window you drag shoves
the others out of its way instead of piling on top of them.
</td>
<td width="50%" valign="top">
<img src="docs/images/feature-desktop.gif" alt="Show Desktop moves the windows aside for the desktop, the Dock slides up, and the windows come back"><br>
<b>Your desktop and Dock came too.</b> Show Desktop (F11 or the four-finger spread) flies to your desktop
files, which live on the canvas floor. Widgets sit next to your windows. The Dock is right where it was.
</td>
</tr>
</table>

### And also

- 🖼️ **Picture in Picture, for any window.** Right-click a window › Picture in Picture (⌃⌥P) and it flies into
  a corner as a small live tile, like a video does: a call, a timer, a build log. Click it to get it back full size.
- 🎯 **Hold F3 to jump.** Hold the Mission Control key, point at a window and let go, and you're in it.
- ✨ **Open Here….** Double-click empty canvas, type an app's name, hit ⏎, and its new window opens right
  on that spot.
- ⌨️ **Move & Resize keys.** ⌃⌥ + arrows for halves, plus quarters, thirds, two-thirds, full screen and centre.
- 💾 **Layouts.** ⌘S saves where everything is, ⌘1 – ⌘9 brings it back, reopening apps and documents that were
  closed.
- 🟢 **Full screen stays on the canvas.** The green button fills the screen with the window right there on
  the canvas instead of sending it off to its own Space.
- 🫥 **Nothing gets lost.** Hidden and minimized windows keep their spot, dashed in the minimap.
- 🌄 **Backgrounds** from your wallpaper, Photos, files, colours or gradients, with blur and dim that follow the zoom.
- 🌅 **Windows open and close with an effect**: Sunrise, Unfold, Bloom, Dissolve, or none if you'd rather.
- 🦸 **Takeover mode.** Hides the Dock and puts ⌘Tab, Mission Control and Show Desktop on the canvas. With live
  windows it takes the place of Spaces too: one Desktop per display, the canvas. Quit, and every setting it
  touched goes back how it was.

**Experimental**, off until you flip them on in Settings › Experimental:

- **Tell Sunlight.** Press ⌃⌥Space, type what you want ("put Slack and Calendar side by side") and Claude does
  it with the canvas's own commands, drawing its own pointer so you can see what it's doing. Bring your own
  Anthropic API key.
- **Use windows at any zoom.** Click and type in windows while you're zoomed out.
- **Arrange and Tidy**, **strip mode** (every app on one endless strip), and **a canvas on every display**.

## Fast, and getting faster

<p align="center">
  <img src="docs/images/speed.jpg" width="800" alt="Sunlight 0.3 beta against 0.1: window move latency 8.3 ms to 2.5 ms (3.3× faster), frames dropped 1.1% to 0.45% (2.4× fewer), graphics memory 100 MB to 53 MB, memory 175 MB to 124 MB, peak memory 490 MB to 386 MB">
</p>

0.3 was the performance release. Measured against 0.1 on the same Mac, on battery, ten minutes of everyday
use each: windows follow the camera 3.3× faster, 2.4× fewer frames get dropped, and Sunlight uses 29% less
memory. The details are in the [changelog](CHANGELOG.md#03).

## Getting around

<table>
<tr>
<td width="50%" align="center"><img src="docs/images/gesture-tap.gif" alt="Four-finger tap on the trackpad zooms out to every window"><br><b>Four-finger tap</b> to see everything, and back</td>
<td width="50%" align="center"><img src="docs/images/gesture-drag.gif" alt="Four-finger drag on the trackpad pans the canvas"><br><b>Four-finger drag</b> to pan from anywhere</td>
</tr>
<tr>
<td width="50%" align="center"><img src="docs/images/gesture-pinch.gif" alt="Pinching on the trackpad zooms the canvas"><br><b>Pinch</b> to zoom</td>
<td width="50%" align="center"><img src="docs/images/gesture-click.gif" alt="A click on a window goes into it at its real size"><br><b>Click</b> a window to go into it</td>
</tr>
</table>

| To | Trackpad | Keys |
|---|---|---|
| Zoom | pinch | ⌥ or ⌘ + scroll |
| Pan | two-finger scroll, or four-finger drag from anywhere | |
| Go into a window | click it (double-click to centre it), or pinch in over it | ⏎ over it |
| Use a window at 1:1 | just click, type and scroll, like on the desktop | |
| See everything, and back in | four-finger tap | Mission Control key (F3) |
| Jump to a window | | hold F3, point, let go |
| Open an app on a spot | double-click or right-click empty canvas › Open Here… | |
| Show Desktop | four-finger spread (thumb and three fingers) | F11 |
| Move & Resize a window | | ⌃⌥ ← → ↑ ↓ halves, U I J K quarters, D F G thirds, ⏎ full, C centre |
| Picture in Picture | right-click a window › Picture in Picture | ⌃⌥P |
| Save / restore a layout | | ⌘S / ⌘1 – ⌘9 |
| Settings · How to use | | ⌘, · ⌘? |

Everything else lives in the **sun icon in the menu bar** (Sunlight has no Dock icon): the on/off switch, the
minimap, your layouts, and More for the rest. **Settings › How to use** (⌘?) is the whole manual, with every
gesture acted out. The full list of controls is in [docs/how-it-works.md](docs/how-it-works.md#controls).

## Two ways to run it

You can try Sunlight with nothing but two privacy permissions. The full thing needs one bigger step.

| | Demo mode | Live windows |
|---|---|---|
| Windows on the canvas | live pictures from the screen recording API | the real windows, scaled |
| Streaming | the 8 largest at 30 fps, the rest once a second | every window, always, at full refresh rate |
| Energy while panning | about 20% more | normal |
| What it needs | Accessibility and Screen Recording | part of System Integrity Protection (SIP) off, and an admin password once |

Live windows work by loading a tiny add-on into the Dock, which macOS only allows with part of SIP turned
off. The **Set Up Sunlight** wizard walks you through it one screen at a time, Recovery restart included
(there's a QR code so you can follow along on your phone while your Mac reboots).
**Settings › General › Uninstall Sunlight…** walks all of it back. Read
[LiveWindows/README.md](LiveWindows/README.md) for exactly what the add-on does and why before you flip
anything.

## Install

**Download** the DMG and drag Sunlight to Applications:

<p>
  <a href="https://github.com/spacefarm-digital/sunlight-releases/releases/latest/download/Sunlight.dmg"><b>⬇️ Sunlight.dmg (0.3.2 beta)</b></a>
  &nbsp;(every version is on the <a href="https://github.com/spacefarm-digital/sunlight-releases/releases">releases page</a>)
</p>

**Or with Homebrew:**

```sh
brew install --cask spacefarm-digital/tap/sunlight
```

The first launch opens **Set Up Sunlight**, which grants the permissions and drops you on the canvas in demo
mode. The demo mode card takes you to live windows whenever you're ready. Sunlight updates itself (it asks
first). [INSTALL.md](INSTALL.md) covers every step, checking the setup, and removing it.

### Requirements

- A Mac with **Apple silicon** (M1 or later)
- **macOS 15** Sequoia or later
- An administrator account, for live windows
- **Stage Manager off**. Setup turns it off for you, and Sunlight turns it back on when it quits
- One canvas on the **main display** by default; the others show where their windows are. A canvas on every
  display is experimental (Settings › Experimental › Multiple displays)

## It's a beta

Every Sunlight below 1.0 is a beta, and that includes 0.3.2. It moves windows around, talks to the Dock and
takes over a few system shortcuts, so expect the odd glitch. Live windows have had the most miles on macOS 27.

If something goes sideways:

- Turning Sunlight off from the menu bar puts every window back at 1:1, where it was.
- **Settings › Live Windows › Diagnose…** copies a plain-text report (no window titles or pictures) you can
  paste into an [issue](https://github.com/spacefarm-digital/sunlight/issues).
- What's already known is in [Known issues](https://github.com/spacefarm-digital/sunlight/issues/7).
- After two crashes in a row right after opening, Sunlight starts the next time in safe mode (no takeover, no
  live windows), so you're never stuck.

## FAQ

<details>
<summary><b>Why does it need part of SIP off?</b></summary>

Only live windows do. Scaling another app's real window needs code running inside the Dock, and macOS only
allows that with Filesystem Protections, Debugging Restrictions and NVRAM protection off. Everything else
(demo mode, the canvas, gestures, takeover, layouts) runs with SIP fully on. The setup wizard says exactly
what stays on and what it costs before you change anything.
</details>

<details>
<summary><b>Is it safe? How do I undo it?</b></summary>

**Settings › General › Uninstall Sunlight…** walks the whole install backwards, one step at a time: the add-on
out of the Dock, the helper off, SIP back on (start up in Recovery, run `csrutil enable`, restart), then the app
in the Trash. Takeover puts back every
system setting it touched when Sunlight quits, and if Sunlight crashes it puts them back straight away.
The add-on's code is all in [LiveWindows/osax](LiveWindows/osax) if you want to read it first.
</details>

<details>
<summary><b>Does it work on Intel Macs?</b></summary>

Not right now. Sunlight is made for Apple silicon (M1 or later) on macOS 15 or later.
</details>

<details>
<summary><b>How is this different from yabai, AeroSpace or a tiling window manager?</b></summary>

Those fit your windows into the screen you have. Sunlight gives you more room than your screen: windows keep
whatever size you gave them, sit on a canvas that goes on forever, and a camera moves around them. No layouts
to learn, no config file. (The Dock add-on does stand on yabai's shoulders, see [Credits](#credits-and-licence).)
</details>

<details>
<summary><b>What about battery?</b></summary>

Live windows are the light way to run it. Demo mode uses about 20% more energy while you pan, since it
streams pictures of your windows. The 0.3 numbers above were measured on battery.
</details>

<details>
<summary><b>Does it send anything anywhere?</b></summary>

No analytics, no crash reporting, no accounts. The only thing Sunlight fetches is the update feed. If you turn
on Tell Sunlight (experimental, off by default), each request and your window list go to Anthropic with your
own API key. More under [Privacy](#privacy).
</details>

<details>
<summary><b>More than one display?</b></summary>

The main display gets the canvas, and the others show where their windows are. A canvas on every display is
in Settings › Experimental › Multiple displays.
</details>

<details>
<summary><b>What happens when macOS updates?</b></summary>

Sunlight checks the Dock add-on every time it loads it, and puts in a fresh one if it no longer matches. If
anything else needs doing, Settings › Live Windows says so and the wizard picks up from there.
</details>

## Privacy

No analytics, no crash reporting, no accounts. Sunlight's log and crash reports stay on your Mac
(~/Library/Logs/Sunlight); Diagnose sums them up without window titles, for you to paste where you choose.
The only thing Sunlight sends over the network by itself is the update check (Sparkle fetching the release
feed, `packaging/release.conf`). Window pictures, titles and layouts stay on your Mac.

## Build from source

```sh
make run
```

Needs macOS 15 or later and Xcode 16 or later (the command-line tools are enough). `swift test` runs the tests.
The build signs with the first Developer ID Application or Apple Development identity in your keychain, or
ad-hoc with neither; [INSTALL.md](INSTALL.md#building-from-source) says what each one changes. How the canvas
is drawn, the handoff, the add-on and the known limits are all in [docs/how-it-works.md](docs/how-it-works.md).

## Contributing

Bug reports, ideas and pull requests are welcome. Start with [CONTRIBUTING.md](CONTRIBUTING.md), and see
[SECURITY.md](SECURITY.md) for reporting anything security related privately. What changed in each version is
in [CHANGELOG.md](CHANGELOG.md).

## Credits and licence

Sunlight is MIT licensed, see [LICENSE](LICENSE). Made by spacefarm.

The Dock add-on and its loader in `LiveWindows/osax` are adapted from
[yabai](https://github.com/koekeishiya/yabai)'s scripting addition (MIT, © 2019 Åsmund Vikane), by way of the
macOS 27 fork at [LCS-Dev-Ergos/yabai](https://github.com/LCS-Dev-Ergos/yabai); see
`LiveWindows/osax/LICENSE-yabai.txt`. Huge thanks to everyone who figured out the Dock first.
