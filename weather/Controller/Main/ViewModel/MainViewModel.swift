//
//  MainViewModel.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

class MainViewModel {
    var modelUpdate: ((MainModel) -> Void)?
    
    private var model: MainModel = MainModel()
}

// MARK: - functions
extension MainViewModel {
    func searchWeather(_ cityText: String?) {
        guard let city = cityText, !city.isEmpty else {
            model.type = .basic
            modelUpdate?(model)
            return
        }
        getWeatherData(city)
    }
}

// MARK: - private functions
private extension MainViewModel {
    func getWeatherData(_ cityText: String) {
        model.type = .loading
        modelUpdate?(model)
        let req = WeatherRequest(authorization: Configuration.weatherK,
                                 locationName: cityText,
                                 sort: "time")
        APIManager<WeatherResponse>().action(.FC0032001(req)) {[weak self] isSuccessFlag, result, error in
            guard let self = self else { return }
            if isSuccessFlag,
                let result = result,
                result.records.location.count > 0  {
                let m = MainDataModel.from(weatherElements: result.records.location[0].weatherElement)
                self.model.type = .success
                self.model.data = m
            } else {
                self.model.type = .error
                self.model.descript = error?.returnMessage ?? "查無資料！"
            }
            self.modelUpdate?(self.model)
        }
    }
}
