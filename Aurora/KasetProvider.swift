import Foundation
import AppKit

final class KasetProvider: MusicProvider {

    func isRunning() -> Bool {

        NSWorkspace.shared.runningApplications.contains {
            $0.localizedName == "Kaset"
        }
    }
    
    func currentSong() -> Song? {

        let script = """
        tell application "Kaset"
            get player info
        end tell
        """

        var error: NSDictionary?

        let output = NSAppleScript(source: script)?
            .executeAndReturnError(&error)

        guard let jsonString = output?.stringValue else {

            print(error ?? "Unknown Error")

            return nil
        }

        guard let data = jsonString.data(using: .utf8) else {
            return nil
        }

        do {

            let json = try JSONSerialization.jsonObject(
                with: data
            ) as? [String: Any]

            guard
                let track = json?["currentTrack"] as? [String: Any]
            else {
                return nil
            }

            let title =
                track["name"] as? String ?? "Unknown"

            let artist =
                track["artist"] as? String ?? "Unknown"

            let album =
                track["album"] as? String

            let artworkURL =
                track["artworkURL"] as? String

            let isPlaying =
                json?["isPlaying"] as? Bool ?? false
            
            let position =
                json?["position"] as? Double ?? 0

            let duration =
                json?["duration"] as? Double ?? 1

            return Song(
                title: title,
                artist: artist,
                source: "Kaset",
                album: album,
                artworkURL: artworkURL,
                isPlaying: isPlaying,
                position: position,
                duration: duration
            )

        } catch {

            print(error)

            return nil
        }
    }

    func playPause() {

        let script = """
        tell application "Kaset"
            playpause
        end tell
        """

        NSAppleScript(source: script)?
            .executeAndReturnError(nil)
    }

    func nextSong() {

        let script = """
        tell application "Kaset"
            next track
        end tell
        """

        NSAppleScript(source: script)?
            .executeAndReturnError(nil)
    }

    func prevSong() {

        let script = """
        tell application "Kaset"
            previous track
        end tell
        """

        NSAppleScript(source: script)?
            .executeAndReturnError(nil)
    }
}
