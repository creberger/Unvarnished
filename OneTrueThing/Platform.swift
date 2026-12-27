import SwiftUI

// The few places where iPhone and Mac need different code, kept together so the views stay shared.

#if os(macOS)
import AppKit
typealias PlatformImage = NSImage
#else
import UIKit
typealias PlatformImage = UIImage
#endif

extension Image {
    init(platformImage: PlatformImage) {
        #if os(macOS)
        self.init(nsImage: platformImage)
        #else
        self.init(uiImage: platformImage)
        #endif
    }
}

extension View {
    /// The first screen's bar: hidden on iPhone, the window's title on Mac.
    func homeChrome() -> some View {
        #if os(macOS)
        navigationTitle("Unvarnished")
            .toolbarBackground(Theme.wall, for: .windowToolbar)
        #else
        toolbar(.hidden, for: .navigationBar)
        #endif
    }

    /// Every other screen's bar. iPhone shows only the back button; Mac also titles the window.
    func screenChrome(title: String) -> some View {
        #if os(macOS)
        navigationTitle(title)
            .toolbarBackground(Theme.wall, for: .windowToolbar)
        #else
        navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Theme.wall, for: .navigationBar)
        #endif
    }

    /// Keeps a column readable in a wide Mac window. Does nothing on iPhone.
    func readableColumn(_ width: CGFloat) -> some View {
        #if os(macOS)
        frame(maxWidth: width, alignment: .leading)
            .frame(maxWidth: .infinity)
        #else
        self
        #endif
    }

    /// Outlines a clickable row while the pointer is over it. Does nothing on iPhone.
    func hoverOutline(enabled: Bool = true) -> some View {
        #if os(macOS)
        modifier(HoverOutline(enabled: enabled))
        #else
        self
        #endif
    }
}

#if os(macOS)
private struct HoverOutline: ViewModifier {
    let enabled: Bool
    @State private var hovering = false

    func body(content: Content) -> some View {
        content
            .overlay(Rectangle().stroke(Theme.ultramarine, lineWidth: 1.5).opacity(hovering && enabled ? 1 : 0))
            .onHover { hovering = $0 }
    }
}
#endif
