//
//  AuroraWindow.swift
//  Aurora
//
//  Created by Sanchit Agarwal on 11/06/26.
//
import SwiftUI
import AppKit

final class AuroraWindow{
    static func configure(){
        guard let window  = NSApplication.shared.windows.first else {
            return
        }
        
        window.level = .floating
        window.titleVisibility = .hidden
        window.titlebarAppearsTransparent = true
        window.isMovableByWindowBackground = true
        window.minSize = NSSize(width: 260, height: 90)
        window.standardWindowButton(.closeButton)?.isHidden = true
        window.standardWindowButton(.miniaturizeButton)?.isHidden = true
        window.standardWindowButton(.zoomButton)?.isHidden = true
        
        
        window.styleMask.remove(.titled)
        window.isOpaque = false

        window.backgroundColor = .clear
        window.styleMask.insert(.fullSizeContentView)
    }
}
