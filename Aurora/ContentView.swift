//
//  ContentView.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 11/06/26.
//

import SwiftUI
import Combine

struct ContentView: View {
    @State private var songTitle = "Nothing Playing"
    @State private var isPlaying = false
    @State private var artist = ""
    @State private var artworkURL: String = ""
    @State private var windowWidth: CGFloat = 300
    @State private var source = ""
    @State private var position: Double = 0
    @State private var duration: Double = 1
    @State private var hoveringPrev = false
    @State private var hoveringPlay = false
    @State private var hoveringNext = false
    @State private var displayedArtworkURL = ""
    @State private var dominantColor = Color.blue.opacity(0.25)
    
    
    private let playerManager = PlayerManager()
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        
        let progress =
            duration > 0
            ? position / duration
            : 0
        
        ZStack {
            ZStack {

                RoundedRectangle(cornerRadius: 32)
                    .fill(
                        RadialGradient(
                            colors: [
                                dominantColor.opacity(0.6),
                                dominantColor.opacity(0.15),
                                .clear
                            ],
                            center: .topLeading,
                            startRadius: 20,
                            endRadius: 250
                        )
                    )

                RoundedRectangle(cornerRadius: 32)

                    .fill(.ultraThinMaterial)

            }

            HStack(spacing: 12){

                if let url = URL(string: displayedArtworkURL),
                   !displayedArtworkURL.isEmpty {

                    ZStack {
                        Circle()
                            .fill(.black)

                        ForEach(0..<6) { index in

                            Circle()
                                .stroke(
                                    .white.opacity(0.15),
                                    lineWidth: 1
                                )
                                .frame(
                                    width: 70 + CGFloat(index * 7),
                                    height: 70 + CGFloat(index * 7)
                                )
                        }

                        Circle()
                            .fill(.gray.opacity(0.15))
                            .frame(width: 60, height: 60)

                        AsyncImage(url: url) { image in

                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 42, height: 42)
                                .clipShape(Circle())

                        } placeholder: {

                            ProgressView()
                                .frame(width: 50, height: 50)
                        }

                        Circle()
                            .fill(.white.opacity(0.8))
                            .frame(width: 6, height: 6)
                    }
                    .frame(width: 110, height: 110)
                    .shadow(
                        color: .black.opacity(0.4),
                        radius: 8,
                        y: 4
                    )
                    .rotationEffect(
                        .degrees(
                            isPlaying ? 360 : 0
                        )
                    )
                    .animation(
                        isPlaying
                        ? .linear(duration: 12)
                            .repeatForever(autoreverses: false)
                        : .default,
                        value: isPlaying
                    )
                } else {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(.gray.opacity(0.3))
                        .frame(width: 70, height: 70)
                }
                
                VStack(alignment: .leading, spacing: 4) {

                    HStack(alignment: .top) {

                        MarqueeText(text: songTitle)
                            .font(.headline)
                            .fontWeight(.bold)

                        Spacer()

                        ProviderIcon(
                            source: source
                        )
                        .frame(width: 18, height: 18)
                    }
                    
                    MarqueeText(text: artist)
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundStyle(.secondary)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        
                        HStack(spacing: 8) {

                            Text(
                                formatTime(position)
                            )
                            .font(.caption2)

                            WaveformProgressBar(
                                progress: progress
                            )

                            Text(
                                formatTime(duration)
                            )
                            .font(.caption2)
                        }
                    }
                    .frame(maxWidth: .infinity)

                    Spacer()

                    HStack(spacing: 18) {

                        Button {

                            playerManager.prevSong()

                        } label: {

                            Image(systemName: "backward.fill")
                                .font(.body)
                                .scaleEffect(
                                    hoveringPrev ? 1.2 : 1.0
                                )
                                .opacity(
                                    hoveringPrev ? 1 : 0.8
                                )
                                .animation(
                                    .easeOut(duration: 0.15),
                                    value: hoveringPrev
                                )
                                .onHover { hovering in
                                    hoveringPrev = hovering
                                }
                        }
                        

                        Button {

                            playerManager.playPause()

                        } label: {

                            Image(
                                systemName:
                                    isPlaying
                                    ? "pause.fill"
                                    : "play.fill"
                            )
                            .font(.headline)
                            .scaleEffect(
                                hoveringPlay ? 1.25 : 1.0
                            )
                            .opacity(
                                hoveringPlay ? 1 : 0.9
                            )
                            .animation(
                                .spring(
                                    response: 0.25,
                                    dampingFraction: 0.7
                                ),
                                value: hoveringPlay
                            )
                            .onHover { hovering in
                                hoveringPlay = hovering
                            }
                        }

                        Button {

                            playerManager.nextSong()

                        } label: {

                            Image(systemName: "forward.fill")
                                .font(.body)
                                .scaleEffect(
                                    hoveringNext ? 1.2 : 1.0
                                )
                                .opacity(
                                    hoveringNext ? 1 : 0.8
                                )
                                .animation(
                                    .easeOut(duration: 0.15),
                                    value: hoveringNext
                                )
                                .onHover { hovering in
                                    hoveringNext = hovering
                                }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(30)
            .frame(
                minWidth: 260,
                idealWidth: 320,
                maxWidth: 420,
                minHeight: 90,
                idealHeight: 110
            )
            .onReceive(timer) { _ in
                if let song = playerManager.currentSong() {
                    songTitle = song.title
                    artist = song.artist
                    isPlaying = song.isPlaying
                    let newArtwork = song.artworkURL ?? ""

                    if newArtwork != displayedArtworkURL {
                        withAnimation(.easeInOut(duration: 0.4)) {
                            displayedArtworkURL = newArtwork
                            updateDominantColor(
                                from: newArtwork
                            )
                        }
                    }
                    source = song.source
                    position = song.position
                    duration = song.duration
                } else {
                    songTitle = "Nothing Playing"
                    artist = "None"
                    source = ""
                    artworkURL = ""
                    position = 0
                    duration = 1
                }
            }
            .padding(16)
        }
    }
    
    private func formatTime(
        _ seconds: Double
    ) -> String {

        let mins = Int(seconds) / 60
        let secs = Int(seconds) % 60

        return String(
            format: "%d:%02d",
            mins,
            secs
        )
    }
    
    private func updateDominantColor(
        from urlString: String
    ) {

        guard
            let url = URL(string: urlString)
        else {
            return
        }

        Task {

            do {

                let (data, _) =
                    try await URLSession.shared.data(from: url)

                guard
                    let image = NSImage(data: data)
                else {
                    return
                }

                let color =
                    ColorExtractor.dominantColor(
                        from: image
                    )

                await MainActor.run {

                    withAnimation(
                        .easeInOut(duration: 0.6)
                    ) {
                        dominantColor = color
                    }
                }

            } catch {

                print(error)
            }
        }
    }
}

#Preview {
    ContentView()
}
