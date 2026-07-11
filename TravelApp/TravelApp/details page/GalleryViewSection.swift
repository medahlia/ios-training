import SwiftUI

struct GalleryViewSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Gallery")
                .font(.system(size: 20, weight: .bold))
            
            HStack(spacing: 15) {
                Image(.img1)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                
                Image(.img2)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .onTapGesture {
                        //
                    }
                
                Image(.img3)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                
                Image(.img4)
                    .resizable()
                    .scaledToFit()
                    .overlay {
                        ZStack {
                            Rectangle()
                                .fill(.black.opacity(0.4))
                            Text("12+")
                                .font(.system(size: 18, weight: .black))
                                .foregroundStyle(.white)
                        }
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 15))
            }
        }
    }
}

#Preview {
    GalleryViewSection()
}
