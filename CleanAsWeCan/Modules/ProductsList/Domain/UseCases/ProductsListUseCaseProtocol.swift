import Foundation

protocol ProductsListUseCaseProtocol {
    func execute() async throws -> [ProductEntity]
}
