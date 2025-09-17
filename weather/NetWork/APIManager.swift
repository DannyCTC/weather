//
//  APIManager.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import Foundation

class APIManager<T:Codable> {
    
    func action(
        _ api: API,
        completion:
        @escaping (
            _ isSuccessFlag: Bool,
            _ result: T?,
            _ error: EPIError?) -> Void)
    {
        print("-------------------------")
        print("start \(api.getPoint())")
        print("make request")
        guard let request = madeRequest(api) else { return }
        print("call api \(api.getPoint())")
        URLSession.shared.dataTask(with: request)
        { data, response, error in
            print("api \(api.getPoint()) done")
            if let error = error {
                print("api network error: \(error.localizedDescription)")
                print("-------------------------")
                completion(false, nil, EPIError.netError(error, response: response))
                return
            }
            guard let data = data else {
                print("API: \(api.getPoint()) get data nil")
                print("-------------------------")
                completion(false, nil, EPIError.dataError())
                return
            }
            guard let model = try? JSONDecoder().decode(T.self, from: data) else {
                print("API: \(api.getPoint()) decode error")
                print("String(data: data, encoding: .utf8) = ", String(data: data, encoding: .utf8) ?? "")
                print("-------------------------")
                completion(false, nil, EPIError.dataDecodeError())
                return
            }
            print("-------------------------")
            completion(true, model, nil)
        }.resume()
    }
    
    private func madeRequest(_ api: API) -> URLRequest? {
        guard var components = URLComponents(string: api.getUrl()) else { return nil }
        let method = api.getMethod()
        if method.uppercased() == "GET",
           let queryItems = api.getQueryItems() {
            components.queryItems = queryItems
        }
        guard let url = components.url else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = api.getMethod()
        request.setValue(
            "application/json; charset=utf-8",
            forHTTPHeaderField: "Content-Type"
        )
        if ["POST", "PUT", "PATCH"].contains(method.uppercased()) {
            request.httpBody = api.getRequestBody()
        }
        request.httpBody = api.getRequestBody()
        return request
    }
}
