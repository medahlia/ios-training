import SwiftUI

struct SolidButton: View {
    var text: String
    var solidColor: Color
    var backgroundColor: Color = .appBlack
    var textColor: Color
    var isFull: Bool = false
    var action: (() -> Void)?
    
    var body: some View {
        Button {
            action?()
        } label: {
            Text(text)
                .openSans(.regular, 12)
                .padding(16)
                .frame(maxWidth: .infinity)
                .foregroundStyle(isFull ? .appBlack : textColor)
                .background(isFull ? solidColor : backgroundColor)
                .clipShape(Capsule())
                .overlay {
                    Capsule()
                        .stroke(textColor, lineWidth: 1)
                }
        }
    }
}

#Preview {
    SolidButton(text: "Details", solidColor: .appYellow, textColor: .appYellow)
}
