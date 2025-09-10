import QtQuick 2.12

// Page2.qml

import QtQuick.Controls 2.12
import "./singlton"
Page {
    title: "Page 3"

    Rectangle {
        anchors.fill: parent
        color: "lightblue"

        Button {
            text: "Go to Page 1"
            anchors.centerIn: parent
            onClicked: {
                // stackView 是父级 ApplicationWindow 的 id，需要通过 parent 或传递引用
                //stackView.push("Page3.qml")
                Globals.stackView.push("Page1.qml")
            }
        }
    }
}
