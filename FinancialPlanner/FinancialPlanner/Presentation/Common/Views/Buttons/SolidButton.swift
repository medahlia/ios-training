import SwiftUI

struct SolidButton: View {
    var body: some View {
        Button {
            //
        } label: {
            Text("Докладніше")
                .openSans(.light, 12)
                .foregroundStyle(.appBlack)
                .padding(16)
                .frame(maxWidth: .infinity)
                .overlay {
                    Capsule()
                        .stroke(.appBlack, lineWidth: 1)
                }
        }
    }
}

#Preview {
    SolidButton()
}
