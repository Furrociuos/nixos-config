pragma Singleton
import QtQuick
import Quickshell

Singleton {
    id: root
    property bool idleInhibitorEnabled: false

    function caffeinate() {
        idleInhibitorEnabled = !idleInhibitorEnabled;
    }
}
