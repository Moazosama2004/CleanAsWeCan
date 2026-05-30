import Foundation

protocol NetworkClientProtocol {
    func request<T : Decodable>(_ endpoint : EndPoint) async throws -> T
}
