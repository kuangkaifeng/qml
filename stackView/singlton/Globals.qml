pragma Singleton
import QtQuick 2.0

QtObject {
    // 保存 StackView 的引用
    property var stackView

    function pushPage(page) {
        if (stackView) {
            stackView.push(page)
        } else {
            console.warn("StackView not assigned yet!")
        }
    }

    function popPage() {
        if (stackView) {
            stackView.pop()
        } else {
            console.warn("StackView not assigned yet!")
        }
    }
}
