import SwiftUI

struct PaymentsView: View {
    var body: some View {
        ZStack(alignment: .top) {
            HeaderView(page: <#T##HeaderViewContent#>)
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
