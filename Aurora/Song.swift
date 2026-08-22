//
//  Song.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 11/06/26.
//
import Foundation

struct Song {
    let title: String
    let artist: String
    let source: String

    let album: String?
    let artworkURL: String?

    let isPlaying: Bool
    
    let position: Double
    let duration: Double
}
