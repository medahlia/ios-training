import Foundation

protocol FetchPaymentDataSource {
    func fetchPayments(from date: Date?, completion: (Result<[Payment], Error>) -> Void) throws
}
