import SwiftUI

struct AddView: View {
    @State var nameText: String = ""
    @State var isNotificationSelected = false
    @State var payType: PayType = .monthly
    @State var date: Date = .now
    @State var isShowCalendar = false
    @State var isAdded: Bool = false
    
    @State var viewModel: AddViewModel = Assembly.createAddViewModel()
    
    var body: some View {
        VStack(alignment: .center, spacing: 25) {
            Text("Add payment")
                .openSans(.bold, 18)
                .foregroundStyle(.appYellow)
            
            if !isAdded {
                addViewContent
            } else {
                Spacer()
                addSuccess
                Spacer()
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 20)
        .frame(maxWidth: .infinity)
        .background(.appBlack)
    }
}

//#Preview {
//    AddView()
//}

extension AddView {
    var addViewContent: some View {
        VStack(alignment: .center, spacing: 25) {
            VStack(alignment: .leading, spacing: 25) {
                HStack(spacing: 23) {
                    SolidButton(text: "Every month", solidColor: .appYellow, textColor: .appYellow, isFull: payType == .monthly) {
                        payType = .monthly
                    }
                    
                    SolidButton(text: "Разово", solidColor: .appYellow, textColor: .appYellow, isFull: payType == .oneTime) {
                        payType = .oneTime
                    }
                }
                
                switch payType {
                case .monthly:
                    HStack(spacing: 4) {
                        DatePicker("", selection: $date, displayedComponents: [.date])
                            .frame(width: 25)
                            .clipped()
                            .overlay {
                                Text("\(date.day)")
                                    .underline()
                                    .openSans(.bold, 16)
                                    .foregroundStyle(.appLightGreen)
                                    .frame(width: 28)
                                    .padding(.vertical, 7)
                                    .background(.appBlack)
                                    .allowsHitTesting(false)
                            }
                        
                        Text("числа")
                            .openSans(.light, 14)
                            .foregroundStyle(.appLightGreen)
                    }
                case .oneTime:
                    HStack(spacing: 4) {
                        Text("До")
                            .openSans(.light, 14)
                            .foregroundStyle(.appLightGreen)
                        
                        DatePicker("", selection: $date, displayedComponents: [.date])
                            .frame(width: 150)
                            .clipped()
                            .overlay {
                                Text(date.dayMonthYear)
                                    .underline()
                                    .openSans(.bold, 16)
                                    .foregroundStyle(.appLightGreen)
                                    .frame(width: 152)
                                    .padding(.vertical, 7)
                                    .background(.appBlack)
                                    .allowsHitTesting(false)
                            }
                    }
                }
            }
            
            VStack(alignment: .leading, spacing: 12) {
                FieldView(placeholder: "Назва платежу", text: $nameText)
                
                switch payType {
                case .monthly:
                    HStack(spacing: 10) {
                        FieldView(placeholder: "Загальна сума", text: $nameText)
                        FieldView(placeholder: "Місячний платіж", text: $nameText)
                    }
                case .oneTime:
                    FieldView(placeholder: "Загальна сума", text: $nameText)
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
            
            FullButton(text: "Add", fillColor: .appYellow, textColor: .appBlack) {
                viewModel.createNewPayment()
            }
        }
    }
}

extension AddView {
    var addSuccess: some View {
        VStack(spacing: 55) {
            Image(systemName: "checkmark.circle")
                .resizable()
                .scaledToFit()
                .frame(width: 127, height: 127)
                .foregroundStyle(.appYellow)
            
            Text("Платіж додано")
                .openSans(.bold, 22)
                .foregroundStyle(.appYellow)
        }
    }
}
