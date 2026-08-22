//
//  AppleMusicProvider.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 11/06/26.
//
import Foundation
import AppKit

class AppleMusicProvider: MusicProvider{
    
    func isRunning() -> Bool {

        NSWorkspace.shared.runningApplications.contains {
            $0.bundleIdentifier == "com.apple.Music"
        }
    }
    
    func currentSong() -> Song? {
        let script = """

        tell application "Music"

            set songName to name of current track
            set artistName to artist of current track
            set albumName to album of current track

            set songPosition to player position
            set songDuration to duration of current track

            set stateName to (player state as text)

            return songName & "||" & artistName & "||" & albumName & "||" & stateName & "||" & songPosition & "||" & songDuration

        end tell

        """
        
        var error: NSDictionary?
        
        guard let result = NSAppleScript(source: script)?
            .executeAndReturnError(&error)
            .stringValue else {
            return nil
        }
        
        let parts = result.components(separatedBy: "||")

        guard parts.count == 6 else {
            return nil
        }

        let album = parts[2]

        let isPlaying = parts[3] == "playing"

        let position = Double(parts[4]) ?? 0

        let duration = Double(parts[5]) ?? 0
        
        return Song(
            title: parts[0],
            artist: parts[1],
            source: "Apple Music",
            album: album,
            artworkURL: nil,
            isPlaying: isPlaying,
            position: position,
            duration: duration
        )
    }
    
    func playPause() {
        let script = """
            tell application "Music"
                playpause
            end tell
        """
        NSAppleScript(source: script)?
            .executeAndReturnError(nil)
    }
    
    func nextSong() {

        let script = """
            tell application "Music"
                next track
            end tell
        """

        NSAppleScript(source: script)?

            .executeAndReturnError(nil)

    }

    func prevSong() {

        let script = """
            tell application "Music"
                previous track
            end tell
        """

        NSAppleScript(source: script)?

            .executeAndReturnError(nil)

    }
}
