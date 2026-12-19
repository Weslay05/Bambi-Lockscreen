import QtQuick
import Quickshell

import "./src/" as Main

ShellRoot {
  FloatingWindow {
    visible: true
    width: 500
    height: 300
    title: "Authentication test"

    Main.Surface {
      onAuthenticated: {
          Qt.quit()
      }
    }
  }
}
