pragma ComponentBehavior: Bound

import QtQuick
import Caelestia.Config
import qs.components
import qs.services

StyledRect {
    id: root

    required property var bar
    readonly property int padding: Tokens.padding.extraSmall

    implicitWidth: Tokens.sizes.bar.innerWidth
    implicitHeight: icon.implicitHeight + root.padding * 2

    color: Qt.alpha(Colours.tPalette.m3surfaceContainer, Colours.tPalette.m3surfaceContainer.a)
    radius: Tokens.rounding.full

    MaterialIcon {
        id: icon

        anchors.centerIn: parent
        animate: true
        text: Players.active?.isPlaying ? "music_note" : "music_off"
        color: Colours.palette.m3primary
    }
}
