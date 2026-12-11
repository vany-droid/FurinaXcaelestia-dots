pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Caelestia.Config
import qs.components
import qs.components.controls
import qs.services

Item {
    id: root

    required property PopoutState popouts

    implicitWidth: 340
    implicitHeight: 116

    StyledRect {
        anchors.fill: parent

        color: Colours.tPalette.m3surfaceContainer
        radius: Tokens.rounding.large
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: Tokens.padding.medium
        spacing: Tokens.spacing.medium

        Image {
            Layout.preferredWidth: 72
            Layout.preferredHeight: 72
            Layout.alignment: Qt.AlignVCenter

            asynchronous: true
            fillMode: Image.PreserveAspectCrop
            source: Players.getArtUrl(Players.active)
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: Tokens.spacing.extraSmall

            StyledText {
                Layout.fillWidth: true

                text: Players.active?.trackTitle || "No media"
                font: Tokens.font.body.medium
                elide: Text.ElideRight
            }

            StyledText {
                Layout.fillWidth: true

                text: Players.active?.trackArtist || "Unknown artist"
                color: Colours.palette.m3onSurfaceVariant
                font: Tokens.font.body.small
                elide: Text.ElideRight
            }

            StyledText {
                Layout.fillWidth: true

                text: Players.active?.trackAlbum || ""
                color: Colours.palette.m3onSurfaceVariant
                font: Tokens.font.label.small
                elide: Text.ElideRight
            }
        }

        RowLayout {
            spacing: Tokens.spacing.extraSmall

            IconButton {
                implicitWidth: 36
                implicitHeight: 36

                type: IconButton.Text
                icon: "skip_previous"
                disabled: !Players.active?.canGoPrevious
                onClicked: Players.active?.previous()
            }

            IconButton {
                implicitWidth: 36
                implicitHeight: 36

                type: IconButton.Filled
                icon: Players.active?.isPlaying ? "pause" : "play_arrow"
                disabled: !Players.active?.canTogglePlaying
                onClicked: Players.active?.togglePlaying()
            }

            IconButton {
                implicitWidth: 36
                implicitHeight: 36

                type: IconButton.Text
                icon: "skip_next"
                disabled: !Players.active?.canGoNext
                onClicked: Players.active?.next()
            }
        }
    }
}
