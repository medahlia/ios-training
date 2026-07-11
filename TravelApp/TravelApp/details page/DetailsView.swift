import SwiftUI

struct DetailsView: View {
    var image: String
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack(alignment: .leading, spacing: 30) {
            VStack(alignment: .leading, spacing: 20) {
                DetailsPageHeader(image: image) {
                    path.removeLast()
                }
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Overview")
                        .font(.system(size: 20, weight: .bold))
                    
                    Text("For example, you can create an array of colors to store the stack state from the previous example, and initialize it as an empty array to start with an empty stack.")
                        .font(.system(size: 14))
                        .lineHeight(.exact(points: 23))
                        .foregroundStyle(.secondary)
                }
            }
            
            VStack(alignment: .leading, spacing: 20) {
                GalleryViewSection()
            }
            
            Spacer()
            
            Button {
                //
            } label: {
                HStack {
                    Rectangle()
                        .fill(.clear)
                        .frame(width: 12, height: 0)
                    
                    Spacer()
                    
                    Text("Book Now")
                        .font(.system(size: 20, weight: .medium))
                    
                    Spacer()
                    
                    Image(systemName: "arrow.right")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 12)
                }
                .foregroundStyle(.white)
                .frame(height: 58)
                .padding(.horizontal, 25)
                .background(Color(hex: "222222"))
                .clipShape(RoundedRectangle(cornerRadius: 20))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .padding(.horizontal, 30)
    }
}
//
//#Preview {
//    DetailsView()
//}
