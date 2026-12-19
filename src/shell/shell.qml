import QtQuick
import Quickshell
import Quickshell.Wayland

import "./src" as Main

ShellRoot {
  WlSessionLock {
    id: sessionLock

    Component.onCompleted: {
      locked = true
    }

    WlSessionLockSurface {
      Main.Surface {
        onAuthenticated: {
          sessionLock.locked = false
          Qt.quit()
        }
      }
    }

  }
}
