import SwiftUI

extension View {
    func openSans(font: OpenSans = .regular, size: CGFloat = 14) -> some View {
        self
            .font(.custom(font.rawValue, size: size))
    }
}
