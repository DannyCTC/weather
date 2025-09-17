//
//  MainBasicView.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import UIKit

class MainBasicView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private lazy var textLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 14, weight: .medium)
        l.text = "請輸入城市查詢當地天氣狀況！"
        l.textAlignment = .center
        return l
    }()
}

// MARK: - Setup UI
private extension MainBasicView {
    func setupUI() {
        setupBasic()
        setupTextLabel()
    }
    
    func setupBasic() {
        backgroundColor = .clear
    }
    
    func setupTextLabel() {
        addSubview(textLabel)
        textLabel.setAnchor(leading: leadingAnchor, trailing: trailingAnchor, height: 30)
        textLabel.setCenterAnchor(centerX: centerXAnchor, centerY: centerYAnchor)
    }
}
