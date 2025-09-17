//
//  MainViewController.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import UIKit

class MainViewController: UIViewController {
    init() {
        self.viewModel = MainViewModel()
        super.init(nibName: nil, bundle: Bundle(for: MainViewController.self))
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func loadView() {
        super.loadView()
        mainView = MainView()
        view = mainView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bind()
    }
    
    private var viewModel: MainViewModel!
    private var mainView: MainView!
}

// MARK: - Bind
private extension MainViewController {
    func bind() {
        viewModel.modelUpdate = {[weak self] model in
            guard let self = self else { return }
            self.mainView.updateData(model)
        }
        
        mainView.buttonClick = {[weak self] text in
            guard let self = self else { return }
            self.viewModel.searchWeather(text)
        }
    }
}
