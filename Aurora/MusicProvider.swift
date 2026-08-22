//
//  MusicProvider.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 11/06/26.
//

import Foundation

protocol MusicProvider{
    func isRunning()->Bool
    func currentSong()->Song?
    func playPause()
    func nextSong()
    func prevSong()
}
