# Developer Room Navigator for AGS

A reusable AGS game script module starter, based on the recovered Developer Room Navigator work. The package includes the script source and the actual exported GUI file from the Desktop.

## Included files

- `DeveloperTools.asc` — module implementation
- `DeveloperTools.ash` — public script header
- `gDebugRooms.guf` — AGS exported GUI file
- `RECOVERY_STATUS.txt` — what was recovered and what still needs project-specific setup

## GUI included

`gDebugRooms.guf` is an AGS Editor exported GUI file (format version 2), not a screenshot. It defines a `gDebugRooms` GUI, 260 × 176 pixels, initially hidden. It contains these controls:

- `lblDebugRoomsTitle` and `lblDebugRoomSearch`
- `txtDebugRoomSearch` (OnActivate: `txtDebugRoomSearch_OnActivate`)
- `lstDebugRooms`
- `lblDebugRoomStatus`
- `btnDebugRoomPrevious` (OnClick: `btnDebugRoomPrevious_OnClick`)
- `btnDebugRoomCancel` (OnClick: `btnDebugRoomCancel_OnClick`)
- `btnDebugRoomGo` (OnClick: `btnDebugRoomGo_OnClick`)
- `btnDebugRoomTextSelection`

The exported GUI points its event script module at `GlobalScript.asc`. Add or generate the named event functions in the destination game's GlobalScript, then connect each to the corresponding `DT_...` module functions. The GUI import supplies the controls and layout; it does not supply those game-specific event function bodies or the `DeveloperTools` script module.

## Add the module and GUI to a game

1. Back up the game project first.
2. In AGS Editor, create a script module named `DeveloperTools`. Copy `DeveloperTools.asc` into its script and `DeveloperTools.ash` into its header.
3. In the GUI editor, use its Import GUI command and choose `gDebugRooms.guf`. If a GUI or control name conflicts with an existing project item, resolve that conflict before continuing.
4. Confirm the imported GUI is named `gDebugRooms` and is initially hidden. Check each control's event binding in the Events properties. For any missing event handler, use the Editor to generate one, retaining these names: `txtDebugRoomSearch_OnActivate`, `btnDebugRoomPrevious_OnClick`, `btnDebugRoomCancel_OnClick`, and `btnDebugRoomGo_OnClick`.
5. Implement the event bodies in `GlobalScript.asc`: populate `lstDebugRooms` using the registered room list and current search text; Previous calls `DT_GoToPreviousRoom()`; Go sends the selected room to `DT_GoToRoom(...)`; Cancel hides `gDebugRooms`. Use the generated event signatures in your AGS version.
6. Register each room you want listed by calling `DT_RegisterRoom(roomNumber, "Friendly room name")` from the room script. Example: `DT_RegisterRoom(12, "Office");`
7. Add `DT_HandleNavigatorKeyPress(keycode);` to the game's existing `on_key_press(eKeyCode keycode)` handler to enable Ctrl+X. Preserve the game's existing key handling.
8. Compile and try it in a copy of the game. Check registration, search, Go, Previous, Cancel, Ctrl+X, same-room selection, and an empty result before distributing it.

AGS script modules are reusable pairs of script and header files. After creating and testing the module in AGS Editor, right-click the module in Explore Project and choose **Export...** to create a portable `.scm` file. The `.scm` package is the easiest file for other users to import; keep the `.asc` and `.ash` files in the repository for review.

## Font recommendations

The exported GUI assigns font slot `3` to its text controls. Font slots belong to each game, so slot 3 may refer to a different font—or may not exist—in another project. After importing, assign every text control to a font that exists in the target game.

For a clean result, use one compact, readable font consistently for the search box, room list, status line, and buttons. A slightly larger or bold font can work for the title if the title label is resized to fit. Keep strong contrast between text and background, and preview the GUI at the game's actual resolution. The controls are short, so a taller font can clip labels or button text; enlarge controls if needed.

## Notes

- This is a starter template, not the exact original source implementation; only the GUI export and feature summary were recovered.
- The GUI event handler bodies still need to be connected to the module functions in the target game.
- Rooms register when their room script runs, so rooms not visited during the session will not yet appear.
- The room registry has a fixed capacity of 500 (`DT_MAX_ROOMS`).
- This module has not been compiled or verified in a clean AGS test game. Check API compatibility with your AGS version before sharing.
- The script source was drafted with AI assistance. Review and understand it before publishing. If submitting a code pull request to the AGS repository, their guide asks for AI assistance to be disclosed in the pull request description.

This is a community game script module, not a native AGS Editor or Engine contribution.

## References

- [AGS Script Modules manual](https://github.com/adventuregamestudio/ags-manual-source/blob/master/ScriptModules.md)
- [AGS Editor GUI manual](https://github.com/adventuregamestudio/ags-manual-source/blob/master/EditorGUI.md)
- [AGS contribution guide](https://github.com/adventuregamestudio/ags/blob/master/CONTRIBUTING.md#pull-requests)
