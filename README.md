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

[Everything in the command box →](#command-box)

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

[Everything it understands →](#answers)

### World clocks

`Time ›` in the command box lists your cities on a world map, with each one's offset from UTC. Add your team's cities in the config.

<p align="center">
  <img src="assets/screenshots/time-map.png" width="720" alt="World clocks on a map">
</p>

[Time zones →](#time-zones)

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

[Clipboard and snippets →](#clipboard-manager--snippets)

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

[All window commands →](#window-movement)

### Window switcher (off by default)

A `cmd+tab` that switches between windows instead of apps, in the order you last used them. It is off by default so `cmd+tab` keeps working the way macOS does. To turn it on, add this to `~/.shorty/config.yaml`:

```yaml
hotkeys:
  window-switcher:
    all-windows: cmd+tab      # every window
    current-app: cmd+grave    # windows of the app you are in
```

Any keys with a modifier work, if you would rather keep `cmd+tab` for macOS. To turn it off again, remove those lines or write `window-switcher: off`.

[How the switcher works →](#window-switcher)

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
- **App shortcuts**: one key per app, or per window, such as one VS Code project. See below.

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
- **One window, not the whole app:** add `title-contains: project-a` to a shortcut. [App shortcuts](#global-app-shortcuts) lists every way to pick a window.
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
Set its key to `off` under `hotkeys`. With no key, the feature does not run at all. See [Hotkeys](#hotkeys).

---

## Reference

### Global App Shortcuts

Bind a global hotkey to a specific window. Example: `cmd+option+1` always brings your "project-a" VS Code window to the front, even if another VS Code window is focused or the target is minimized.

Shorty finds the window by bundle ID, app name, executable path, and optional window metadata (title, document, URL, Accessibility identifier), unminimizes it if needed, and brings it to the front.

Shortcuts live in the YAML config:

```yaml
shortcuts:
  project-a:
    hotkey: cmd+option+1
    bundle-id: com.microsoft.VSCode
    title-regex: project-a
```

Each key under `shortcuts` is the shortcut id shown in logs and in the window switcher. `Config.sample.yaml` has an example for every matcher.

#### Shortcut Fields

- `hotkey`: Global shortcut like `cmd+option+1`, `ctrl+shift+f3`, `cmd+alt+space`.
- `bundle-id`: Exact macOS bundle identifier, e.g. `com.microsoft.VSCode`.
- `app-name-regex`: Optional regex for the app display name.
- `executable-path-prefix`: Optional plain prefix for the app executable path. Use a normal path like `/Applications/Cursor.app/`, with no `^` or regex escaping.
- `title-regex`: Optional regex applied to the window title.
- `title-contains`: Optional case-insensitive plain substring match on the window title.
- `document-regex`: Optional regex applied to the window document path when the app exposes one.
- `url-regex`: Optional regex applied to the window URL when the app exposes one.
- `identifier-regex`: Optional regex applied to the Accessibility identifier when the app exposes one.
- `window-index`: Optional zero-based index if multiple windows match. Defaults to `0`.

At least one matcher must be set: `bundle-id`, `app-name-regex`, `executable-path-prefix`, `title-regex`, `title-contains`, `document-regex`, `url-regex`, or `identifier-regex`.

#### Finding Match Values

The menu bar `Show Windows` item lists the open windows and their match values. From a terminal, which needs Accessibility approval for the terminal app itself:

```bash
/Applications/Shorty.app/Contents/MacOS/Shorty --list-windows
/Applications/Shorty.app/Contents/MacOS/Shorty --list-windows --verbose
```

Plain mode prints one block per accessible window:

```text
Bundle ID: com.example.App
Window title: Project
Best match value: file:///Users/example/project/file.txt
```

Verbose mode also prints `appWindowIndex`, `document`, `url`, `identifier`, `executablePath`, `role` / `subrole`, `position` / `size`, and `minimized`.

If you already know the app name:

```bash
osascript -e 'id of app "Visual Studio Code"'
mdls -name kMDItemCFBundleIdentifier -r /Applications/Visual\ Studio\ Code.app
```

#### Tips

- VS Code usually exposes enough title text for project-level matching.
- Cursor, Zed, and other editors may expose a more useful `document` or `url` than `title`; check with `--list-windows --verbose`.
- If you run multiple installs with the same bundle ID, match the install with `executable-path-prefix` and leave out window-title matchers.
- If an app does not expose useful window metadata, combine `bundle-id` with a broader `title-regex`.

### Window Switcher

Off by default, so `cmd+tab` stays the macOS app switcher. Turn it on by binding its keys in `~/.shorty/config.yaml`:

```yaml
hotkeys:
  window-switcher:
    all-windows: cmd+tab
    current-app: cmd+grave
```

| Config key | Suggested hotkey | Action |
| --- | --- | --- |
| `all-windows` | `cmd+tab` | Show all windows in last-use order |
| `current-app` | `cmd+tilde/backquote` | Show windows of the current app in last-use order |

Bind one or both, to any key with a modifier. The examples below assume the suggested keys.

Keep holding Command and press Tab or tilde/backquote again to move down. Shift-Tab moves up. Release Command to activate the selected window. Escape cancels.

If a window matches a configured app shortcut, the switcher shows that shortcut id before the title. Shortcuts that depend on document, URL, or identifier metadata are labeled once Shorty's background metadata cache has refreshed.

#### Window Movement

Rectangle-style hotkeys for the focused window. The config name of each is in
brackets, for the `hotkeys.window-movement` block.

| Hotkey | Action |
| --- | --- |
| `ctrl+option+left` (`left-half`) | Left half of the current monitor. If already there, right half of the monitor to the left (wraps). With one monitor, pressing again does nothing. |
| `ctrl+option+right` (`right-half`) | Right half of the current monitor. If already there, left half of the monitor to the right (wraps). With one monitor, pressing again does nothing. |
| `ctrl+option+up` (`top-half`) | Top half. If already there, bottom half of the monitor above |
| `ctrl+option+down` (`bottom-half`) | Bottom half. If already there, top half of the monitor below |
| `ctrl+option+shift+left/right/up/down` (`left-cycle`, `right-cycle`, `top-cycle`, `bottom-cycle`) | Half of the current monitor on that side. Pressing again steps it to ⅔, then ⅓, then back to ½, without leaving the monitor |
| `ctrl+option+shift+u/i/j/k` (`top-left`, `top-right`, `bottom-left`, `bottom-right`) | A quarter of the monitor. Pressing again steps the width to ⅔, then ⅓, then back to ½, keeping half the height |
| `ctrl+option+c` (`center`) | Centred at its own size. Pressing again makes it the middle third, full height |
| `ctrl+option+cmd+up` (`maximize`) | Maximize to the current monitor. Pressing again almost maximizes, and back |
| `ctrl+option+equal` / `ctrl+option+minus` (`larger`, `smaller`) | Grow or shrink by a twentieth of the monitor |
| `ctrl+option+delete` (`restore`) | Back where the window was before Shorty first moved it |
| `ctrl+option+cmd+left/right` (`left-monitor`, `right-monitor`) | Move to the monitor on that side, keeping proportional position and size (wraps) |
| _(unbound)_ `up-monitor`, `down-monitor` | The same, for monitors above or below |
| _(unbound)_ `almost-maximize` | Nine tenths of the monitor, centred. Pressing again maximizes, and back |
| _(unbound)_ `full-screen` | Toggles macOS full screen |
| _(unbound)_ `full-screen-left`, `full-screen-right` | macOS Full Screen Tile: the window takes that half of a new full screen space and macOS asks for the window on the other side. Needs macOS 15 and an app with the standard Window menu |
| _(unbound)_ `cascade`, `cascade-app` | Stacks the windows on this desktop, or just the focused app's, each one down and right of the last. The window you are in stays exactly where it is and the rest flow out from its corner |

Every one of these except the vertical monitor moves is also in the command
box, whether or not its hotkey is bound. The plain halves go to the next
monitor on a second press and the `shift` ones resize instead, so a ⅔ window
can still be sent across with the plain key.

Windows stay clear of the menu bar and Dock. An app that refuses to resize is
put back where it was, rather than left moved, and Shorty says which app
refused.

### Clipboard Manager + Snippets

| Hotkey | Action |
| --- | --- |
| `cmd+shift+v` | Open clipboard history and snippets |
| `cmd+shift+b` | Open snippets only |

The picker is a floating panel with a search box. Choosing an item pastes it into the app you were in.

| Key | Action |
| --- | --- |
| type | Filter history and snippets |
| `up` / `down` | Move selection |
| `fn+up` / `fn+down` | Jump a page up or down |
| `cmd+up` / `cmd+down`, `home` / `end` | First or last row loaded |
| `right` | Open folder |
| `left` / `escape` | Leave folder; `escape` at the top closes the picker |
| `return` | Paste |
| `cmd+return` | Copy to the clipboard without pasting |
| `option+return` | Paste as plain text (no formatting) |
| `shift+return` | Trim each line, drop empty lines, join with no separator, save as a new history item, and paste |
| `cmd+.` | Pin or unpin the selected history entry |
| `shift+backspace` | Delete the selected history entry |
| `cmd+v` / `cmd+c` / `cmd+x` / `cmd+a` | Edit the search field |

Escape clears the search first, then leaves a folder, then closes. The paste
modifiers work on click too, and `shift` wins over `cmd`, which wins over
`option`. Deleting is on `shift+backspace` rather than `cmd+backspace`, which
the search box needs for deleting to the start of the line.

#### Clipboard History

- Keeps unpinned history for **30 days** up to **1 GB** total, without duplicates, loaded in pages as you scroll. Set your own retention with:

  ```yaml
  clipboard:
    history-days: 30
    history-max-mb: 1024
    # Optional count cap:
    # history-limit: 10000
  ```

- Keeps plain text and rich text (RTF, HTML, etc.).
- Pinned items (`cmd+.`) live in a `Pinned` section just above `History` and are
  never evicted by retention limits.
- Keeps copied images, up to 50 MB each, beside the history in `ClipboardAssets/`. Pasting writes the image data, not a file path.
- Reads the words in a copied picture, so a screenshot of an error or a page of
  code is listed by what it says and found by searching for it. Reading happens
  on-device, after the entry is stored, so copying never waits for it; pictures
  copied before this existed are read in the background on the next launch.
  What is read is a label and a search key: pasting a screenshot still pastes
  the picture. Turn it off with:

  ```yaml
  clipboard:
    read-images: false
  ```

- Keeps copied files as paths rather than copies, so pasting hands over the file itself. An entry whose file has moved says so and is skipped.
- Skips anything the copier marked private: `org.nspasteboard.ConcealedType`,
  which password managers and Keychain Access set on a copied secret, and the
  transient markers apps use for text a person never typed. Those copies are
  not read off the pasteboard at all.
- Records which app a copy came from, by the front window rather than the frontmost app, so an overlay such as a terminal hotkey window is credited correctly.
- Optional link previews in the detail pane: the same card a social site
  unfurls, built from the page's own `og:` tags, with its picture, title and
  summary. Off by default, because reading a link means fetching it. When
  enabled, a link is fetched only once you select it and rest on it, never
  ahead of time, and each answer is kept on disk for a week so a link seen
  before shows its card at once and never asks the site again. Fetches carry
  no cookies or saved logins, and are skipped for anything but public
  `http`/`https` addresses: nothing on this Mac or the local network
  (`localhost`, private IPs, `.local`, single-word hosts), including through a
  redirect, and nothing that looks like it carries a secret, such as a
  `token`, `code` or `signature` in the query or a `reset`, `verify`,
  `confirm`, `magic` or `login` step in the path. A page with no picture of
  its own shows the site's icon; a page that says nothing about itself shows
  no card. Turn it on with:

  ```yaml
  clipboard:
    link-previews: true
  ```

- Persists across restarts in `~/Library/Application Support/Shorty/Shorty.sqlite`,
  alongside link previews and recently opened files. Copied images and preview
  pictures stay as files beside it, named by the hash of their contents. An
  older install's JSON files are imported on first launch and kept, renamed,
  rather than deleted.
- The right-hand pane shows the entry in full, with its source, type, size and when it was copied.

#### Snippets

Snippets live in the YAML config. A key with a text value is a snippet; a key
with a mapping is a group of snippets (one level deep):

```yaml
snippets:
  Email: me@example.com
  Work:
    Greeting: Hello from Shorty.
  Personal:
    Address: 123 Example St
```

Top-level snippets are listed directly in the picker, each group is a folder,
each key is an item title, and the value is pasted as plain text. Order follows
the config.

Snippets sit above the clipboard history in the picker. The picker opens on the
newest history entry, so snippets are one `up` away and never in the way.


### Command Box

`option+space` opens the command box. It lists what Shorty can do, so there is
nothing to memorise, and converts what you type as you type it.

| Key | Action |
| --- | --- |
| type | Filter by name or keyword, reaching inside lists |
| `up` / `down` | Move selection |
| `fn+up` / `fn+down` | Jump a page up or down |
| `cmd+up` / `cmd+down`, `home` / `end` | First or last row |
| `return` | Run the selection, or open it |
| `right` | Open a list or the picker |
| `left` / `escape` | Go back one level; `escape` at the top closes |

Entries that take you somewhere carry a `›`:

| Entry | What it holds |
| --- | --- |
| `Clipboard History ›` | the picker, with its previews and paste keys |
| `Time ›` | the current time in each configured zone |
| `Applications ›` | Every app on the machine, with its icon. Opening one brings it forward when it is already running |
| `Files ›` | Search your home folder by name and contents, through the Spotlight index. Opens on the files you reached for here, then the ones the Mac opened last. `return` opens a file, `cmd+return` reveals it in Finder, `option+return` copies its path |
| `Window ›` | `Cascade Windows` and `Cascade App Windows`, `Maximize`, `Almost Maximize`, `Make Larger`, `Make Smaller`, the halves, the quarters, `Center`, the monitor moves when a second display is attached, `Full Screen`, `Full Screen Left`, `Full Screen Right`, and `Restore` |
| `Caffeinate` | holds off idle sleep while letting the display sleep, like `caffeinate -i` |

Type or paste a sum, an amount, a date or a timestamp and the box works it
out above the commands; see [Answers](#answers). The commands it matches are
still listed under a divider, one arrow press away.

Searching is fuzzy and reaches into lists, so `sf` finds `Time › San Francisco`
and `maxi` finds `Window › Maximize` without opening either first. Hiding the
box (by toggling its hotkey or switching to another app) keeps your navigation
stack, search text, and caret position for 10 minutes so you can pick up where
you left off; running an action or pressing `escape` all the way out clears it.

The box and the clipboard picker share one window: choosing `Clipboard History`
swaps the contents rather than opening a second panel, and `escape` comes back.

Inside the command box, `cmd+shift+v` / `cmd+shift+b` open the clipboard / snippets picker and insert the chosen text at the cursor.

To turn the command box off, set `command-box: off` under `hotkeys`. Shorty then leaves `option+space` to other apps, and an app shortcut may use it.

### Scratch Pad

A page to work text over before it goes anywhere. The pasteboard is a bad
workbench — every intermediate step overwrites the thing being worked on — so
`cmd+shift+e` opens a plain-text page that stays as it was left: paste
something in, reshape it, and copy out the version you wanted. The command box
reaches it too, as `Scratch Pad`.

Inside the clipboard picker, the pad's hotkey (`cmd+shift+e`) sends the
selected entry to the pad; `escape` comes back to the picker. Text is added
after what is already there rather than replacing it, so the pad can collect
several pieces.

| Key | Does |
| --- | --- |
| `cmd+return` | Copy the whole page and close |
| `shift+cmd+return` | Copy just the selection and close |
| `escape` | Close, leaving the page as it is |

Ordinary editing keys work inside it: `cmd+a`, `cmd+c`, `cmd+v`, `cmd+x`,
`cmd+z` and `shift+cmd+z`.

The page is plain text, so what comes out pastes as itself rather than carrying
formatting from wherever it came from. It is kept across restarts, but it is
one page and not a note: copying out does not clear it, and nothing is
versioned. The footer counts lines, words and characters.

### Hotkeys

Every built-in key lives in an optional top-level `hotkeys` section. Set a key to rebind it, or to `off` to unbind it:

```yaml
hotkeys:
  clipboard-menu: cmd+shift+v
  snippets-menu: cmd+shift+b
  scratch-pad: cmd+shift+e
  command-box: off
  window-switcher:
    all-windows: cmd+tab
    current-app: cmd+grave
  window-movement:
    left-half: ctrl+option+left
    right-half: ctrl+option+right
    left-cycle: ctrl+option+shift+left
    maximize: ctrl+option+cmd+up
    almost-maximize: ctrl+option+cmd+return
    restore: off
    left-monitor: ctrl+option+cmd+left
    right-monitor: ctrl+option+cmd+right
```

- A binding you leave out keeps its default key. Only an explicit `off` unbinds one. `false`, `none` and an empty value also work.
- The window switcher has no default keys: it stays off until you bind them, as above.
- `window-switcher` and `window-movement` take their own keys, or `off` to unbind the whole group in one line.
- No key, no feature: an unbound action is not registered at all, and its background work never starts. With both `window-switcher` keys off, the global event tap and the window index stay down. With `clipboard-menu`, `snippets-menu`, and `command-box` all off, Shorty stops recording clipboard history, since nothing can show it.
- Switcher keys need a modifier, because the switcher cycles while you hold it.
- A built-in binding and an app shortcut cannot share a key. Unbind the built-in to hand the key over.

Bindings apply on config reload, so no restart is needed.

### Answers

Whatever you type or paste into the command box is read as a question, and the
answers sit above the commands, up to three, surest first. The left side of an
answer shows what Shorty took the text to mean, including anything it assumed
(the day, your zone, what a unit stands for), so a wrong guess shows before you
copy it. `return` copies the answer; numbers come without grouping commas.

| Type or paste | Answer |
| --- | --- |
| `12x4`, `2^10`, `5!`, `sqrt 16 + 9`, `45 + 20%`, `20% of 45` | the number |
| `what % is 9 of 45`, `15% off 80`, `10 / 100 as %` | `20%`, `68` (saves 12), `10%` |
| `1765432100`, `1765432100123`, `2026-12-08T14:03:00Z`, an email or log date | the moment in your zone, how long ago, and as ISO 8601 or epoch seconds |
| `3pm pst in rome`, `15:00 tokyo to nyc` | that time in the other zone, day included on both sides |
| `9am in london` | London's 9am in your zone; your 9am in London second |
| `now in tokyo`, `time in london`, `tokyo time` | the current time there |
| `today + 3d`, `now - 1h in pst`, `in 3 weeks`, `3 days ago`, `next friday`, `dec 25`, `12/25` | the date, and how far away it is |
| `9:15 to 17:40`, `days until dec 25`, `since 2026-01-01`, `dec 25 to dec 1` | the span, signed, in days and weekdays or hours |
| `1h30m + 45m`, `3:45 + 1:20`, `8h25m * 5`, `90 min in hours` | the duration |
| `5 km`, `72f`, `6'2"`, `2 cups`, `100 kph`, `5 ft in cm`, `5 N` | the amount in the other system, or in the unit asked for |
| `1.5 GB`, `4 GiB`, `1 Gb`, `100 mbps`, `3 GiB in MB` | the size, with its exact byte count |
| `0xff`, `0b1010`, `255 in hex` | the number in another base |
| `5 km + 300 m`, `100km / 20km/hr`, `1.5 GB / 10 MB/s`, `70 kg × 9.5 m/s²` | the quantity or duration it comes to, in a named unit (665 N) or else in base units (`kg·m·s`) |
| `tomorrow at 10am + (100km / 20km/hr)`, `today 10am + 5h > now + 12h` | the moment, or `true`/`false` |

#### One grammar

Everything is read by one grammar with parentheses, where each value has a
type: a number, an amount of something (a length, a speed, a data size…), a
duration, a moment, or true/false. An operator works wherever the types make
sense and nowhere else, so `5 km + 300 m` is 5.3 km while `5 km + 2 kg` and
`now + now` have no answer. A unit belongs to the number before it, and `/`
straight after a unit carries on dividing it: `20km/hr` is a speed, and a
distance divided by a speed is a duration you can add to a moment.

- Arithmetic: `+ - * / %`, `^` or `**` for powers, `x`, `×`, `÷` and `−` as
  typed, `1_000_000` or `1,000,000`. A comma only groups digits in threes, so
  `log(2,8)` has two arguments.
- Functions take their argument with or without parentheses and bind tighter
  than any operator, so `sqrt 16 + 9` is 13: `sqrt`, `cbrt`, `abs`, `round`,
  `floor`, `ceil`, `ln`, `log` (base 10, or `log(2, 8)`), `log2`, `log10`,
  `exp`, `sin`, `cos`, `tan`, `asin`, `acos`, `atan` (radians), `min`, `max`;
  constants `pi`, `e`, `tau`.
- `%` is a remainder when a value follows it and a percentage otherwise:
  `10 % 3` is 1, `45 + 20%` is 54, `20% of 45` is 9, `2h + 10%` is 2 hours 12
  minutes.
- Comparisons `<`, `>`, `<=`, `>=`, `==`, `!=`, then `and`, `or`, `not`, and
  `true`/`false`.
- `in`, `to` and `as` convert: to a zone (`in tokyo`), a unit (`in miles`,
  `in hours`) or a base (`in hex`).

#### Times and dates

Every time is shown with its day, and every zone with its city and offset:
`Today, Tue Dec 15 · Los Angeles (PST, UTC-8)`. When you name no zone, the
left side says it read the time in yours.

- Moments: `now`, `today`, `tomorrow`, `yesterday`, weekdays (`friday` and
  `next friday` are the next one after today, `last monday` the one before),
  `dec 25`, `25 dec`, `december 25 2026`, `2026-12-25`, `12/25` (in your
  region's order; the left side shows how it was read), clocks such as
  `15:00`, `3pm`, `noon`, `midnight`, and the two together.
- Zones: a city, a country, an abbreviation such as `pst` or `cet`, or an
  identifier such as `Europe/Rome`. A zone after the time is where that time
  is: `3pm pst`. One after `in` or `to` is where to show it, and may be found by
  search, so `in peru` works.
- Durations: `1h`, `30m`, `2d`, `1w`, `3mo`, `1y`, spelled out as `2 hours`
  if you prefer, or `3:45` as hours and minutes. A bare `m` is metres first
  and minutes second, or minutes alone where metres make no sense (`1h30m`,
  `now - 15m`); `mo` is months. Months and years follow the calendar, so
  `jan 31 + 1mo` is Feb 28 and
  `+ 1d` across a daylight-saving change keeps the clock, while `+ 24h` does
  not.
- Spans keep their sign: `dec 25 to dec 1` is -24 days. A span between two
  clock times alone runs forward, so `22:00 to 6:00` is 8 hours.
- Pasted timestamps: epoch seconds (10 digits), milliseconds (13),
  microseconds (16) and nanoseconds (19), ISO 8601, email and HTTP dates, and
  log stamps.

#### Units and data sizes

Lengths, weights, temperatures, volumes, speeds, areas, energy, pressure,
angles and power, with their usual names and abbreviations. With no unit
asked for, the answer is in the other measurement system, scaled to read well:
`5 km` is 3.11 miles, `188 cm` is 6′ 2″, `0.2 km` is 656 feet. A one-letter
unit is a guess, so the left side spells it out: `5m` reads as metres. Volumes
are US unless you say `imperial` or `uk`.

Data sizes never leave you to guess which kind of unit you are looking at.
`KB`, `MB`, `GB` and `TB` are 1000-based, as in Finder, and `KiB`, `MiB`, `GiB`
and `TiB` are 1024-based. `Kb`, `Mb` and `Gb` (capital prefix, lower-case `b`)
and `…bps` are bits, shown as `Mbit` so they cannot be misread as bytes. The
left side names the unit and how many bytes it holds, and the answer gives the
other base and the exact byte count: `1.5 GB` is `1.4 GiB`, 1,500,000,000
bytes.

#### What gets no answer

Anything that does not read in full: a half-typed sum, `3pm pst in`, a
division by zero, `km + kg`. A bare number (`42`) answers itself, and a city
alone is for the Time list. `now`, `today` and `tomorrow` alone do answer.

A guess (a constant alone such as `e` or `pi`, a clock alone such as `9:15`,
a bare `5m`) is shown, but `return` stays with the first command under it,
since the guess is as often the start of a search; `↑` selects the answer.
With no command under it, the guess is selected.

### Time Zones

`Time` shows your own zone, named after its city, and UTC. Add more by name, no
identifiers needed:

```yaml
command-box:
  timezones:
    - Tokyo
    - New York
    - Istanbul
```

A city name, a zone identifier such as `Asia/Tokyo`, or an abbreviation such as
`JST` all work, and the name you write becomes the label. A name that does not
resolve fails the config with suggestions.

Behind the list sits a faint world map with a dot on each zone's city. The
selected one pulses. A zone with no city, such as UTC, shows its meridian
instead.

Zones are listed in the order written, and each shows its offset as `UTC-8` or
`UTC+5:30` rather than an abbreviation, since `PST` says nothing about how far
from UTC it is. A configured list replaces the default pair rather than adding
to it. The list opens on your own zone wherever it sits in that order, since
the other cities are read against the time where you are. Typing selects the
best match instead.

### Setup

#### Requirements

- macOS 13+
- Swift 6 / Xcode command line tools
- Accessibility permission

#### Build and Run the App

```bash
./build-app.sh
open ./dist/Shorty.app
```

The app reads its config from `~/.shorty/config.yaml`. On launch it creates
`~/.shorty` if missing and writes the bundled sample to
`~/.shorty/config.sample.yaml`. Without a config Shorty runs the built-in
hotkeys only; [Make It Yours](#make-it-yours) has a starting point.

If `~/.shorty/config.yaml` is missing, Shorty falls back to the old `~/config/shorty.yaml` path. Move that file to `~/.shorty/config.yaml` when you want the hidden folder.

Shorty reloads the config automatically when you save it.

After code changes, run `./build-app.sh --install` to rebuild and install **Shorty Dev** as `/Applications/Shorty Dev.app` (set `SHORTY_INSTALL_DIR` to install elsewhere). Shorty Dev is your local build next to the release:

- Its own bundle ID (`dev.shorty.Shorty.dev`), so macOS keeps a separate Accessibility approval for it and switching between Dev and the release never asks again.
- An orange icon, and a small hammer on the menu bar cup, so the two are not mistaken for each other.
- The same config and clipboard history as the release. Only one runs at a time: `--install` and `install.sh` quit whichever is running, and Dev's menu has `Switch to Shorty` to go back to the release.
- It does not turn on Launch at Login, so the Mac always starts the release.

`./build-app.sh --universal` builds an app that runs on both Apple Silicon and Intel Macs. It builds each architecture separately and merges them with `lipo`, so the Command Line Tools are enough; Xcode is not required.

**Agents installing or relaunching Shorty:** launch it exactly as if the user double-clicked it in Finder, with `open "/Applications/Shorty Dev.app"` for a local build or `open /Applications/Shorty.app` for the release. That hands the app to launchd, so it is not a child of your process and keeps running after the harness or terminal closes. `./build-app.sh --install` already relaunches it this way. Never start the raw binary inside the bundle, and never run it as a background `&` job, a supervised service, or anything else tied to the agent session.

#### Accessibility Permission

On first launch macOS should prompt for Accessibility access. The menu bar `Open Accessibility Settings` item links to the pane. If Shorty is not listed, add it manually in `System Settings > Privacy & Security > Accessibility` (add `dist/Shorty.app` for the app, or the raw binary when running from `.build`).

#### Signing

`build-app.sh` signs the app ad-hoc by default. An ad-hoc signature changes with
every build, so macOS treats each reinstall as a different app and drops its
Accessibility approval. Creating one local signing identity keeps the signature
stable and the approval with it.

Make the identity once:

```bash
Packaging/make-signing-identity.sh
```

It creates a self-signed `Code Signing` certificate named `Shorty Local
Signing` in the login keychain and lets `codesign` use its key. Rerunning it
does nothing once the identity exists.

`build-app.sh` picks it up automatically on the next build. Use another name by
setting `SHORTY_SIGN_IDENTITY`. With no identity present the build still works,
signs ad-hoc, and warns that the permission will reset.

A self-signed certificate is normally untrusted, so `security find-identity -p
codesigning` lists nothing even when signing works. The build therefore tries
the identity and falls back only if `codesign` refuses it.

Approve Accessibility once more after the first signed build: the signature
changes from ad-hoc to the new identity, which macOS sees as a new app. From
then on the approval survives reinstalls.

#### Releasing

Pushing a `v*` tag runs `.github/workflows/release.yml`. It builds a universal
(arm64 + x86_64) app stamped with the tag's version, signs it, and publishes
`Shorty.zip` on GitHub Releases, which `install.sh` downloads.

```bash
git tag v0.2.0 && git push origin v0.2.0
```

Releases are signed with a self-signed identity kept in repo secrets, not a
Developer ID. That is enough because `install.sh` downloads with `curl`, which
does not quarantine the app, so Gatekeeper never checks it, and the fixed
signature keeps Accessibility approval across updates. A zip downloaded in a
browser is quarantined and blocked; point people at the install command.

Create the secrets once, with the `gh` CLI logged in:

```bash
Packaging/make-signing-identity.sh --github-secret
```

Do not rerun it: a new identity changes the release signature, and everyone
has to approve Accessibility again. The release fails rather than signing
ad-hoc when the secrets are missing.

#### Development Build

```bash
./build.sh   # build
./run.sh     # run with repo-local ./config.yaml (gitignored), builds once if missing
```

If the project directory moved and SwiftPM has stale module-cache paths, `build.sh` cleans and retries once.

#### Command Line

```text
Shorty [--config PATH]                       Run (default config: ~/.shorty/config.yaml)
Shorty --validate-config [--config PATH]     Validate config and exit
Shorty --list-windows [--verbose]            Print accessible windows and match values
Shorty --help
```

#### Menu Bar

The icon is a cup, which fills with coffee and steams while `Caffeinate` is
on. If the config fails to load, a warning triangle sits in the cup's corner
and the top of the menu says what went wrong; clicking that line reveals the
config. Shorty keeps running whatever loaded before, and the warning clears
on the next good load.

The menu shows status, config path, and loaded shortcuts, plus `Caffeinate`,
`Show Windows`, `Reload Config`, `Reveal Config`, `Launch at Login`, `Open
Accessibility Settings`, and `Quit`. Long lines are shortened in the middle so
one path cannot stretch the menu; hover for the full text.

The app icon is the same cup, full and steaming, in white on a charcoal tile.
Both come from `Sources/Shorty/CupGlyph.swift`: `build-app.sh` runs
`Packaging/make-icon.sh`, which draws the icon from it, so a change to the cup
shows in both on the next build.
