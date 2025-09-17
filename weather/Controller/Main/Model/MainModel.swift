//
//  MainModel.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import UIKit

enum MainPageType {
    case basic
    case loading
    case success
    case error
    
    func getViewType() -> UIView.Type {
        switch self {
        case .basic: return MainBasicView.self
        case .loading: return MainLoadingView.self
        case .success: return MainResultView.self
        case .error: return MainErrorView.self
        }
    }
    
    func matches(view: UIView) -> Bool {
        return type(of: view) == getViewType()
    }
}

struct MainModel {
    var type: MainPageType = .basic
    var descript: String = ""
    var data: [MainDataModel] = []
}

struct MainDataModel {
    var startTime: String
    var endTime: String
    /// 天氣狀況
    var wx: String = ""
    /// 降雨機率
    var pop: String = ""
    /// 最低溫度
    var minT: String = ""
    /// 最高溫度
    var maxT: String = ""
    /// 體感
    var ci: String = ""
}
extension MainDataModel {
    static func from(weatherElements: [WeatherElement]) -> [MainDataModel] {
        var dict: [String: MainDataModel] = [:]
        for element in weatherElements {
            for time in element.time {
                let key = time.startTime + time.endTime
                var data = dict[key] ?? MainDataModel(
                    startTime: time.startTime,
                    endTime: time.endTime
                )
                switch element.elementName {
                case "Wx":
                    data.wx = time.parameter.parameterName
                case "PoP":
                    data.pop = time.parameter.parameterName
                case "MinT":
                    data.minT = time.parameter.parameterName
                case "MaxT":
                    data.maxT = time.parameter.parameterName
                case "CI":
                    data.ci = time.parameter.parameterName
                default:
                    break
                }
                dict[key] = data
            }
        }

        return dict.values.sorted { $0.startTime < $1.startTime }
    }
}
