import SwiftUI

struct FullButton: View {
    var text: String
    var fillColor: Color
    var textColor: Color
    
    var body: some View {
        Button {
            //
        } label: {
            Text(text)
                .openSans(.regular, 12)
                .foregroundStyle(textColor)
                .padding(16)
                .frame(maxWidth: .infinity)
                .background(fillColor)
                .clipShape(.capsule)
        }
    }
}

#Preview {
    FullButton(text: "Pay", fillColor: .appBlack, textColor: .appYellow)
}
