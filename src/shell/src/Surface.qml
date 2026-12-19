import QtQuick
import Quickshell

import "./services" as Service

Rectangle {
	id: root

	signal authenticated()

	anchors.fill: parent
	color: "#1e1e2e"

	MouseArea {
		anchors.fill: parent
		cursorShape: Qt.BlankCursor
		acceptedButtons: Qt.NoButton
	}

	Service.Pam {
		id: auth

		onAuthenticationFinished: success => {
			if (success) {
				console.log("Authenticated!")
				root.authenticated()
			} else {
				status.text = "Authentication failed!"
			}
		}
	}

	Column {
		anchors.centerIn: parent
		spacing: 15
		width: 250

		Text {
			text: "Enter password"
			color: "white"
			font.pixelSize: 24
		}

		TextInput {
			id: password
			width: parent.width
			color: "white"
			echoMode: TextInput.Password
			focus: true

			onAccepted: {
				status.text = "Authenticating..."
				auth.authenticate(password.text)
				password.clear()
			}
		}

		Text {
			id: status
			color: "#a6adc8"
			text: "Press Enter to continue"
		}
	}
}
