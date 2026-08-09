import Foundation
import CoreData

class FetchPaymentsManager: FetchPaymentDataSource {
    
    let context = PersistentContainer.shared.persistentContainer.viewContext
    
    func fetchPayments(from date: Date?, completion: (Result<[Payment], any Error>) -> Void) throws {
        let req = PaymentEntity.fetchRequest()
        
        if let date {
            let predicate = NSPredicate(format: "lastPay >= %@ AND lastPay < %@",
                                        date.startOfMonth as NSDate,
                                        date.endOfMonth as NSDate)
            req.predicate = predicate
        }
        
        // output with date
        // get the first and last month of the date
        
        let payments = try context.fetch(req)
        
        let domainPayments = payments.map { item in
            PaymentMapper.toDomain(from: item)
        }
        
        completion(.success(domainPayments))
    }
}
