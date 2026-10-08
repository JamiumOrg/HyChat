import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt.labs.StyleKit

ApplicationWindow {
    id: root
    visible: true
    width: 1280
    height: 720
    title: qsTr("HyChat")

    StyleKit.style: Style {
        button {
            background {
                implicitWidth: 140
                implicitHeight: 46
                radius: 12
                color: "#5865f2"
            }

            text.color: "white"

            hovered.background.color: "#6c78ff"
            pressed.background.scale: 0.95
        }
    }

    StackView {
        id: stackView
        anchors.fill: parent

        initialItem: welcomePage
    }

    Component {
        id: welcomePage

        Rectangle {
            color: "#20242b"

            Text {
                id: welcomeText

                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: parent.top
                anchors.topMargin: 90

                text: "Welcome to HyChat!"
                font.pixelSize: 32
                font.weight: 700
                color: "white"
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.top: welcomeText.bottom
                anchors.topMargin: 12

                text: "Free. Open-Source. Privacy-focused. Ad-free."
                font.pixelSize: 16
                color: "#aeb6c2"
            }

            Button {
                anchors.centerIn: parent
                text: "Sign in"
                icon.source: "lucide_assets/icons/log-in.svg"
    icon.width: 20
    icon.height: 20
    icon.color: "white"

                onClicked: {
                    stackView.push(signInPage)
                }
            }
        }
    }

    Component {
        id: signInPage

        Rectangle {
            color: "#20242b"

            Text {
                anchors.centerIn: parent

                text: "Sign-in Page (Dummy)"
                color: "white"
                font.pixelSize: 28
                font.weight: 700
            }
        }
    }
}
