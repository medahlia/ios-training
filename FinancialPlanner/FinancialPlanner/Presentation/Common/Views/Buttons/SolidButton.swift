import SwiftUI

struct SolidButton: View {
    var text: String
    var solidColor: Color
    var textColor: Color
    var isFull: Bool = false
    
    var body: some View {
        Button {
            //
        } label: {
            Text(text)
                .openSans(.regular, 12)
                .padding(16)
                .frame(maxWidth: .infinity)
                .foregroundStyle(isFull ? .appBlack : textColor)
                .background(isFull ? solidColor : .appBlack)
                .clipShape(Capsule())
                .overlay {
                    Capsule()
                        .stroke(solidColor, lineWidth: 1)
                }
        }
    }
}

#Preview {
    SolidButton(text: "Details", solidColor: .appYellow, textColor: .appYellow)
}
