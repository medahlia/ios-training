import SwiftUI

struct MainViewContentHeader: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack {
                Text("Борги")
                    .openSans(.bold, 16)
                    .foregroundStyle(.appYellow)
                
                Spacer()
                
                HStack(spacing: 16) {
                    Button {
                        //
                    } label: {
                        Text("щомісячно")
                            .openSans(.bold, 12)
                            .foregroundStyle(.white)
                    }
                    
                    Button {
                        //
                    } label: {
                        Text("разово")
                            .openSans(.light, 12)
                            .foregroundStyle(.white)
                    }
                }
            }
            
            HStack(spacing: 4 ) {
                Text("$ 1000 /")
                    .openSans(.bold, 14)
                Text("every month")
                    .openSans(.regular, 14)
            }
            .foregroundStyle(.white)
        }
    }
}

#Preview {
    MainViewContentHeader()
}
