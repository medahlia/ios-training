import SwiftUI

struct MainTabView: View {
    // for custom TabView
    init() {
        UITabBar.appearance().isHidden = true
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView {
                ContentView()
            }
            
            HStack {
                //
            }
        }
    }
}

#Preview {
    MainTabView()
}
