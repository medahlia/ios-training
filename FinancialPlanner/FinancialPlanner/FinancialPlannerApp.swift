import SwiftUI

@main
struct FinancialPlannerApp: App {
    @State var path: NavigationPath = .init()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $path) {
                MainTabView(path: $path)
                    .navigationDestination(for: NavigationPage.self) { page in
                        switch page {
                        case .details:
                            DetailsView(path: $path)
                        }
                    }
            }
            .onAppear {
                print(FileManager.default.urls(for: .documentDirectory, in: .allDomainsMask).first)
            }
        }
    }
}
