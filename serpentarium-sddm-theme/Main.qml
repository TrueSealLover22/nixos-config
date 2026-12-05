import QtQuick
import QtQuick.Controls
import QtQuick.Effects

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: root.cBase

    Loader { id: gen; source: "file:///var/lib/sddm-theme/Colors.qml" }
    readonly property var g: gen.item
    readonly property color cText:      g ? g.text      : (config.text      || "#e0e0e0")
    readonly property color cTextDim:   g ? g.textDim   : (config.textDim   || "#b3b3b3")
    readonly property color cMuted:     g ? g.muted     : (config.muted     || "#808080")
    readonly property color cRaised:    g ? g.raised    : (config.raised    || "#4d4d4d")
    readonly property color cSurface:   g ? g.surface   : (config.surface   || "#333333")
    readonly property color cContainer: g ? g.container : (config.container || "#1a1a1a")
    readonly property color cCard:      g ? g.card      : (config.card      || "#0d0d0d")
    readonly property color cBase:      g ? g.base      : (config.base      || "#000000")
    // ---- Shape tokens ----
    readonly property int radiusMd: 14
    readonly property int chipHeight: 52

    property bool failed: false

    function doLogin() {
        sddm.login(user.text, pass.text, session.currentIndex)
    }

    // ---- Icons (drawn, so no icon font needed) ----
    component LockIcon: Item {
        id: ic
        property color tint: root.cTextDim
        width: 16; height: 20
        Rectangle {
            x: 3; y: 0; width: 10; height: 12; radius: 5
            color: "transparent"; border.width: 2; border.color: ic.tint
        }
        Rectangle { x: 0; y: 8; width: 16; height: 12; radius: 3; color: ic.tint }
    }

    component UserIcon: Item {
        id: ic
        property color tint: root.cText
        width: 18; height: 20
        Rectangle { x: 5; y: 0; width: 8; height: 8; radius: 4; color: ic.tint }
        Item {
            x: 1; y: 10; width: 16; height: 8; clip: true
            Rectangle { width: 16; height: 16; radius: 8; color: ic.tint }
        }
    }

    // ---- Reusable pill button (power buttons) ----
    component PillButton: Rectangle {
        id: pb
        property string label
        signal clicked()
        width: t.implicitWidth + 36
        height: 40
        radius: root.radiusMd
        color: pbArea.containsMouse ? root.cRaised : root.cSurface
        Behavior on color { ColorAnimation { duration: 120 } }
        Text {
            id: t
            anchors.centerIn: parent
            text: pb.label
            color: root.cText
            font.family: root.fontFamily
            font.pixelSize: 14
            font.weight: Font.Medium
        }
        MouseArea {
            id: pbArea
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: pb.clicked()
        }
    }

    // ---- Blurred background ----
    Image {
    id: bg
    anchors.fill: parent
    source: "file:///var/lib/sddm-theme/wallpaper"
    fillMode: Image.PreserveAspectCrop
    visible: false
    property bool triedFallback: false
    onStatusChanged: if (status === Image.Error && !triedFallback) {
        triedFallback = true
        source = config.background
      }
    }

    MultiEffect {
        anchors.fill: parent
        source: bg
        blurEnabled: true
        blurMax: 64
        blur: 1.0
    }
    Rectangle { anchors.fill: parent; color: root.cBase; opacity: 0.55 }

    Connections {
        target: sddm
        function onLoginFailed() {
            pass.text = ""
            root.failed = true
            shakeAnim.restart()
            pass.forceActiveFocus()
        }
    }

    
    // ---- Card ----
    Rectangle {
    id: card
    width: 900
    height: form.implicitHeight + 56
    anchors.centerIn: parent
    radius: 28
    color: root.cCard
    opacity: 0.94

        // ---- Left: clock ----
    Column {
        id: clockBox
        anchors { left: parent.left; leftMargin: 36; verticalCenter: parent.verticalCenter }
        width: 150
        spacing: -24

        Text {
            id: clockH
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            color: root.cText
            font.family: root.fontFamily
            font.pixelSize: 110
            font.weight: Font.Bold
            lineHeight: 0.85
            text: Qt.formatTime(new Date(), "hh")
        }
        Text {
            id: clockM
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            color: root.cText
            font.family: root.fontFamily
            font.pixelSize: 110
            font.weight: Font.Bold
            lineHeight: 0.85
            text: Qt.formatTime(new Date(), "mm")
        }
        Timer {
            interval: 1000; running: true; repeat: true
            onTriggered: {
                var now = new Date()
                clockH.text = Qt.formatTime(now, "hh")
                clockM.text = Qt.formatTime(now, "mm")
             }
        }
    }

    // ---- Right: power buttons ----
    Column {
        id: powerBox
        anchors {
            right: parent.right; rightMargin: 30
            verticalCenter: form.verticalCenter
        }
        height: form.height
        width: 150
        spacing: 12

        PillButton {
            width: parent.width
            height: (parent.height - parent.spacing) / 2
            label: "Reboot"
            onClicked: sddm.reboot()
        }
        PillButton {
            width: parent.width
            height: (parent.height - parent.spacing) / 2
            label: "Power off"
            onClicked: sddm.powerOff()
        }
      }

    // ---- Middle: login form ----
    Column {
        id: form
        anchors {
            left: clockBox.right; leftMargin: 36
            right: powerBox.left; rightMargin: 24
            verticalCenter: parent.verticalCenter
        }
        spacing: 12 

            // Username chip + status chip
            Row {
                width: parent.width
                spacing: 12

                // Username (editable)
                Rectangle {
                    id: userChip
                    width: (parent.width - 12) / 2
                    height: root.chipHeight
                    radius: root.radiusMd
                    color: user.activeFocus ? root.cRaised : root.cSurface
                    Behavior on color { ColorAnimation { duration: 120 } }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.IBeamCursor
                        onClicked: user.forceActiveFocus()
                    }

                    Row {
                        anchors.centerIn: parent
                        spacing: 10
                        UserIcon { anchors.verticalCenter: parent.verticalCenter }
                        TextField {
                            id: user
                            anchors.verticalCenter: parent.verticalCenter
                            width: Math.min(implicitWidth, userChip.width - 72)
                            text: userModel.lastUser
                            placeholderText: "Username"
                            placeholderTextColor: root.cMuted
                            color: root.cText
                            selectionColor: root.cMuted
                            selectedTextColor: root.cBase
                            font.family: root.fontFamily
                            font.pixelSize: 15
                            font.weight: Font.Medium
                            padding: 0
                            leftPadding: 0
                            rightPadding: 0
                            background: null
                            clip: true
                            onAccepted: pass.forceActiveFocus()
                        }
                    }
                }

                // Status chip
                Rectangle {
                    width: (parent.width - 12) / 2
                    height: root.chipHeight
                    radius: root.radiusMd
                    color: root.cSurface

                    Row {
                        anchors.centerIn: parent
                        spacing: 10
                        LockIcon { anchors.verticalCenter: parent.verticalCenter; tint: root.cText }
                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            text: root.failed ? "Wrong password" : "Locked"
                            color: root.cText
                            font.family: root.fontFamily
                            font.pixelSize: 15
                            font.weight: Font.Medium
                        }
                    }
                }
            }

            // Password bar
            Rectangle {
                id: bar
                width: parent.width
                height: 60
                radius: root.radiusMd
                color: root.cSurface

                transform: Translate { id: shake }
                SequentialAnimation {
                    id: shakeAnim
                    NumberAnimation { target: shake; property: "x"; to: -10; duration: 50 }
                    NumberAnimation { target: shake; property: "x"; to: 10; duration: 80 }
                    NumberAnimation { target: shake; property: "x"; to: -6; duration: 70 }
                    NumberAnimation { target: shake; property: "x"; to: 0; duration: 50 }
                }

                // Lock tile
                Rectangle {
                    id: lockTile
                    anchors { left: parent.left; verticalCenter: parent.verticalCenter; leftMargin: 6 }
                    width: 48; height: 48
                    radius: root.radiusMd - 4
                    color: root.cRaised
                    LockIcon { anchors.centerIn: parent; tint: root.cTextDim }
                }

                // Password input
                TextField {
                    id: pass
                    anchors {
                        left: lockTile.right; right: submit.left
                        leftMargin: 14; rightMargin: 8
                        verticalCenter: parent.verticalCenter
                    }
                    height: parent.height
                    echoMode: TextInput.Password
                    passwordCharacter: "●"
                    placeholderText: "Password"
                    placeholderTextColor: root.cMuted
                    color: root.cText
                    selectionColor: root.cMuted
                    selectedTextColor: root.cBase
                    font.family: root.fontFamily
                    font.pixelSize: 16
                    padding: 0
                    leftPadding: 0
                    background: null
                    verticalAlignment: TextInput.AlignVCenter
                    onAccepted: root.doLogin()
                    onTextChanged: root.failed = false
                }

                // Submit button
                Rectangle {
                    id: submit
                    anchors { right: parent.right; verticalCenter: parent.verticalCenter; rightMargin: 6 }
                    width: 48; height: 48
                    radius: root.radiusMd - 4
                    color: submitArea.pressed ? root.cTextDim : root.cText
                    Behavior on color { ColorAnimation { duration: 120 } }

                    Text {
                        anchors.centerIn: parent
                        anchors.verticalCenterOffset: -2
                        text: "›"
                        color: root.cMuted
                        font.family: root.fontFamily
                        font.pixelSize: 30
                        font.weight: Font.Bold
                    }
                    MouseArea {
                        id: submitArea
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.doLogin()
                    }
                }
            }

            // Session chip
            ComboBox {
                id: session
                anchors.horizontalCenter: parent.horizontalCenter
                width: parent.width
                height: root.chipHeight
                model: sessionModel
                textRole: "name"
                currentIndex: sessionModel.lastIndex

                contentItem: Text {
                    leftPadding: 16
                    rightPadding: 32
                    text: session.displayText
                    color: root.cText
                    font.family: root.fontFamily
                    font.pixelSize: 14
                    font.weight: Font.Medium
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                }
                indicator: Text {
                    x: session.width - width - 14
                    y: (session.height - height) / 2
                    text: "▾"
                    color: root.cTextDim
                    font.pixelSize: 14
                    rotation: session.popup.visible ? 180 : 0
                    Behavior on rotation { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } }
                }
                background: Rectangle {
                    radius: root.radiusMd
                    color: session.hovered || session.popup.visible ? root.cRaised : root.cSurface
                    Behavior on color { ColorAnimation { duration: 120 } }
                }
                delegate: ItemDelegate {
                    id: dlg
                    width: session.width - 8
                    height: 40
                    highlighted: session.highlightedIndex === index
                    contentItem: Text {
                        text: model.name
                        color: root.cText
                        font.family: root.fontFamily
                        font.pixelSize: 14
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    background: Rectangle {
                        radius: root.radiusMd - 4
                        color: root.cMuted
                        opacity: dlg.highlighted ? 0.35 : 0
                        Behavior on opacity { NumberAnimation { duration: 120 } }
                    }
                }
                popup: Popup {
                    y: session.height + 4
                    width: session.width
                    padding: 4
                    implicitHeight: contentItem.implicitHeight + 8
                    transformOrigin: Item.Top

                    enter: Transition {
                        ParallelAnimation {
                            NumberAnimation { property: "opacity"; from: 0.0; to: 1.0; duration: 160; easing.type: Easing.OutCubic }
                            NumberAnimation { property: "scale"; from: 0.94; to: 1.0; duration: 160; easing.type: Easing.OutCubic }
                        }
                    }
                    exit: Transition {
                        ParallelAnimation {
                            NumberAnimation { property: "opacity"; from: 1.0; to: 0.0; duration: 110 }
                            NumberAnimation { property: "scale"; from: 1.0; to: 0.96; duration: 110 }
                        }
                    }

                    contentItem: ListView {
                        clip: true
                        implicitHeight: contentHeight
                        model: session.popup.visible ? session.delegateModel : null
                        currentIndex: session.highlightedIndex
                    }
                    background: Rectangle {
                        radius: root.radiusMd
                        color: root.cSurface
                    }
                }
            }
        }
    }

    // ---- Power buttons ----
    
    Component.onCompleted: (user.text === "" ? user : pass).forceActiveFocus()
}
