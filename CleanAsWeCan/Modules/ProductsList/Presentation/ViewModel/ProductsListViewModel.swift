import Foundation

@MainActor
protocol ProductsListViewModelProtocol {
    func fetchProducts()
    func getProductsLength() -> Int
    func getProductAt(index: Int) -> Product
    
    var bindLoadProducts: () -> Void { get set }
    var bindOnError: (String) -> Void { get set }
    var bindLoadingState: (Bool) -> Void { get set }
}

@MainActor
class ProductsListViewModel : ProductsListViewModelProtocol {
    private let productsListUseCase : ProductsListUseCaseProtocol
    var products = [Product]()
    var bindLoadProducts: () -> Void = {}
    var bindOnError: (String) -> Void = {_ in }       // handle errors
    var bindLoadingState: (Bool) -> Void = {_ in }    // handle loading indicator
    
    init(productsListUseCase : ProductsListUseCaseProtocol) {
        self.productsListUseCase = productsListUseCase
    }
    
    func fetchProducts() {
        Task {
            bindLoadingState(true)
            do {
                let productsEntity = try await productsListUseCase.execute()
                print("✅ fetched: \(productsEntity.count) items")
                products = productsEntity.map { $0.toProduct() }
                bindLoadProducts()
            } catch {
                print("❌ error: \(error)")
                bindOnError(error.localizedDescription)
            }
            bindLoadingState(false)
        }
    }
    
    func getProductsLength() -> Int {
        return products.count
    }
    
    func getProductAt(index: Int) -> Product {
        return products[index]
    }
}
