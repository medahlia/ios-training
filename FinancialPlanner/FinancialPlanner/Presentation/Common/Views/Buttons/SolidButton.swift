import SwiftUI

struct SolidButton: View {
    var text: String
    var solidColor: Color
    var textColor: Color
    
    var body: some View {
        Button {
            //
        } label: {
            Text("Докладніше")
                .openSans(.light, 12)
                .foregroundStyle(textColor)
                .padding(16)
                .frame(maxWidth: .infinity)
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
