import Foundation

struct Payment: Identifiable {
    var id: String
    var type: PayType
    var title: String
    var description: String
    var paymentAmount: Double
    var totalAmount: Double
    var dueDay: Int?
    var dueDate: Date?
    var isNotificationEnable: Bool
    var createdAt: Date
    var lastPay: Date?
}
