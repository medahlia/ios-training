import Foundation

protocol FetchPaymentDataSource {
    func fetchPayment(from date: Date, completion: (Result<[Payment], Error>) -> Void) throws
}
