import Foundation

class NetworkClient : NetworkClientProtocol {
    func request<T>(_ endpoint: EndPoint) async throws -> T where T : Decodable {
        guard let url = URL(string: endpoint.baseUrl + endpoint.path) else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.uppercased()
        
        let (data, _) = try await URLSession.shared.data(for: request)
        return try JSONDecoder().decode(T.self, from: data)
    }
}
