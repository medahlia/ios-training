import SwiftUI

struct AddView: View {
    @State var nameText: String = ""
    @State var isNotificationSelected = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 25) {
            VStack(alignment: .leading, spacing: 25) {
                VStack(spacing: 25) {
                    Text("Add payment")
                        .openSans(.bold, 18)
                        .foregroundStyle(.appYellow)
                    
                    HStack(spacing: 23) {
                        SolidButton(text: "Every month", solidColor: .appYellow, textColor: .appBlack, isFull: true)
                        
                        SolidButton(text: "Разово", solidColor: .appBlack, textColor: .appYellow, isFull: false)
                    }
                }
                
                HStack {
                    Button {
                        //
                    } label: {
                        Text("20")
                            .underline()
                            .openSans(.bold, 16)
                            .foregroundStyle(.appLightGreen)
                    }
                    
                    Text("числа")
                        .openSans(.light, 14)
                        .foregroundStyle(.appLightGreen)
                }
            }
            
            VStack(alignment: .leading, spacing: 12) {
                FieldView(placeholder: "Назва платежу", text: $nameText)
                
                HStack(spacing: 10) {
                    FieldView(placeholder: "Загальна сума", text: $nameText)
                    FieldView(placeholder: "Місячний платіж", text: $nameText)
                }
                
                FieldView(placeholder: "Опис", text: $nameText, isTextField: false)
            }
            
            HStack {
                Text("Сповіщення про платіж")
                    .openSans(.regular, 14)
                    .foregroundStyle(.appYellow)
                
                Spacer()
                
                RadioButtonView(isSelected: $isNotificationSelected)
            }
            .padding(.horizontal, 10)
            
            Spacer()
            
            FullButton(text: "Add", fillColor: .appYellow, textColor: .appBlack)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 20)
        .background(.appBlack)
    }
}

#Preview {
    AddView()
}
