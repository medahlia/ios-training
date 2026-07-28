import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack(alignment: .top) {
            HeaderView()
                .zIndex(1)
            
            ScrollView {
                VStack(alignment: .leading, spacing: 19) {
                    MainViewContentHeader()
                    
                    
                }
                .padding(.top, 135)
            }
        }
        .padding(.horizontal, 20)
        .background(.appBlack)
    }
}

#Preview {
    ContentView()
}
