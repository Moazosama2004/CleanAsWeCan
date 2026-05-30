import Foundation

struct Product {
    let id: Int
    let title: String
    let description: String
    let thumbnail: String
    let price: Double
}

extension ProductEntity {
    func toProduct() -> Product {
        Product(
            id: self.id,
            title: self.title,
            description: self.description,
            thumbnail: self.thumbnail,
            price: self.price
        )
    }
}
