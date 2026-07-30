import SwiftUI

struct InfoTagView: View {
    var text: String
    
    var body: some View {
        Text(text)
            .openSans(.bold, 16)
            .foregroundStyle(.appYellow)
            .padding(.horizontal, 17)
            .padding(.vertical, 9)
            .overlay {
                Capsule()
                    .stroke(.appYellow, lineWidth: 1)
            }
    }
}

#Preview {
    InfoTagView(text: "899 $")
}
