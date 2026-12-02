// Developer Room Navigator public script header

import function DT_RegisterRoom(int roomNumber, String displayName);
import function DT_GetRoomCount();
import function DT_GetRoomNumber(int index);
import function DT_GetRoomName(int index);
import function DT_GoToRoom(int roomNumber);
import function DT_GoToPreviousRoom();
import function DT_OpenRoomNavigator();
import function DT_HandleNavigatorKeyPress(eKeyCode keycode);
import function DT_MatchesSearch(int index, String searchText);
