import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

struct PageHeader: View {
    var body: some View {
        HStack {
            HStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(lineWidth: 1)
                        .fill(<#T##content: ShapeStyle##ShapeStyle#>)
                }
            }
            
            Spacer()
            
            Button {
                //
            } label: {
                //
            }
        }
    }
}

#Preview {
    ContentView()
}
