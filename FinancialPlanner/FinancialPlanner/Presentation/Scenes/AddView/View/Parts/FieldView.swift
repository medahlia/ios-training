import SwiftUI

struct FieldView: View {
    var placeholder: String
    @Binding var text: String
    var isTextField: Bool = true
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(placeholder)
                .openSans(.light, 14)
                .foregroundStyle(.appYellow)
            
            if isTextField {
                TextField("", text: $text)
                    .frame(height: 48)
                    .padding(.horizontal, 10)
                    .background(.white)
                    .clipShape(Capsule())
                    .overlay {
                        Capsule()
                            .stroke(.white, lineWidth: 1)
                    }
            } else {
                TextEditor(text: $text)
                    .frame(height: 154)
                    .padding(.horizontal, 10)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .overlay {
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(.white, lineWidth: 1)
                    }
            }
        }
    }
}
