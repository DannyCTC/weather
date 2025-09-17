//
//  MainErrorView.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import UIKit

class MainErrorView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private lazy var errorLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 14, weight: .medium)
        l.textColor = .systemRed
        l.textAlignment = .center
        return l
    }()
}

// MARK: - functions
extension MainErrorView {
    func updateText(_ text: String) {
        self.errorLabel.text = text
    }
}

// MARK: - Setup UI
private extension MainErrorView {
    func setupUI() {
        setupBasic()
        setupErrorLabel()
    }
    
    func setupBasic() {
        backgroundColor = .clear
    }
    
    func setupErrorLabel() {
        addSubview(errorLabel)
        errorLabel.setAnchor(leading: leadingAnchor, trailing: trailingAnchor, height: 30)
        errorLabel.setCenterAnchor(centerX: centerXAnchor, centerY: centerYAnchor)
    }
}
