//
//  PlayerManager.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 11/06/26.
//
import Foundation

final class PlayerManager{
    private let spotify = SpotifyProvider()
    private let appleMusic = AppleMusicProvider()
    private let kaset = KasetProvider()
    
    enum ActivePlayer {
        case spotify
        case kaset
        case appleMusic
        case none
    }
    
    private var activePlayer: ActivePlayer = .none
    private var activeProvider: MusicProvider?
    
    func currentSong() -> Song? {

        if kaset.isRunning(),
           let song = kaset.currentSong() {

            activeProvider = kaset
            return song
        }

        if spotify.isRunning(),
           let song = spotify.currentSong() {

            activeProvider = spotify
            return song
        }

        if appleMusic.isRunning(),
           let song = appleMusic.currentSong() {

            activeProvider = appleMusic
            return song
        }

        activeProvider = nil

        return nil
    }
    
    func playPause() {
        activeProvider?.playPause()
    }

    func nextSong() {
        activeProvider?.nextSong()
    }

    func prevSong() {
        activeProvider?.prevSong()
    }
}
