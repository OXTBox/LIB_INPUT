# User keybinds catalogue (LIB_INPUT): keys written into the code today

3 Dec 2026 (Opus, tube k1-01). The list to open up to user keybinds **later, one bubble each, only on
the owner's word**. Nothing here has been changed. Made by reading every `.livecodescript` with a key
handler (`rawKeyDown`, `keyDown`, `escapeKey`, `commandKeyDown`, `controlKeyDown`); tests, archives
and the raylib examples left out. "wheel" = the mouse wheel, which xTalk sends as rawKey 65308/65309:
not a key, it stays where it is.

## The first users (planned)

| Where | Keys | Bubble |
|---|---|---|
| Sequential Runner front script (`LIB_GIF/livecode/runner_keys.livecodescript`) | Escape = next (fixed); F11 record on/off, F12 end the recording | k1-02 DONE (3 Dec): the first app on user keybinds |
| Game Player (`LIB_DEV/livecode/game_player.livecodescript`) | Escape = pause (fixed), F4 = console, Tab guard | later |

## Every file with its own key handler

| File | Handlers (keys they name) |
|---|---|
| `LIB_BIT/editor/livecode/editor_stack.livecodescript` | commandKeyDown("y" "z"); keyDown(-); rawKeyDown(wheel) |
| `LIB_COMFY/Player/comfy_games.livecodescript` | keyDown(-) |
| `LIB_DEV/PriorityTube/priority_tube.livecodescript` | rawKeyDown(wheel); keyDown(-); escapeKey(-) |
| `LIB_DEV/livecode/board_canvas.livecodescript` | rawKeyDown(wheel); keyDown(-); escapeKey(-) |
| `LIB_DEV/livecode/game_player.livecodescript` | rawKeyDown(Escape F4); escapeKey(-) |
| `LIB_DEV/livecode/priority_tube.livecodescript` | rawKeyDown(wheel); keyDown(-); escapeKey(-) |
| `LIB_DEV/livecode/status_browser.livecodescript` | rawKeyDown(wheel) |
| `LIB_EDITOR/iGame3D_XT/Vibecode3D_Play_Ig3dEditor.livecodescript` | commandKeyDown(-) |
| `LIB_EMITTERS/energy_editor.livecodescript` | keyDown(-); escapeKey(-) |
| `LIB_FACE/face_studio.livecodescript` | keyDown(-) |
| `LIB_GAD/GeneticAnomaly/Vibecode3D_Play_GeneticAnomaly.livecodescript` | rawKeyDown(wheel) |
| `LIB_GAD/battles/gad_battles_stack.livecodescript` | keyDown(-) |
| `LIB_GAD/battles/gad_battles_ui.livecodescript` | keyDown(-); escapeKey(-) |
| `LIB_GAD/ui/GenericaAnyData_04042018a/scripts/MapStack__field_9418_gridSpacing.livecodescript` | keyDown(-) |
| `LIB_GAD/ui/GenericaAnyData_04042018a/scripts/MapStack__stack.livecodescript` | rawKeyDown(Return wheel `) |
| `LIB_GAMES/Vibecode3D_Games/Vibecode3D_Play_DeadDays.livecodescript` | rawKeyDown(Escape) |
| `LIB_GAMES/Vibecode3D_Games/Vibecode3D_Play_DeepDive.livecodescript` | keyDown("p") |
| `LIB_GAMES/Vibecode3D_Games/Vibecode3D_Play_InterceptorRun.livecodescript` | rawKeyDown(wheel) |
| `LIB_GAMES/Vibecode3D_Games/Vibecode3D_Play_Simple_Test2.livecodescript` | rawKeyDown(Space) |
| `LIB_GAMES/Vibecode3D_Games/Vibecode3D_Play_Thrmnlra.livecodescript` | keyDown("\") |
| `LIB_GAMES/Vibecode3D_Games/Vibecode3D_Play_demo.livecodescript` | rawKeyDown(Space) |
| `LIB_GAMES/tools/GameNotes.livecodescript` | rawKeyDown(Escape F2 `) |
| `LIB_GIF/livecode/SequentialRunner.livecodescript` | rawKeyDown(Backspace Return Left Right KeypadEnter Delete) |
| `LIB_GIF/livecode/runner_keys.livecodescript` | rawKeyDown(Escape) |
| `LIB_RTS/RTS_Demo.livecodescript` | rawKeyDown(Escape F1 F2 `); keyDown("/" "?") |
| `LIB_TTRPG/livecode/studio_stack.livecodescript` | commandKeyDown("r"); controlKeyDown("r"); escapeKey(-) |
| `LIB_ig3d/Data/Core/Vibecode3D_core.livecodescript` | rawKeyDown(Escape Shift CapsLock) |
| `Vibecode3D/livecode/VIBECODE3D_LIB_MCP_11_11_2026_647PM.livecodescript` | rawKeyDown(Escape Shift CapsLock) |
| `xt3D_Raylib_Livecode_Bridge/testbench/vibe_engine_xt3d.livecodescript` | rawKeyDown(Escape Shift CapsLock) |
| `xt3D_Raylib_Livecode_Bridge/testbench/xt3d_testBench_lib_mcp.livecodescript` | rawKeyDown(Escape wheel); escapeKey(-) |
| `xt3D_Raylib_Livecode_Bridge/testbench/xt3d_testbench.livecodescript` | rawKeyDown(wheel) |

`(-)` = the handler reads the key as a character (`keyDown pKey`) or only passes it on: read the handler
before moving it. Games that read held keys from `the keysDown` (most of LIB_GAMES) are lib_input's
actions files; a user keybinds file may override those later too.

## Not in our hands from xTalk

- **raylib examples** (`xt3D_Raylib_Livecode_Bridge/examples_xt`, 124 files ask `xt3d_IsKeyPressed`):
  a raylib window reads its own keys; xTalk front scripts never see them. `Input/Default/keybind_keys.txt` carries each key's
  raylib number (`Keys.Raylib`) so a bridge-side check can use the same keybinds file (k1-02).
