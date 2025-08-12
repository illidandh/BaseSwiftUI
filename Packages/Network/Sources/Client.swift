import Combine
import Foundation
import OSLog
import Observation
import SwiftUI
import os

@Observable public final class Client: Equatable, Identifiable, Hashable, @unchecked Sendable {
    
    public static func == (lhs: Client, rhs: Client) -> Bool {
        return lhs.id == rhs.id
    }
    
    public enum ClientError: Error {
        case unexpectedRequest
    }
    
    public enum OauthError: Error {
        case missingApp
        case invalidRedirectURL
    }
    
    public var id: String = UUID().uuidString
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    public let server: String
    public let accessToken: String?
    private let urlSession: URLSession
    private let decoder = JSONDecoder()
    
    private let logger = Logger(subsystem: "com.baseswiftuiapp", category: "networking")
    
    public init(env: ClientEnv, accessToken: String? = nil) {
        self.server = env.server
        self.accessToken = accessToken
        
        let config = URLSessionConfiguration.default
        config.httpCookieAcceptPolicy = .never
        config.httpShouldSetCookies = false
        config.httpCookieStorage = nil
        urlSession = URLSession(configuration: config)
        
        decoder.keyDecodingStrategy = .convertFromSnakeCase
    }
    
    private func makeURL(
        scheme: String = "https",
        endpoint: Endpoint,
        forceServer: String? = nil
    ) throws -> URL {
        var components = URLComponents()
        components.scheme = scheme
        components.host = forceServer ?? server
        components.path += "/\(endpoint.path())"
        components.queryItems = endpoint.queryItems()
        guard let url = components.url else {
            throw ClientError.unexpectedRequest
        }
        return url
    }
    
