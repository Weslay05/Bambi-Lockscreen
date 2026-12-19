import QtQuick
import Quickshell.Services.Pam

Item {
  id: root

  property string password: ""

  signal authenticationFinished(bool success)

  PamContext {
    id: pam

    onPamMessage: {
      if (responseRequired) {
        pam.respond(root.password)
      }
    }

    onCompleted: result => {
      root.password = ""

      root.authenticationFinished(
        result === PamResult.Success
      )
    }
  }

  function authenticate(input) {
    if (pam.active)
      return false

    root.password = input
    return pam.start()
  }
}
