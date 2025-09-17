//
//  WTButtonView.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import Foundation
import UIKit

final class WTButtonView: UIButton {
    public var click: (() -> ())?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.addTarget(self, action: #selector(pressed), for: .touchUpInside)
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    convenience init(title: String) {
        self.init(frame: .zero)
        self.setTitle(title, for: .normal)
        self.setTitleColor(.systemBlue, for: .normal)
        self.backgroundColor = .clear
        self.layer.borderWidth = 1
        self.layer.borderColor = UIColor.systemBlue.cgColor
        self.layer.cornerRadius = 4
        self.clipsToBounds = true
    }
    
    @objc private func pressed(sender: UIButton) {
        click?()
    }
}
