//
//  ProductsListUseCase.swift
//  CleanAsWeCan
//
//  Created by Moaz on 30/05/2026.
//

import Foundation

class ProductsListUseCase : ProductsListUseCaseProtocol {
    
    private let repo : ProductsRepositoryProtocol
    
    init(repo : ProductsRepositoryProtocol) {
        self.repo = repo
    }
    
    func execute() async throws -> [ProductEntity] {
        try await repo.fetchProductsList()
    }
}
