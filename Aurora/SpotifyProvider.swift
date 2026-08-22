//
//  SpotifyProvider.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 11/06/26.
//
import Foundation
import AppKit

final class SpotifyProvider: MusicProvider {

    func isRunning() -> Bool {

        NSWorkspace.shared.runningApplications.contains {
            $0.bundleIdentifier == "com.spotify.client"
        }
    }
    
    func currentSong() -> Song? {

        let script = """
        tell application "Spotify"

            set songName to name of current track
            set artistName to artist of current track
            set albumName to album of current track

            set stateName to (player state as text)

            set songPosition to player position
            set songDuration to duration of current track

            return songName & "||" & artistName & "||" & albumName & "||" & stateName & "||" & songPosition & "||" & songDuration

        end tell
        """

        var error: NSDictionary?

        let output = NSAppleScript(source: script)?
            .executeAndReturnError(&error)

        guard let result = output?.stringValue else {
            return nil
        }

        let parts = result.components(separatedBy: "||")

        guard parts.count == 6 else {
            return nil
        }

        let album = parts[2]

        let isPlaying = parts[3] == "playing"

        let position =
            Double(parts[4]) ?? 0

        let duration =
            (Double(parts[5]) ?? 0) / 1000

        return Song(
            title: parts[0],
            artist: parts[1],
            source: "Spotify",
            album: album,
            artworkURL: nil,
            isPlaying: isPlaying,
            position: position,
            duration: duration
        )
    }

    func playPause() {

        let script = """
        tell application "Spotify"
            playpause
        end tell
        """

        var error: NSDictionary?
        
        NSAppleScript(source: script)?
            .executeAndReturnError(&error)
    }

    func nextSong() {

        let script = """
        tell application "Spotify"
            next track
        end tell
        """

        NSAppleScript(source: script)?
            .executeAndReturnError(nil)
    }

    func prevSong() {

        let script = """
        tell application "Spotify"
            previous track
        end tell
        """

        NSAppleScript(source: script)?
            .executeAndReturnError(nil)

    }

}
