import SwiftUI

struct PaymentCard: View {
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 10) {
                VStack(alignment: .leading, spacing: 10) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Борг по кредиту")
                            .openSans(.bold, 24)
                        
                        HStack(spacing: 5) {
                            Text("$ 300")
                                .openSans(.bold, 12)
                            Text("/ Залишок")
                                .openSans(.regular, 12)
                        }
                    }
                    
                    Text("This course will be your personal guide to be an UI")
                        .openSans(.regular, 14)
                }
                
                HStack {
                    HStack(spacing: 5) {
                        Text("$ 50")
                            .openSans(.bold, 18)
                        Text("/ month")
                            .openSans(.regular, 18)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 5) {
                        Text("сплатити до")
                            .openSans(.light, 12)
                        Text("01.09")
                            .openSans(.bold, 12)
                    }
                    .padding(.horizontal, 11)
                    .padding(.vertical, 4)
                    .background(.appBlack)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
                }
            }
            
            HStack(spacing: 4) {
                FullButton(text: "Сплатити", fillColor: .appBlack, textColor: .white)
                SolidButton(text: "Докладніше", solidColor: .appBlack, backgroundColor: .clear, textColor: .appBlack) {
                    path.append(NavigationPage.details)
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 20)
        .background(.appLightPurple)
        .clipShape(RoundedRectangle(cornerRadius: 25))
    }
}
