//
//  MarqueeText.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 14/06/26.
//
import SwiftUI
import AppKit

struct MarqueeText: View {

    let text: String

    @State private var offset: CGFloat = 0
    private let minimumLengthForScrolling = 20

    var body: some View {
        
        if text.count < minimumLengthForScrolling {

            Text(text)
                .frame(maxWidth: .infinity, alignment: .leading)

        } else {
            GeometryReader { geo in

                HStack(spacing: 40) {

                    Text(text)

                    Text(text)
                }
                .fixedSize()
                .offset(x: offset)
                .onAppear {

                    let textWidth =
                        text.size(withAttributes: [
                            .font: NSFont.systemFont(ofSize: 17)
                        ]).width

                    offset = geo.size.width

                    withAnimation(
                        .linear(duration: textWidth / 12.5)
                        .repeatForever(autoreverses: false)
                    ) {

                        offset = -textWidth - 40
                    }
                }
            }
            .clipped()
            .frame(height: 24)
        }
        }
}
