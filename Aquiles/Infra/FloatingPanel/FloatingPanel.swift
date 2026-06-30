//
//  FloatingPanel.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 22/06/26.
//

import SwiftUI

final class FloatingPanel: NSPanel {

    override var canBecomeKey: Bool { true }
    override var canBecomeMain: Bool { true }

    init() {
        super.init(
            contentRect: NSRect(x: 0, y: 0, width: 400, height: 500),
            styleMask: [.borderless, .nonactivatingPanel, .utilityWindow, .hudWindow],
            backing: .buffered,
            defer: false
        )

        isFloatingPanel = true
        level = .floating
        collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        isMovableByWindowBackground = true
        hasShadow = true
        backgroundColor = .clear

        center()
    }
    
    func positionTopRight(horizontalMargin: CGFloat = 100, verticalMargin: CGFloat = 10) {
        guard let screen = NSScreen.main else { return }

        let frame = screen.visibleFrame

        let x = frame.maxX - self.frame.width - horizontalMargin
        let y = frame.maxY - self.frame.height - verticalMargin

        setFrameOrigin(NSPoint(x: x, y: y))
    }
}
