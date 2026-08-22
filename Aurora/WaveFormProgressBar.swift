//
//  WaveFormProgressBar.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 14/06/26.
//

import SwiftUI

struct WaveformProgressBar: View {

    let progress: Double

    private let bars: [CGFloat] = [
        4, 7, 11, 15, 12, 9,
        6, 13, 16, 10, 7, 5,
        9, 14, 11, 6
    ]
    
    @State private var animatedBars: [CGFloat] = []

    var body: some View {

        HStack(alignment: .center, spacing: 3) {

            ForEach(0..<bars.count, id: \.self) { index in

                let threshold =
                    Double(index + 1) / Double(bars.count)

                RoundedRectangle(cornerRadius: 2)
                    .fill(
                        progress >= threshold
                        ? Color.primary
                        : Color.secondary.opacity(0.25)
                    )
                    .frame(
                        width: 4,
                        height: animatedBars.indices.contains(index)
                            ? animatedBars[index]
                            : bars[index]
                    ).onAppear {
                        
                        animatedBars = bars

                        Timer.scheduledTimer(withTimeInterval: 0.15, repeats: true) { _ in

                            withAnimation(
                                .easeInOut(duration: 0.15)
                            ) {

                                animatedBars = bars.map {

                                    $0 + CGFloat.random(in: -4...4)
                                }
                            }
                        }
                    }
            }
        }
        .frame(height: 15)
    }
}
