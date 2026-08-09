import SwiftUI

struct ContentView: View {
    @State var isShowAddView: Bool = false
    @State var payType: PayType = .monthly
    
    @StateObject var viewModel = Assembly.createMainViewModel()
    
    @Binding var path: NavigationPath
    
    var body: some View {
        ZStack(alignment: .top) {
            HeaderView(page: HeaderViewContent(totalPrice: "500 000", title: "Сума боргу", date: "28 липня", pageType: .main), action: {
                isShowAddView.toggle()
            }, date: .constant(.now))
                .zIndex(1)
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 19) {
                    MainViewContentHeader(payType: $payType)
                    
                    VStack(alignment: .leading, spacing: 19) {
                        switch payType {
                        case .monthly:
                            ForEach(viewModel.payments.filter { $0.type == .monthly }) { item in
                                PaymentCard(path: $path, payment: item)
                            }
                        case .oneTime:
                            ForEach(viewModel.payments.filter { $0.type == .oneTime }) { item in
                                PaymentCard(path: $path, payment: item)
                            }
                        }
                    }
                }
                .padding(.top, 135)
                .padding(.bottom, 70)
            }
        }
        .padding(.horizontal, 20)
        .background(.appBlack)
        .sheet(isPresented: $isShowAddView) {
            AddView()
        }
        .onAppear {
            viewModel.fetchPayments()
        }
    }
}

//#Preview {
//    ContentView()
//}
