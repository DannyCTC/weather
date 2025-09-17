//
//  MainLoadingView.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import UIKit

class MainLoadingView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private lazy var indicate: UIActivityIndicatorView = {
        let v = UIActivityIndicatorView(style: .large)
        v.color = .white
        v.startAnimating()
        return v
    }()
}

// MARK: - Setup UI
private extension MainLoadingView {
    func setupUI() {
        setupBaseView()
        setupIndicate()
    }
    
    func setupBaseView() {
        backgroundColor = .black.withAlphaComponent(0.5)
    }
    
    func setupIndicate() {
        addSubview(indicate)
        
        indicate.setCenterAnchor(centerX: centerXAnchor, centerY: centerYAnchor)
    }
}
