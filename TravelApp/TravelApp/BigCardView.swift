import SwiftUI

struct BigCardView: View {
    var image: String
    var title: String
    var description: String
    var likeAction: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            ZStack(alignment: Alignment(horizontal: .trailing, vertical: .top)) {
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                
                Button {
                    //
                } label: {
                    ZStack {
                        Circle()
                            .fill(Color(hex: "CBCBDB"))
                            .frame(width: 25, height: 25)
                        
                        Image(systemName: "heart.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 15)
                            .foregroundStyle(.red)
                    }
                }
                .offset(x: -4, y: 4)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .bold))
                Text(description)
                    .font(.system(size: 12))
                    .foregroundStyle(Color(hex: "CBCBDB"))
            }
        }
        .frame(width: 180)
        .padding(9)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .shadow(color: .black.opacity(0.2), radius: 20, x: 0, y: 5)
    }
}

#Preview {
    BigCardView(image: "img1", title: "Greenland", description: "Creenland, Notrh") {
        //
    }
}
