import SwiftUI

// The few places where the iPhone and Mac versions differ, kept together so the views stay shared.

#if os(macOS)
typealias PlatformImage = NSImage
#else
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
    /// The bar above a screen, coloured like the gallery wall. The Mac also names the screen in the title bar.
    func galleryBar(_ title: String) -> some View {
        #if os(macOS)
        self.navigationTitle(title)
            .toolbarBackground(Theme.wall, for: .windowToolbar)
        #else
        self.navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Theme.wall, for: .navigationBar)
        #endif
    }

    /// Keeps a screen's content to a comfortable width in the middle of a wide Mac window.
    @ViewBuilder
    func centredOnMac(maxWidth: CGFloat) -> some View {
        #if os(macOS)
        self.frame(maxWidth: maxWidth).frame(maxWidth: .infinity)
        #else
        self
        #endif
    }

    /// A key that presses this button on the Mac, with no modifier needed.
    @ViewBuilder
    func macShortcut(_ key: KeyEquivalent) -> some View {
        #if os(macOS)
        self.keyboardShortcut(key, modifiers: [])
        #else
        self
        #endif
    }
}
