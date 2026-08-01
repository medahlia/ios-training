import SwiftUI

struct DetailsView: View {
    @State var isNotificationSelected: Bool = false
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack(alignment: .leading) {
            header
            
            VStack(alignment: .leading) {
                VStack(alignment: .leading) {
                    Text("1 000 $")
                        .openSans(.bold, 27)
                        .foregroundStyle(.white)
                    
                    Text("Кредит на айфон")
                        .openSans(.bold, 16)
                        .foregroundStyle(.appYellow)
                }
                .padding(.vertical, 20)
                
                VStack(alignment: .leading, spacing: 26) {
                    
                    VStack(alignment: .leading, spacing: 17) {
                        HStack(spacing: 16) {
                            InfoTagView(text: "436 $")
                            InfoTagView(text: "890 $")
                        }
                        
                        Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Cras mattis mi nec sapien ornare sagittis. Maecenas mollis dapibus libero sed tempus. Suspendisse sit amet sapien augue. In hac habitasse platea dictumst.")
                            .openSans(.regular, 14)
                            .foregroundStyle(.appLightGreen)
                    }
                    
                    VStack(alignment: .leading, spacing: 20) {
                        Divider()
                            .background(.appLightGreen)
                        
                        HStack {
                            Text("Найближчий платіж")
                                .openSans(.regular, 14)
                                .foregroundStyle(.appYellow)
                            
                            Spacer()
                            
                            HStack(spacing: 4) {
                                Text("сплачено")
                                    .openSans(.regular, 12)
                                
                                Text("13.07")
                                    .openSans(.bold, 12)
                            }
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(.appYellow)
                            .clipShape(Capsule())
                        }
                        .padding(.horizontal, 10)
                        
                        Divider()
                            .background(.appLightGreen)
                        
                        HStack {
                            Text("Сповіщення про платіж")
                                .openSans(.regular, 14)
                                .foregroundStyle(.appYellow)
                            
                            Spacer()
                            
                            RadioButtonView(isSelected: $isNotificationSelected)
                        }
                        .padding(.horizontal, 10)
                    }
                }
            }
            
            Spacer()
            
            VStack(alignment: .leading, spacing: 18) {
                SolidButton(text: "Закрити достроково", solidColor: .appYellow, textColor: .appBlack, isFull: true)
                
                SolidButton(text: "Видалити останній платіж", solidColor: .appYellow, textColor: .appYellow)
            }
            
        }
        .padding(.horizontal, 20)
        .background(.appBlack)
        .navigationBarHidden(true)
    }
}

//#Preview {
//    DetailsView()
//}


extension DetailsView {
    var header: some View {
        HStack {
            Button {
                path.removeLast()
            } label: {
                Image(systemName: "chevron.left")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                    .foregroundStyle(.appYellow)
            }
            
            Spacer()
            
            Text("Деталі платежу")
                .openSans(.bold, 18)
                .foregroundStyle(.appYellow)
            
            Spacer()
            
            Button {
                //
            } label: {
                Image(systemName: "trash")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                    .foregroundStyle(.appYellow)
            }
        }
    }
}
