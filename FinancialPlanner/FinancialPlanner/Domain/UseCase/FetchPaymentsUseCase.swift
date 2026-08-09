import Foundation

protocol FetchPaymentsUseCase: AnyObject {
    func execute(from date: Date?, completion: (Result<[Payment], Error>) -> Void) throws
}

class FetchPaymentsUseCaseImpl: FetchPaymentsUseCase {
    private let repository: FetchPaymentRepository
    init(repository: FetchPaymentRepository) {
        self.repository = repository
    }
    
    func execute(from date: Date?, completion: (Result<[Payment], any Error>) -> Void) throws {
        try repository.fetchPayments(from: date, completion: completion)
    }
}
