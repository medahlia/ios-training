import SwiftUI

extension View {
    func openSans(_ font: OpenSans = .regular, _ size: CGFloat = 14) -> some View {
        self
            .font(.custom(font.rawValue, size: size))
    }
}