    private func makeURLRequest(url: URL, endpoint: Endpoint, httpMethod: String) -> URLRequest {
        var request = URLRequest(url: url)
        request.httpMethod = httpMethod
        if let token = accessToken, !token.isEmpty {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        if let json = endpoint.jsonValue {
            let encoder = JSONEncoder()
            encoder.keyEncodingStrategy = .convertToSnakeCase
            encoder.outputFormatting = .sortedKeys
            do {
                let jsonData = try encoder.encode(json)
                request.httpBody = jsonData
                request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            } catch {
                logger.error("Error encoding JSON: \(error.localizedDescription)")
            }
        }
        return request
    }
    
    private func makeGet(endpoint: Endpoint) throws -> URLRequest {
        let url = try makeURL(endpoint: endpoint)
        return makeURLRequest(url: url, endpoint: endpoint, httpMethod: "GET")
    }
    
    public func get<Entity: Decodable>(endpoint: Endpoint) async throws
    -> Entity
    {
        try await makeEntityRequest(endpoint: endpoint, method: "GET")
    }
    
    public func post<Entity: Decodable>(endpoint: Endpoint) async throws
    -> Entity
    {
        try await makeEntityRequest(endpoint: endpoint, method: "POST")
    }
    
    public func post(endpoint: Endpoint) async throws
    -> HTTPURLResponse?
    {
        let url = try makeURL(endpoint: endpoint)
        let request = makeURLRequest(url: url, endpoint: endpoint, httpMethod: "POST")
        let (_, httpResponse) = try await urlSession.data(for: request)
        return httpResponse as? HTTPURLResponse
    }
    
    public func patch(endpoint: Endpoint) async throws -> HTTPURLResponse? {
        let url = try makeURL(endpoint: endpoint)
        let request = makeURLRequest(url: url, endpoint: endpoint, httpMethod: "PATCH")
        let (_, httpResponse) = try await urlSession.data(for: request)
        return httpResponse as? HTTPURLResponse
    }
    
    public func put<Entity: Decodable>(endpoint: Endpoint) async throws
    -> Entity
    {
        try await makeEntityRequest(endpoint: endpoint, method: "PUT")
    }
    
    public func delete(endpoint: Endpoint) async throws
    -> HTTPURLResponse?
    {
        let url = try makeURL(endpoint: endpoint)
        let request = makeURLRequest(url: url, endpoint: endpoint, httpMethod: "DELETE")
        let (_, httpResponse) = try await urlSession.data(for: request)
        return httpResponse as? HTTPURLResponse
    }
    
    private func makeEntityRequest<Entity: Decodable>(
        endpoint: Endpoint,
        method: String
    ) async throws -> Entity {
        let url = try makeURL(endpoint: endpoint)
        let request = makeURLRequest(url: url, endpoint: endpoint, httpMethod: method)
        logger.log(level: .info, "=> Start of Request: \(request.desc())")
        let (data, httpResponse) = try await urlSession.data(for: request)
        logger.log(level: .info, "=> Response of Request: \(request) \n \(httpResponse) \n \(String(data: data, encoding: .utf8) ?? "")")
        do {
            return try decoder.decode(Entity.self, from: data)
        } catch {
            if var serverError = try? decoder.decode(ServerError.self, from: data) {
                if let httpResponse = httpResponse as? HTTPURLResponse {
                    serverError.httpCode = httpResponse.statusCode
                }
                throw serverError
            }
            throw error
        }
    }
    
    public func mediaUpload<Entity: Decodable>(
        endpoint: Endpoint,
        method: String,
        mimeType: String,
        filename: String,
        data: Data
    ) async throws -> Entity {
        let request = try makeFormDataRequest(
            endpoint: endpoint,
            method: method,
            mimeType: mimeType,
            filename: filename,
            data: data)
        let (data, httpResponse) = try await urlSession.data(for: request)
        do {
            return try decoder.decode(Entity.self, from: data)
        } catch {
            if let serverError = try? decoder.decode(ServerError.self, from: data) {
                throw serverError
            }
            throw error
        }
    }
    
    public func mediaUpload(
        endpoint: Endpoint,
        method: String,
        mimeType: String,
        filename: String,
        data: Data
    ) async throws -> HTTPURLResponse? {
        let request = try makeFormDataRequest(
            endpoint: endpoint,
            method: method,
            mimeType: mimeType,
            filename: filename,
            data: data)
        let (_, httpResponse) = try await urlSession.data(for: request)
        return httpResponse as? HTTPURLResponse
    }
    
    private func makeFormDataRequest(
        endpoint: Endpoint,
        method: String,
        mimeType: String,
        filename: String,
        data: Data
    ) throws -> URLRequest {
        let url = try makeURL(endpoint: endpoint)
        var request = makeURLRequest(url: url, endpoint: endpoint, httpMethod: method)
        let boundary = UUID().uuidString
        request.setValue(
            "multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        let httpBody = NSMutableData()
        httpBody.append("--\(boundary)\r\n".data(using: .utf8)!)
        httpBody.append(
            "Content-Disposition: form-data; name=\"\(filename)\"; filename=\"\(filename)\"\r\n".data(
                using: .utf8)!)
        httpBody.append("Content-Type: \(mimeType)\r\n".data(using: .utf8)!)
        httpBody.append("\r\n".data(using: .utf8)!)
        httpBody.append(data)
        httpBody.append("\r\n--\(boundary)--\r\n".data(using: .utf8)!)
        request.httpBody = httpBody as Data
        return request
    }
}

public enum ClientEnv {
    
    case stg
    case product
    
    var server: String {
        switch self {
        case .stg:
            return "dummyjson.com"
        case .product:
            return "dummyjson.com"
        }
    }
}

extension URLRequest {
    func desc() -> String {
        var output = "\n--- URLRequest DEBUG ---\n"

        if let method = self.httpMethod {
            output += "Method: \(method)\n"
        }

        if let url = self.url?.absoluteString {
            output += "URL: \(url)\n"
        }

        if let headers = self.allHTTPHeaderFields, !headers.isEmpty {
            output += "Headers:\n"
            for (key, value) in headers {
                output += "  \(key): \(value)\n"
            }
        }

        if let body = self.httpBody,
           let bodyString = String(data: body, encoding: .utf8) {
            output += "Body:\n\(bodyString)\n"
        } else {
            output += "Body: nil\n"
        }

        output += "-------------------------\n"
        return output
    }
}
