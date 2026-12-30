<p align="center">
  <img src="assets/icon.png" width="128" alt="Shorty icon">
</p>

<h1 align="center">Shorty</h1>

<p align="center">
  <b>A keyboard launcher for your Mac that keeps everything on your Mac.</b><br>
  Command box, instant answers, clipboard history, snippets and window snapping in one small menu bar app.<br>
  No account. No cloud. Open source.
</p>

<p align="center">
  <img src="assets/screenshots/desktop.jpg" width="900" alt="The Shorty command box open over the desktop">
</p>

## Why Shorty

- **Private by default.** No account, no sign-in, no telemetry. Your clipboard history stays in a file on your Mac, and copies that password managers mark as secret are never stored. The one feature that goes online, link previews, is off until you turn it on.
- **Small and readable.** One Swift app with no third-party services, so anyone, including your security team, can read all of it.
- **Works the moment it starts.** No setup and no config needed: press `option+space`.
- **Keyboard first.** Everything has a key, every key can be changed, and anything you don't want can be switched off.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/cmlad/shorty/main/install.sh | bash
```

Then allow Shorty in **System Settings → Privacy & Security → Accessibility** when macOS asks. That's it: look for the cup in the menu bar.

- Runs on macOS 13 or later, Apple Silicon and Intel.
- Installs to `/Applications` (or `~/Applications` if you cannot write there) and starts at login. Turn that off with `Launch at Login` in the menu.
- **Update:** run the same command again. You keep the Accessibility approval.
- **Uninstall:** quit Shorty from the menu, then delete `Shorty.app` and `~/.shorty`.

Use the command rather than downloading the zip from the Releases page: macOS blocks apps downloaded in a browser unless they are notarized by Apple, and Shorty is not.

## Tour

### `option+space`: the command box

Open an app, find a file, move a window, or start the clipboard history. Type a few letters and search reaches into every list, so `ca` finds Calculator, Calendar and `Window › Cascade Windows` alike.

<table>
  <tr>
    <td><img src="assets/screenshots/command-box.png" alt="The command box"></td>
    <td><img src="assets/screenshots/search.png" alt="Searching for ca across apps and commands"></td>
  </tr>
</table>

| Key | Does |
| --- | --- |
| `return` | Run or open the selection |
| `right` / `left` | Go into a list / come back |
| `escape` | Back one level, then close |

[Everything in the command box →](docs/reference.md#command-box)

### Answers as you type

Type or paste a sum, a unit, a size, a date, a time in another city or a timestamp, and the answer appears before you finish. `return` copies it.

<table>
  <tr>
    <td><img src="assets/screenshots/answer-units.png" alt="70 kg × 9.5 m/s² is 665 N"></td>
    <td><img src="assets/screenshots/answer-transfer.png" alt="1.5 GB / 6.6 MB/s is 3 minutes 47 seconds"></td>
  </tr>
  <tr>
    <td><img src="assets/screenshots/answer-time-zone.png" alt="tomorrow at 10am in sf, shown in your zone"></td>
    <td><img src="assets/screenshots/answer-epoch.png" alt="An epoch timestamp read as a date"></td>
  </tr>
</table>

A few to try: `15% off 80`, `3pm pst in rome`, `days until dec 25`, `5 ft in cm`, `255 in hex`, `1765432100`.

[Everything it understands →](docs/reference.md#answers)

### World clocks

`Time ›` in the command box lists your cities on a world map, with each one's offset from UTC. Add your team's cities in the config.

<p align="center">
  <img src="assets/screenshots/time-map.png" width="720" alt="World clocks on a map">
</p>

[Time zones →](docs/reference.md#time-zones)

### `cmd+shift+v`: clipboard history and snippets

Everything you copy, searchable: text, links, images (found by the words in them), and files. Snippets you write in the config sit on top, and pinned items never expire.

<p align="center">
  <img src="assets/screenshots/clipboard.png" width="720" alt="Clipboard history with snippets, pinned items and an image preview">
</p>

| Key | Does |
| --- | --- |
| `return` | Paste into the app you were in |
| `option+return` | Paste as plain text |
| `cmd+.` | Pin or unpin |
| `cmd+shift+b` | Open just the snippets |

[Clipboard and snippets →](docs/reference.md#clipboard-manager--snippets)

### `ctrl+option+arrows`: window snapping

Halves, quarters, thirds, center, maximize and moving between monitors, all from the keyboard. Every command is also in the command box under `Window ›`, with its key next to it.

<p align="center">
  <img src="assets/screenshots/window-commands.png" width="720" alt="Window commands with their hotkeys">
</p>

| Key | Does |
| --- | --- |
| `ctrl+option+left` / `right` / `up` / `down` | Snap to that half; press again to move to the next monitor |
| `ctrl+option+cmd+up` | Maximize |
| `ctrl+option+c` | Center |
| `ctrl+option+delete` | Put it back where it was |

[All window commands →](docs/reference.md#window-movement)

### Window switcher (off by default)

A `cmd+tab` that switches between windows instead of apps, in the order you last used them. It is off by default so `cmd+tab` keeps working the way macOS does. To turn it on, add this to `~/.shorty/config.yaml`:

```yaml
hotkeys:
  window-switcher:
    all-windows: cmd+tab      # every window
    current-app: cmd+grave    # windows of the app you are in
