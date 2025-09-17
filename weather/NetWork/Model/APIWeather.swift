//
//  APIWeather.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import Foundation

// MARK: - WeatherRequest
struct WeatherRequest: Codable {
    var authorization, locationName, sort: String
    
    enum CodingKeys: String, CodingKey {
        case authorization = "Authorization"
        case locationName = "locationName"
        case sort = "sort"
    }
}

// MARK: - WeatherResponse
struct WeatherResponse: Codable {
    var success: String
    var records: Records
}

// MARK: - Records
struct Records: Codable {
    var datasetDescription: String
    var location: [Location]
}

// MARK: - Location
struct Location: Codable {
    var locationName: String
    var weatherElement: [WeatherElement]
}

// MARK: - WeatherElement
struct WeatherElement: Codable {
    var elementName: String
    var time: [TimeData]
}

// MARK: - TimeData
struct TimeData: Codable {
    var startTime: String
    var endTime: String
    var parameter: Parameter
}

// MARK: - Parameter
struct Parameter: Codable {
    var parameterName: String
    var parameterValue: String?
    var parameterUnit: String?
}
