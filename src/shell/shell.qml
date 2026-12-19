import QtQuick
import Quickshell
import Quickshell.Wayland

import "./src" as Main

ShellRoot {
  WlSessionLock {
    id: sessionLock

    WlSessionLockSurface {
      Main.Surface {
        onAuthenticated: {
          sessionLock.locked = false
        }
      }
    }

    Component.onCompleted: {
      locked = true
    }
  }
}
