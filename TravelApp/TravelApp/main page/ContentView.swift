import SwiftUI

enum Page: Hashable {
    case details(String)
}

struct ContentView: View {
    @State var text: String = ""
    @State var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            VStack(alignment: .leading, spacing: 17) {
                PageHeader()
                    .padding(.horizontal, 30)
                
                VStack(alignment: .leading, spacing: 30) {
                    SearchView(text: $text)
                        .padding(.horizontal, 30)
                    
                    VStack(alignment: .leading, spacing: 0) {
                        // popular trips
                        VStack(alignment: .leading) {
                            SectionHeader(text: "Popular Trips") {
                                //
                            }
                            .padding(.horizontal, 30)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    BigCardView(image: "img1", title: "Greenland", description: "Creenland, Notrh") {
                                        //
                                    }
                                    .onTapGesture {
                                        path.append(Page.details("img1"))
                                    }
                                    
                                    BigCardView(image: "img2", title: "Greenland", description: "Creenland, Notrh") {
                                        //
                                    }
                                    .onTapGesture {
                                        path.append(Page.details("img2"))
                                    }
                                    
                                    BigCardView(image: "img3", title: "Greenland", description: "Creenland, Notrh") {
                                        //
                                    }
                                    .onTapGesture {
                                        path.append(Page.details("img3"))
                                    }
                                    
                                    BigCardView(image: "img4", title: "Greenland", description: "Creenland, Notrh") {
                                        //
                                    }
                                    .onTapGesture {
                                        path.append(Page.details("img4"))
                                    }
                                }
                                .padding(.top, 15)
                                .padding(.bottom, 35)
                                .padding(.horizontal, 30)
                            }
                        }
                        
                        // popular categories
                        VStack(alignment: .leading, spacing: 0) {
                            SectionHeader(text: "Popular Categories") {
                                //
                            }
                            .padding(.horizontal, 30)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    CategoryCardView(image: "img4", title: "Pasir", subtitle: "Mesir")
                                    
                                    CategoryCardView(image: "img3", title: "Pasir", subtitle: "Mesir")
                                    
                                    CategoryCardView(image: "img2", title: "Pasir", subtitle: "Mesir")
                                    
                                    CategoryCardView(image: "img1", title: "Pasir", subtitle: "Mesir")
                                }
                                .padding(.horizontal, 30)
                                .padding(.vertical, 30)
                            }
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .navigationDestination(for: Page.self) { page in
                switch page {
                case .details(let img):
                    DetailsView(image: img, path: $path)
                        .navigationBarBackButtonHidden()
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
