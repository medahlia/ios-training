import SwiftUI

struct HeaderView: View {
    var page: HeaderViewContent
    var action: (() -> Void)?
    @Binding var date: Date
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("\(page.totalPrice) $")
                    .openSans(.bold, 27)
                    .foregroundStyle(.white)
                
                Spacer()
                
                if page.pageType == .main {
                    Button {
                        action?()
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
                        DatePicker("", selection: $date, displayedComponents: [.date])
                            .frame(width: 22)
                            .clipped()
                            .overlay {
                                Image(systemName: "calendar")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 25, height: 25)
                                    //.padding()
                                    .background(.appBlack)
                                    .allowsHitTesting(false)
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
    HeaderView(page: HeaderViewContent(totalPrice: "25 000", title: "Платежів", date: "на серпень 2026", pageType: .paymentList), date: .constant(.now))
}
