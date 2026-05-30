import Foundation

class ProductsRepository : ProductsRepositoryProtocol {

    private let remoteDataSource: ProductsListRemoteDataSource
    
    init(remoteDataSource : ProductsListRemoteDataSource) {
        self.remoteDataSource = remoteDataSource
    }
    
    func fetchProductsList() async throws -> [ProductEntity] {
        let productsDto = try await remoteDataSource.fetchProducts()
        return productsDto.products.map{$0.toEntity()}
    }
}
