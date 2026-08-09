import Foundation

protocol FetchPaymentRepository: AnyObject {
    func fetchPayments(from date: Date?, completion: (Result<[Payment], Error>) -> Void) throws
}
