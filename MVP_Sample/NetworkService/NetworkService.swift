//
//  NetworkService.swift
//  MVP_Sample
//
//  Created by Karthik Solleti on 02/04/26.
//

import Foundation

// MARK: - Network Error
enum NetworkError: Error {
    case invalidURL
    case noData
    case decodingError
    case serverError(Int)
    case unknown(Error)
}

// MARK: - Network Service Protocol
protocol NetworkServiceProtocol {
    func request<T: Decodable>(_ endpoint: String, completion: @escaping (Result<T, NetworkError>) -> Void)
    func post<T: Decodable, P: Encodable>(_ endpoint: String, params: P, completion: @escaping (Result<T, NetworkError>) -> Void)
}

// MARK: - Network Service Implementation
class NetworkService: NetworkServiceProtocol {
    
    private let session: URLSession
    private let baseURL: String
    
    init(baseURL: String = "https://api.example.com") {
        self.baseURL = baseURL
        self.session = URLSession.shared
    }
    
    func request<T: Decodable>(_ endpoint: String, completion: @escaping (Result<T, NetworkError>) -> Void) {
        guard let url = URL(string: "\(baseURL)\(endpoint)") else {
            completion(.failure(.invalidURL))
            return
        }
        
        let task = session.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(.unknown(error)))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.noData))
                return
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                completion(.failure(.serverError(httpResponse.statusCode)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.noData))
                return
            }
            
            do {
                let decoder = JSONDecoder()
                let result = try decoder.decode(T.self, from: data)
                completion(.success(result))
            } catch {
                completion(.failure(.decodingError))
            }
        }
        task.resume()
    }
    
    func post<T: Decodable, P: Encodable>(_ endpoint: String, params: P, completion: @escaping (Result<T, NetworkError>) -> Void) {
        guard let url = URL(string: "\(baseURL)\(endpoint)") else {
            completion(.failure(.invalidURL))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do {
            let encoder = JSONEncoder()
            request.httpBody = try encoder.encode(params)
        } catch {
            completion(.failure(.decodingError))
            return
        }
        
        let task = session.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(.unknown(error)))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.noData))
                return
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                completion(.failure(.serverError(httpResponse.statusCode)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.noData))
                return
            }
            
            do {
                let decoder = JSONDecoder()
                let result = try decoder.decode(T.self, from: data)
                completion(.success(result))
            } catch {
                completion(.failure(.decodingError))
            }
        }
        task.resume()
    }
}

// MARK: - Mock Network Service (for testing)
class MockNetworkService: NetworkServiceProtocol {
    
    var shouldSucceed: Bool = true
    var mockResponse: Data?
    
    func request<T: Decodable>(_ endpoint: String, completion: @escaping (Result<T, NetworkError>) -> Void) {
        if shouldSucceed, let mockData = mockResponse {
            do {
                let decoder = JSONDecoder()
                let result = try decoder.decode(T.self, from: mockData)
                completion(.success(result))
            } catch {
                completion(.failure(.decodingError))
            }
        } else {
            completion(.failure(.noData))
        }
    }
    
    func post<T: Decodable, P: Encodable>(_ endpoint: String, params: P, completion: @escaping (Result<T, NetworkError>) -> Void) {
        request(endpoint, completion: completion)
    }
}
