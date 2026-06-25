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
                        .fill(Color(hex: "CBCBDB"))
                        .frame(width: 50, height: 50)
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
