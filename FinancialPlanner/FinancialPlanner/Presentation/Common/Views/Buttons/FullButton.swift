import SwiftUI

struct FullButton: View {
    var body: some View {
        Button {
            //
        } label: {
            Text("Сплатити")
                .openSans(.light, 12)
                .foregroundStyle(.white)
                .padding(16)
                .frame(maxWidth: .infinity)
                .background(.appBlack)
                .clipShape(.capsule)
        }
    }
}

#Preview {
    FullButton()
}
