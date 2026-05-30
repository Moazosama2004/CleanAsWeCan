import Foundation

protocol ProductsRepositoryProtocol {
    func fetchProductsList() async throws -> [ProductEntity]
}
