import SwiftUI

struct CategoryCardView: View {
    var image: String
    var title: String
    var subtitle: String
    
    var body: some View {
        HStack {
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(width: 60)
                .clipShape(RoundedRectangle(cornerRadius: 15))
            
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 16, weight: .bold))
                Text(subtitle)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(Color(hex: "CBCBDB"))
            }
        }
        .padding(10)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .shadow(color: .black.opacity(0.2), radius: 20, x: 0, y: 5)
    }
}

#Preview {
    CategoryCardView(image: "img1", title: "Pasir", subtitle: "Mesir")
}
