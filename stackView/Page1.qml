import QtQuick 2.12



import QtQuick.Controls 2.12
import "./singlton"
Page {
    title: "Page 1"

    Rectangle {
        anchors.fill: parent
        color: "lightblue"

        Button {
            text: "Go to Page 3"
            anchors.centerIn: parent
            onClicked: {
                // stackView 是父级 ApplicationWindow 的 id，需要通过 parent 或传递引用
                //stackView.push("Page1.qml")
                Globals.stackView.push("Page3.qml")
            }
        }
    }
}
