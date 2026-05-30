import Foundation

class ProductsListRemoteDataSource {
    private let networkClient : NetworkClientProtocol
    
    init(networkClient : NetworkClientProtocol) {
        self.networkClient = networkClient
    }
    
    func fetchProducts() async throws -> ProductsResponseDTO {
        try await networkClient.request(ProductEndPoint.getProducts)
    }
}