```

Any keys with a modifier work, if you would rather keep `cmd+tab` for macOS. To turn it off again, remove those lines or write `window-switcher: off`.

[How the switcher works →](docs/reference.md#window-switcher)

### Caffeinate: keep the Mac awake

Leaving a coding agent working through a long task while you step away? Turn on `Caffeinate` from the menu bar or the command box (`option+space`, type `caf`, `return`), and the Mac won't go to sleep halfway through the session. The screen still turns off on its own schedule, the same as `caffeinate -i` in a terminal, but there's no extra terminal to keep open and nothing to remember to wrap around the command. It works just as well for long builds and downloads.

<table align="center">
  <tr>
    <td align="center"><img src="assets/screenshots/cup-off.png" width="80" alt="Empty cup: Caffeinate off"></td>
    <td align="center"><img src="assets/screenshots/cup-on.png" width="80" alt="Full, steaming cup: Caffeinate on"></td>
  </tr>
  <tr>
    <td align="center">Off: the Mac sleeps as usual</td>
    <td align="center">On: the Mac stays awake</td>
  </tr>
</table>

You can always see whether it is on: the cup in the menu bar fills with coffee and steams, and the command box shows a green dot next to `Caffeinate`. Turn it off the same way. It also ends when Shorty quits, so a forgotten Caffeinate never outlives the app.

### And a few more

- **Scratch pad** (`cmd+shift+e`): a plain-text page to clean up text before it goes anywhere.
- **App shortcuts**: one key per app, or per window, such as one project in your editor. See [App Shortcuts](docs/reference.md#global-app-shortcuts).

## Make It Yours

Shorty reads `~/.shorty/config.yaml` and reloads it whenever you save, so there is no restart. With no file at all, everything above already works except the window switcher. This is a good first config: change the apps to yours and delete what you don't want.

```yaml
# One key per app: brings it to the front.
shortcuts:
  browser:
    hotkey: cmd+option+1
    bundle-id: com.google.Chrome
  slack:
    hotkey: cmd+option+2
    bundle-id: com.tinyspeck.slackmacgap

# Text you paste often. A name with a list under it becomes a folder.
snippets:
  Email: me@example.com
  Replies:
    Thanks: Thanks, I'll take a look today.

# Your team's cities in the Time list.
command-box:
  timezones:
    - New York
    - London
    - Tokyo

# Change or switch off any built-in key.
hotkeys:
  window-switcher:
    all-windows: cmd+tab
```

- **Find an app's `bundle-id`** with `Show Windows` in the menu bar, which lists every open window with its bundle ID and title. Or ask macOS: `osascript -e 'id of app "Slack"'`.
- **One window, not the whole app:** add `title-contains: project-a` to a shortcut. [App shortcuts](docs/reference.md#global-app-shortcuts) lists every way to pick a window.
- **Mistakes are safe.** If the file has an error, the cup in the menu bar gets a warning sign, the menu says what is wrong, and Shorty keeps running with what last loaded.
- **Every option, with its default,** is in `~/.shorty/config.sample.yaml`, which Shorty keeps up to date. Copy what you need from it rather than the whole file, whose example shortcuts point at made-up windows.

## FAQ

**Nothing happens when I press a window key, or app shortcuts do nothing.**
Shorty needs Accessibility access to see and move windows. Open it from the menu bar (`Open Accessibility Settings`) and make sure Shorty is switched on. App shortcuts also only bring forward an app that is already running; to start an app, type its name in the command box.

**`option+space` opens Raycast or Alfred instead.**
Only one app can have a key. Change the other app's key, or give Shorty another one:
```yaml
hotkeys:
  command-box: cmd+space   # after you free it in System Settings → Keyboard → Keyboard Shortcuts → Spotlight
```

**macOS says Shorty "cannot be opened" or "is damaged".**
The zip was downloaded in a browser. Install with the command under [Install](#install) instead.

**Where is my clipboard history, and how do I clear it?**
In `~/Library/Application Support/Shorty/` on your Mac, and nowhere else. It keeps 30 days or 1 GB, whichever comes first, and you can change both. Delete a single entry with `shift+backspace` in the picker.

**How do I turn a feature off?**
Set its key to `off` under `hotkeys`. With no key, the feature does not run at all. See [Hotkeys](docs/reference.md#hotkeys).

## More

- [Reference](docs/reference.md): every feature, key and option.
- [Contributing](CONTRIBUTING.md): building Shorty, local Dev builds, signing and releases.
