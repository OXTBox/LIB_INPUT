# User keybinds (part of LIB_INPUT): plan

Thursday, December 3, 2026, late evening (Opus, tube k1-01). Your words: *LIB_KEYBINDS defines and
catalogues the methods and templates for programmable keyboard scripting at runtime within our games and
apps. Each game/app with keybinds gets `Data/Keybinds/<app_name>_keybinds.<extension>`, the extension
depending on the environment and the way it can read keybinds (xTalk, Python, ...).*

## 1. Where it sits (your answer, 3 Dec late evening)

*"LIB_INPUT is for default control methods we build into your apps, and LIB_KEYBINDS would be something a user
of a runtime could manipulate simply from the keybinds file in the Data folder, so it could act as an override of
our defaults ... put it all under LIB_INPUT as keybinds or user_keybinds ... a tighter LIB_ARRAY."*

So it lives in LIB_INPUT (no LIB_KEYBINDS repo any more):

| | lib_input | lib_user_keybinds |
|---|---|---|
| Who sets it | we do: the controls built into our apps (actions files, presets, the Controls window) | the person running the app: one plain text file in the Data folder |
| What it does | held controls a game polls each step (`Input.Down("jump")`) | overrides our default keys; first for command keys (one press = one action: `record`, `save`, `console`), combos like `Ctrl+S` |
| How the key arrives | `the keysDown`, polled | the `rawKeyDown` message |
| Readers | xTalk | xTalk now; Python and raylib's own windows from the same file |

Both spell keys the same way (`F11`, `PageUp`, `Space`). Later, the user keybinds file could override
lib_input's held controls too, so one file is all a person ever edits; and `keybind_keys.txt` could fold into
`names.txt` (a raylib column there). Not done now.

## 2. The answers in this plan

**File format: one plain-text format for every environment.** `.txt`, UTF-8, tabs between columns,
`#` = comment. xTalk reads it in a few lines, Python in one, a raylib C check could too. So the extension
is `.txt` everywhere today; another extension appears only when an environment cannot read this one
(question 2).

```
# action   keys            note                                  [fixed]
record     F11             start / pause recording the gameplay
end_recording  F12         end this recording (the game keeps going)
next       Escape          close this item and open the next     fixed
save       Ctrl+S          save
```

- Keys by name, from `Input/Default/keybind_keys.txt` (86 names: A-Z, 0-9, F1-F12, arrows, Escape, Return, Tab, the keypad,
  punctuation by name such as `Grave`, `Slash`). More than one key: `F11|Ctrl+R`.
- Modifiers in front, always written in this order: `Ctrl+Alt+Shift+Key`. Shift on a letter is a
  modifier like any other (`S` and `Shift+S` are two keys).

**Key names to codes.** `keybind_keys.txt`: name, rawKey codes (`F11` = 65480, `F12` = 65481, `Escape` = 65307,
letters both cases: `S` = 115,83), the raylib `KEY_` number (`F11` = 300, `Escape` = 256), words for people.
Checked by the test against the library; codes come from the X keysym numbers LiveCode uses (the same as
LIB_INPUT's table). Not yet pressed on a real keyboard: a real press check comes with k1-02.

**Defaults vs the user's file.**
- The app ships its defaults file beside its script (`<App>_keybinds.txt`; `templates/example_keybinds.txt`
  shows the form).
- The first time it loads, the user gets a full copy in `<Data folder>/Keybinds/<App>_keybinds.txt`, to
  read and edit by hand. Delete it = the defaults again.
- The user's file wins action by action. An action the user's file lacks takes the default (so a new
  version's new actions appear). Lines for actions the app does not have, and keys with no name, are left
  out and said (`Keys.Error()`); `fixed` actions keep the app's key whatever the file says.

**Escape** stays `fixed` in the Sequential Runner (your answer 3): the way out is never moved.

**Clashes.** Two actions on one key: allowed and said (`Keys.Clashes()`), as LIB_INPUT does; the action
higher in the file wins. Refused: changing a `fixed` action, taking a `fixed` action's key, a key with no name.

**Where `Data/` is.** LIB_DATA's Data folder when LIB_DATA is in use (`Data.Root()`, default
`Documents/Data`), else `Documents/Data` directly. So the file is `Documents/Data/Keybinds/...`, the same
for a built app. (LIB_CONFIG keeps settings in `Documents/My Games/Vibecode3D/Config`; keybinds are files
people edit and share, so they sit with the other Data kinds. A `Keybinds` kind in LIB_DATA's table can
come later; not needed now.)

## 3. Built now (LIB_INPUT branch `user-keybinds`)

- `Input/Default/keybind_keys.txt`, the key names.
- `livecode/lib_user_keybinds.livecodescript`: `Keys.Load app, defaults` (a path or the text),
  `Keys.Action(rawKey)` (modifiers held now), `Keys.ActionWith(rawKey, mods)`, `Keys.Bind`, `Keys.Reset`,
  `Keys.Clashes`, `Keys.Actions/KeysOf/Note/Fixed`, `Keys.Codes/NameOf/Raylib/Words`, `Keys.Folder/File`,
  `Keys.UseFolder` (tests). Several apps at once (the launcher and a game) keep their own keys.
- `tests/t_user_keybinds.txt`: 54 checks, both engines (made to fail once on purpose: it caught it); a file can never take a fixed key.
- `keybinds/CATALOGUE.md`: every file that has keys written into its code today: the list to move over later,
  one bubble each, only on your word.

Not built: a window to change keys (the user edits the text file for now), the Python reader, raylib's side.

## 4. Next

1. **k1-02** Sequential Runner: `SequentialRunner_keybinds.txt` beside it; its front script asks
   `Keys.Action(pKey, "SequentialRunner")`: F11 record on/off, F12 end the recording, Escape next (fixed).
2. A Python reader (`python/user_keybinds.py`, MIT) when a Python app needs it (xtalk_py).
3. A small "Keys..." window (template colours first, popups on mouseUp, title `FOR OWNER | Keys`), only if
   you want one beyond the text file.
4. The catalogue, one app at a time, on your word.

## 5. Your answers (3 Dec late evening)

| # | Question | Answer |
|---|---|---|
| 1 | Where does it sit? | in LIB_INPUT as user keybinds: the user's override of our defaults, from the Data folder |
| 2 | One `.txt` format? | yes, `.txt` is fine and safer |
| 3 | Escape fixed? | yes, for the Sequential Runner (renamed from Sequence Launcher; "Sequencer" is kept for a bigger feature) |
| 4 | GitHub? | yes, as an example: we will open our other apps to override keys, the recording toggle is the first test |
