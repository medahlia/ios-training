import SwiftUI

struct MainTabView: View {
    @State var selectionPage: TabPage = .paymentList // 
    
    // for custom TabView
    init() {
        UITabBar.appearance().isHidden = true
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectionPage) {
                ContentView()
                    .tag(TabPage.main)
                
                PaymentsView()
                    .tag(TabPage.paymentList)
            }
            
            HStack(spacing: 62) {
                TabItem(image: "house", text: "Головна", pageType: .main, selected: $selectionPage)
                
                TabItem(image: "list.bullet.rectangle.portrait", text: "Платежі", pageType: .paymentList, selected: $selectionPage)
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 20)
            .padding(.bottom, 1)
        }
    }
}

#Preview {
    MainTabView()
}


struct TabItem: View {
    var image: String
    var text: String
    var pageType: TabPage
    @Binding var selected: TabPage
    
    var body: some View {
        Button {
            selected = pageType
        } label: {
            VStack {
                Image(systemName: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                
                Text(text)
                    .openSans(.light, 10)
            }
            .foregroundStyle(pageType == selected ? .appBlack : .appYellow)
            .padding(.vertical, 4)
            .padding(.horizontal, 17)
            .background(pageType == selected ? .appYellow : .clear)
            .clipShape(RoundedRectangle(cornerRadius: 35))
        }
    }
}
