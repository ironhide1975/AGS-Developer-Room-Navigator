# Developer Room Navigator for AGS

Reusable AGS game script module template based on the recovered room-navigator design.

## Features in this starter module

- Register room numbers and friendly names.
- Query registered room names and numbers by index.
- Search room names with a substring helper.
- Jump to a selected room.
- Return to the previously visited room.
- Open the navigator GUI through `DT_OpenRoomNavigator()`.
- Detect Ctrl+X through `DT_HandleNavigatorKeyPress()`.

## Important: GUI is game-authored

The earlier project conversation confirmed a searchable room list, previous-room navigation, `gDebugRooms`, and Ctrl+X, but did not preserve the GUI control layout or event functions. This starter provides the script logic and uses a GUI named `gDebugRooms`, but does not create the GUI or connect its controls for you. In AGS, create a GUI named `gDebugRooms` with a ListBox named `lstRooms`, a TextBox named `txtSearch`, a Previous button named `btnPrevious`, and a Close button named `btnClose`. Add the event handlers as described below. GUI labels and visual design should be authored by the human publisher/user.

## Add to a game

1. Open your game in AGS Editor.
2. Under Explore Project → Scripts, right-click and choose **New script**. Name it `DeveloperTools`.
3. Open the new module and replace the script body with `DeveloperTools.asc`; replace its header body with `DeveloperTools.ash`.
4. On the module properties, fill in the module description, version, and author.
5. Create the GUI `gDebugRooms`. Add `lstRooms`, `txtSearch`, `btnPrevious`, and `btnClose` controls as above.
6. In each room that should appear, call `DT_RegisterRoom(<room number>, "<friendly room name>");` from the room's `room_Load` event. Example: `DT_RegisterRoom(12, "Office");`
7. In the existing global `on_key_press(eKeyCode keycode)` handler, add `DT_HandleNavigatorKeyPress(keycode);`. If the project has no handler, create the standard AGS global key event function. Keep any existing key handling.
8. Wire the GUI's search box change event to rebuild `lstRooms`, adding only entries for which `DT_MatchesSearch(index, txtSearch.Text)` returns true. Store the source room index as each row's item data so selection maps back to `DT_GetRoomNumber(index)`.
9. Wire the list's selection/double-click event to `DT_GoToRoom(DT_GetRoomNumber(selectedIndex));` using the stored source index.
10. Wire the Previous button to `DT_GoToPreviousRoom()` and Close to `gDebugRooms.Visible = false;`.
11. Compile and test: room registration, filtering, room selection, Ctrl+X, previous-room navigation, same-room selection, and an empty search result.

AGS script modules use paired script/header files and are shared as `.scm` packages. After creating the module, right-click it in Explore Project and choose **Export...** to save a portable `.scm` file for users. The source `.asc`/`.ash` files are included here for review and editing.

## Limitations to review before distribution

- This is a basic template, not the exact original implementation; the original GUI wiring was not recoverable.
- Rooms must register themselves when loaded. A room never visited in the current game session will not appear yet. If you need every room visible immediately, maintain a central room catalog instead.
- The fixed capacity is 500 entries (`DT_MAX_ROOMS`). Increase it if needed.
- Confirm that the exact API spellings and event signatures match the AGS version you target. Compile it in a clean test game before distributing.
- Because the module's source was drafted with AI assistance, review every line, understand it, and disclose AI assistance if you later submit code in a pull request to the AGS repository.

## GitHub publishing route

This is a community game script module, not a native AGS Editor or engine contribution. Publish it in a repository you own (or share it in the AGS community Modules & Plugins board). The AGS source repository contribution guide applies if you propose a change to AGS itself; it asks that new/larger upstream features be discussed in an issue first.

Suggested repository description: `A reusable AGS script module for browsing registered rooms during development.`
Suggested first release: export the tested module as `DeveloperRoomNavigator.scm`, and include it with these source files and the README.

References:
- AGS Script Modules: https://github.com/adventuregamestudio/ags-manual-source/blob/master/ScriptModules.md
- AGS contribution guide: https://github.com/adventuregamestudio/ags/blob/master/CONTRIBUTING.md#pull-requests
- AGS repository: https://github.com/adventuregamestudio/ags
