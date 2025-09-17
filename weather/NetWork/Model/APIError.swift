//
//  APIError.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import Foundation

struct EPIError {
    let returnMessage: String
    
    static func dataError() -> EPIError {
        return EPIError(returnMessage: "查無資料！")
    }
    
    static func dataDecodeError() -> EPIError {
        return EPIError(returnMessage: "資料格式錯誤！")
    }
    
    static func netError(_ error: Error, response: URLResponse?) -> EPIError {
        if let urlError = error as? URLError {
            switch urlError.code {
            case .notConnectedToInternet:
                return EPIError(returnMessage: "請檢查網路連線後重試")
            default:
                break
            }
        } else if let httpResponse = response as? HTTPURLResponse {
            switch httpResponse.statusCode {
            case 400..<600:
                return EPIError(returnMessage: "系統忙碌中，請稍後再試")
            default:
                break
            }
        }
        return EPIError(returnMessage: "系統忙碌中，請稍後再試")
    }
}
