import Foundation

struct DirectoryUser: Codable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String
    let website: String
    let company: Company

    struct Company: Codable {
        let name: String
    }
}

enum DirectoryServiceError: Error {
    case invalidURL
    case requestFailed
    case invalidResponse
    case noData
    case decodingFailed
}

final class DirectoryService {

    func fetchUsers(completion: @escaping (Result<[DirectoryUser], DirectoryServiceError>) -> Void) {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else {
            completion(.failure(.invalidURL))
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if error != nil {
                completion(.failure(.requestFailed))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                completion(.failure(.invalidResponse))
                return
            }

            guard let data else {
                completion(.failure(.noData))
                return
            }

            do {
                let users = try JSONDecoder().decode([DirectoryUser].self, from: data)
                completion(.success(users))
            } catch {
                completion(.failure(.decodingFailed))
            }
        }.resume()
    }
}
