import SwiftUI

struct PaymentsView: View {
    var body: some View {
        ZStack(alignment: .top) {
            HeaderView(page: HeaderViewContent(totalPrice: "25 000", title: "Платежів", date: "на серпень 2026", pageType: .paymentList), action: {
                print("show calendar")
            })
            .zIndex(1)
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 19) {
                    PaymentCard()
                    PaymentCard()
                    
                }
                .padding(.top, 155)
                .padding(.bottom, 70)
            }
        }
        .padding(.horizontal, 20)
        .background(.appBlack)
    }
}

#Preview {
    PaymentsView()
}
