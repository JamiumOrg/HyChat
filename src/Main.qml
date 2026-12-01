import QtQuick;
import QtQuick.Controls;
import QtQuick.Layouts;
import Qt.labs.StyleKit;

ApplicationWindow {
    id: root;
    visible: true;
    width: 1280;
    height: 720;
    title: qsTr("HyChat");

  Component.onCompleted: {
        // Sets the runtime window context icon dynamically if the platform engine supports it
        if (root.hasOwnProperty("icon")) {
            root.icon.source = "qrc:/desktop_assets/hychat-1.png";
        }
    } 

    StyleKit.style: Style {
        button {
            background {
                width: 180;
                height: 46;
                radius: 12;
                color: "#5865f2";
            }

            text.color: "white";

            hovered.background.color: "#6c78ff";
            pressed.background.scale: 0.95;
    }
     textField {
    background {
        width: 360
        height: 48
        radius: 12

        

        border {
            width: 1
            color: "#303642"
        }
    }

    text.color: "black"


    hovered.background.border.color: "#414a5c"
    focused.background.border.color: "#5865f2"
}
   fonts {
     system.family: "Inter"
     button.family: "Inter"
     label.family: "Inter"
     textField.family: "Inter"
}
    }

    StackView {
        id: stackView;
        anchors.fill: parent;
        initialItem: welcomePage;
    }

    Component {
        id: welcomePage;

        Rectangle {
            anchors.fill: parent;
            color: "#20242b";

            Text {
                id: welcomeText;

                anchors.horizontalCenter: parent.horizontalCenter;
                anchors.top: parent.top;
                anchors.topMargin: 90;

		text: "Welcome to HyChat!";
		font.family: "Inter";
                font.pixelSize: 32;
                font.weight: 700;
                color: "white";
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter;
                anchors.top: welcomeText.bottom;
                anchors.topMargin: 12;

		text: "Free. Open-Source. Privacy-focused. Ad-free.";
		font.family: "Inter";
                font.pixelSize: 16;
                color: "#aeb6c2";
            }

            Button {
                id: welcomeSignInButton;

                anchors.centerIn: parent;

                text: "Sign in";

                icon.source: "qrc:/lucide_assets/icons/log-in.svg";
                icon.width: 20;
                icon.height: 20;
                icon.color: "white";

                onClicked: {
                    stackView.push(signInPage);
                }
            }
        }
    }

    Component {
        id: signInPage;

        Rectangle {
            anchors.fill: parent;
            color: "#20242b";

            Button {
                id: backButton;

                width: 44;
                height: 44;

                anchors.left: parent.left;
                anchors.top: parent.top;
                anchors.leftMargin: 30;
                anchors.topMargin: 30;

                text: "";

                icon.source: "qrc:/lucide_assets/icons/arrow-left.svg";
                icon.width: 20;
                icon.height: 20;
                icon.color: "#ffffff";

                background: Rectangle {
                    radius: width / 2;
                    color: backButton.hovered
                        ? "#363d4b"
                        : "#2a2f38";

                    scale: backButton.pressed ? 0.90 : 1.0;

                    Behavior on color {
                        ColorAnimation {
                            duration: 100;
                        }
                    }

                    Behavior on scale {
                        NumberAnimation {
                            duration: 90;
                            easing.type: Easing.OutQuad;
                        }
                    }
                }

                onClicked: {
                    stackView.pop();
                }
            }

            ColumnLayout {
                anchors.centerIn: parent;

                width: 380;
                spacing: 14;

                Text {
                    text: "Sign in";
                    color: "white";
                    font.pixelSize: 32;
                    font.weight: 700;

                    Layout.alignment: Qt.AlignHCenter;
                }

                Text {
	            text: "Welcome back to HyChat";
		    font.family: "Inter";
                    color: "#aeb6c2";
                    font.pixelSize: 16;

                    Layout.alignment: Qt.AlignHCenter;
                    Layout.bottomMargin: 10;
                }

                TextField {
                    placeholderText: "Email or username";
                    placeholderTextColor: "#707987";
                    Layout.fillWidth: true;
                    Layout.preferredHeight: 48;
                }

                TextField {
			placeholderText: "Password";
			placeholderTextColor: "#707987";
                    echoMode: TextInput.Password;

                    Layout.fillWidth: true;
                    Layout.preferredHeight: 48;
                }

                Button {
                    text: "Sign in";

                    icon.source: "qrc:/lucide_assets/icons/log-in.svg";
                    icon.width: 18;
                    icon.height: 18;
                    icon.color: "white";

                    Layout.alignment: Qt.AlignHCenter;
                    Layout.topMargin: 6;

                    onClicked: {
                        console.log("Dummy Sign in");
                    }
                }

             RowLayout {
    Layout.alignment: Qt.AlignHCenter
    spacing: 6

    Text {
        text: "Don't have an account?"
        color: "#707987"
        font.pixelSize: 13
    }

    Button {
        text: "Create one"
        flat: true
         contentItem: Text {
        text: parent.text
        color: "#7AA2F7" // Blue
        font: parent.font
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
        onClicked: {
            stackView.push(createAccountPage);
        }
    }
} 
            }
        }
}
     Component {
    id: createAccountPage

    Rectangle {
        anchors.fill: parent
        color: "#20242b"

        Button {
            id: createBackButton

            width: 44
            height: 44

            anchors.left: parent.left
            anchors.top: parent.top
            anchors.leftMargin: 30
            anchors.topMargin: 30

            text: ""

            icon.source: "qrc:/lucide_assets/icons/arrow-left.svg"
            icon.width: 20
            icon.height: 20
            icon.color: "white"

            background: Rectangle {
                radius: width / 2
                color: createBackButton.hovered
                    ? "#363d4b"
                    : "#2a2f38"

                scale: createBackButton.pressed ? 0.90 : 1.0
            }

            onClicked: {
                stackView.pop()
            }
        }

        ColumnLayout {
            anchors.centerIn: parent
            width: 380
            spacing: 14

            Text {
                text: "Create an account"
                color: "white"
                font.pixelSize: 32
                font.weight: 700

                Layout.alignment: Qt.AlignHCenter
            }

            Text {
                text: "Join HyChat and start messaging privately."
                color: "#aeb6c2"
                font.pixelSize: 16

                Layout.alignment: Qt.AlignHCenter
                Layout.bottomMargin: 10
            }

            TextField {
                placeholderText: "Username";
                placeholderTextColor: "#707987";
                Layout.fillWidth: true
                Layout.preferredHeight: 48
            }

            TextField {
                placeholderText: "Email"
                placeholderTextColor: "#707987"
                Layout.fillWidth: true
                Layout.preferredHeight: 48
            }

            TextField {
		    placeholderText: "Password"
		    placeholderTextColor: "#707987";
                echoMode: TextInput.Password

                Layout.fillWidth: true
                Layout.preferredHeight: 48
            }

            TextField {
                placeholderText: "Confirm password"
		placeholderTextColor: "#707987";
		echoMode: TextInput.Password
                
                Layout.fillWidth: true
                Layout.preferredHeight: 48
            }

            Button {
                text: "Create account"

                Layout.alignment: Qt.AlignHCenter
                Layout.topMargin: 6

                onClicked: {
                    console.log("Dummy account creation")
                }
            }
        }
    }
}
}

