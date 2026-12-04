import QtQuick

Item {
    id: root
    property int stage: 0

    Rectangle {
        anchors.fill: parent
        color: "#000000"
    }

    // Soft grey aura behind Tux.
    Image {
        id: aura
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        width: Math.min(parent.width * 0.85, parent.height * 0.90)
        height: width
        source: "images/aura.png"
        fillMode: Image.PreserveAspectFit
        opacity: 1.0
        onStatusChanged: console.log("AURA STATUS:", status)
        smooth: true
    }

    Image {
        id: tux
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        width: Math.min(parent.width * 0.26, parent.height * 0.38)
        height: width
        source: "images/tux.png"
        fillMode: Image.PreserveAspectFit
        smooth: true
    }

    Item {
        id: progress
        width: Math.min(parent.width * 0.43, 620)
        height: 12
        anchors.horizontalCenter: parent.horizontalCenter
        y: parent.height * 0.77

        Rectangle {
            anchors.fill: parent
            radius: height / 2
            color: "#303030"
            border.color: "#666666"
            border.width: 1
        }

        Rectangle {
            id: glow
            x: fill.x
            y: -4
            width: fill.width
            height: parent.height + 8
            radius: height / 2
            color: "#FFFFC928"
            opacity: 0.28
        }

        Rectangle {
            id: fill
            x: 1
            y: 1
            height: parent.height - 2
            width: Math.max(0, (parent.width - 2) * Math.max(0, Math.min(root.stage, 6)) / 6)
            radius: height / 2
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#FFF2A0" }
                GradientStop { position: 0.48; color: "#FFFFD52A" }
                GradientStop { position: 1.0; color: "#FFE7A900" }
            }
            Behavior on width {
                NumberAnimation { duration: 450; easing.type: Easing.OutCubic }
            }
        }
    }
}
