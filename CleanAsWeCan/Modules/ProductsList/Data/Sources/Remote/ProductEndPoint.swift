import Foundation

enum ProductEndPoint : EndPoint {
    case updateProduct
    case getProducts
    case deleteProduct
    
    var baseUrl: String {"https://dummyjson.com"}
    var path: String {"/PRODUCTS"}
    var method: String {
        switch self {
        case .updateProduct:
            return "PUT"
        case .getProducts:
            return "GET"
        case .deleteProduct:
            return "DELETE"
        }
    }
}
