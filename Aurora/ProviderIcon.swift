//
//  ProviderIcon.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 14/06/26.
//
import SwiftUI
import AppKit

struct ProviderIcon: View {

    let source: String

    var body: some View {

        Group {

            switch source {

            case "Spotify":

                Image("spotify")
                    .resizable()
                    .scaledToFit()

            case "Apple Music":

                Image("applemusic")
                    .resizable()
                    .scaledToFit()

            case "Kaset":

                Image("kaset")
                    .resizable()
                    .scaledToFit()

            default:

                Image(systemName: "music.note")
                    .resizable()
                    .scaledToFit()
            }
        }
        .frame(width: 16, height: 16)
    }
}
