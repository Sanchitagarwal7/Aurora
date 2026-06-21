//
//  AppleMusicProvider.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 11/06/26.
//
import Foundation

class AppleMusicProvider{
    static func currentSong() -> Song? {
        let tempArtworkPath =

        NSTemporaryDirectory() + "aurora_artwork.jpg"

        let script = """

        tell application "Music"

            if player state is playing then

                set songName to name of current track

                set artistName to artist of current track

                try

                    set artworkData to data of artwork 1 of current track

                    set outputFile to POSIX file "\(tempArtworkPath)"

                    set fileRef to open for access outputFile with write permission

                    set eof fileRef to 0

                    write artworkData to fileRef

                    close access fileRef

                end try

                return songName & "||" & artistName & "||" & "\(tempArtworkPath)"

            end if

        end tell

        """
        
        var error: NSDictionary?
        
        guard let result = NSAppleScript(source: script)?
            .executeAndReturnError(&error)
            .stringValue else {
            return nil
        }
        
        let parts = result.components(separatedBy: "||")
        
        guard parts.count >= 2 else {
            return nil
        }
        
        return Song(title: parts[0], artist: parts[1], artworkPath: parts.count>2 ? parts[2] : nil)
    }
}
