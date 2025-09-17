//
//  API.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import Foundation

let apiDomain: String = "https://opendata.cwa.gov.tw/api/"

enum API {
    case FC0032001(WeatherRequest)
    
    func getUrl() -> String {
        return apiDomain + self.getPoint()
    }
    
    func getMethod() -> String {
        switch self {
        case .FC0032001:
            return "GET"
        }
    }
    
    /// GET
    func getQueryItems() -> [URLQueryItem]? {
        switch self {
        case .FC0032001(let request):
            // 把 Codable 轉成 Dictionary
            let req = request.dictionary
            return req.map { URLQueryItem(name: $0.key, value: "\($0.value)") }
        }
    }
    
    /// POST Body
    func getRequestBody() -> Data? {
        // post組裝寫在這裡
        return nil
    }
    
    func getPoint() -> String {
        switch self {
        case .FC0032001:
            return "v1/rest/datastore/F-C0032-001"
        }
    }
}
