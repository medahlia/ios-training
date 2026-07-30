import SwiftUI

struct PaymentsView: View {
    var body: some View {
        ZStack(alignment: .top) {
            HeaderView(page: HeaderViewContent(totalPrice: "25 000", title: "Платежів", date: "на серпень 2026", pageType: .paymentList))
                .zIndex(1)
            
            ScrollView {
                
            }
        }
        .padding(.horizontal, 20)
        .background(.appBlack)
    }
}

#Preview {
    PaymentsView()
}
