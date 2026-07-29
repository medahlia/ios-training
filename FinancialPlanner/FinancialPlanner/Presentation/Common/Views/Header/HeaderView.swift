import SwiftUI

struct HeaderView: View {
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("500 000 $")
                    .openSans(.bold, 27)
                    .foregroundStyle(.white)
                
                Spacer()
                
                Button {
                    //
                } label: {
                    ZStack {
                        Circle()
                            .fill(.appYellow)
                            .frame(width: 25)
                        Image(systemName: "plus")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 11)
                            .foregroundStyle(.appBlack)
                    }
                }
            }
            
            //?
            VStack(alignment: .leading) {
                Text("Сума боргу")
                    .openSans(.bold, 32)
                
                Text("28 липня")
                    .openSans(.light, 16)
            }
            .foregroundStyle(.appYellow)
        }
        .padding(.bottom, 20)
        .background(.appBlack)
    }
}

#Preview {
    HeaderView()
}
