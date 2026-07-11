import SwiftUI

struct DetailsPageHeader: View {
    var image: String
    
    var onBack: () -> Void
    
    var body: some View {
        Image(image)
            .resizable()
            .scaledToFit()
            .overlay {
                ZStack(alignment: .bottom) {
                    Rectangle()
                        .fill(.clear)
                        .frame(height: 120)
                        .background(
                            Gradient(colors: [.clear, .black.opacity(0.5)])
                        )
                    
                    VStack(alignment: .leading) {
                        Button {
                            onBack()
                        } label: {
                            Circle()
                                .fill(.white)
                                .frame(width: 50)
                                .overlay {
                                    Image(systemName: "arrow.left")
                                        .foregroundStyle(.black)
                                }
                        }
                        
                        Spacer()
                        
                        HStack {
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Greenland")
                                    .font(.system(size: 19, weight: .bold))
                                Text("Greenland, north")
                            }
                            .foregroundStyle(.white)
                            
                            Spacer()
                            
                            Button {
                                //
                            } label: {
                                Circle()
                                    .fill(.white)
                                    .frame(width: 50)
                                    .overlay {
                                        Image(systemName: "heart.fill")
                                            .foregroundStyle(.red)
                                    }
                            }
                        }
                        .padding(20)
                    }
                    .padding(10)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 30))
    }
}

//#Preview {
//    DetailsPageHeader(image: "img1")
//}
