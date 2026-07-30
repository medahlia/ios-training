import SwiftUI

struct HeaderView: View {
    var page: HeaderViewContent
    var action: () -> Void
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("\(page.totalPrice) $")
                    .openSans(.bold, 27)
                    .foregroundStyle(.white)
                
                Spacer()
                
                if page.pageType == .main {
                    Button {
                        action()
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
            }
            
            //?
            VStack(alignment: .leading) {
                HStack {
                    Text(page.title)
                        .openSans(.bold, 32)
                    
                    Spacer()
                    
                    if page.pageType == .paymentList {
                        Button {
                            action()
                        } label: {
                            Image(systemName: "calendar")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 23, height: 23)
                                .padding(.top, 4)
                        }
                    }
                }
                
                
                
                Text(page.date)
                    .openSans(.light, 16)
            }
            .foregroundStyle(.appYellow)
        }
        .padding(.bottom, 20)
        .background(.appBlack)
    }
}

#Preview {
    HeaderView(page: HeaderViewContent(totalPrice: "25 000", title: "Платежів", date: "на серпень 2026", pageType: .paymentList)) {
        //
    }
}
