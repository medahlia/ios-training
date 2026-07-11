import SwiftUI

struct PageHeader: View {
    var body: some View {
        HStack {
            HStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(lineWidth: 1)
                        .fill(Color(hex: "CBCBDB"))
                        .frame(width: 50, height: 50)
                    Image(.user)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 45)
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                }
                
                VStack(alignment: .leading, spacing: 7) {
                    Text("Welcome")
                        .font(.system(size: 12))
                    Text("Salung")
                        .font(.system(size: 17, weight: .bold))
                }
            }
            
            Spacer()
            
            Button {
                //
            } label: {
                ZStack {
                    Circle()
                        .stroke(lineWidth: 1)
                        .fill(Color(hex: "CBCBDB"))
                        .frame(width: 50)
                    
                    Image(systemName: "bell.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 15)
                        .foregroundStyle(Color(hex: "CBCBDB"))
                        .overlay(alignment: Alignment(horizontal: .trailing, vertical: .top),) {
                            Circle()
                                .fill(.red)
                                .frame(width: 7)
                                .offset(y: -2)
                        }
                }
            }
        }
    }
}


#Preview {
    PageHeader()
}
