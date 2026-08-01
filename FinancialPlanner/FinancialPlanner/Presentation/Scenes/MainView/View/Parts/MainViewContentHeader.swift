import SwiftUI

struct MainViewContentHeader: View {
    @Binding var payType: PayType
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack {
                Text("Борги")
                    .openSans(.bold, 16)
                    .foregroundStyle(.appYellow)
                
                Spacer()
                
                HStack(spacing: 16) {
                    Button {
                        payType = .monthly
                    } label: {
                        Text("щомісячно")
                            .openSans(payType == .monthly ? .bold : .light, 12)
                            .foregroundStyle(.white)
                    }
                    
                    Button {
                        payType = .oneTime
                    } label: {
                        Text("разово")
                            .openSans(payType == .oneTime ? .bold : .light, 12)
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
    MainViewContentHeader(payType: .constant(.monthly))
}
