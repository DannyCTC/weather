//
//  UIView+Extension.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import UIKit

// MARK: View Anchor
extension UIView {
    
    /// set anchor
    /// - Parameters:
    ///   - top: top anchor
    ///   - leading: leading anchor
    ///   - trailing: trailing anchor
    ///   - bottom: bottom anchor
    ///   - height: height constraint
    ///   - width: widhth constraint
    ///   - padding: edgeInsets
    func setAnchor(top: NSLayoutYAxisAnchor? = nil, leading: NSLayoutXAxisAnchor? = nil, trailing: NSLayoutXAxisAnchor? = nil, bottom: NSLayoutYAxisAnchor? = nil, height: CGFloat? = nil, width: CGFloat? = nil, padding: UIEdgeInsets = UIEdgeInsets.zero) {
        self.translatesAutoresizingMaskIntoConstraints = false
        if let top = top {
            topAnchor.constraint(equalTo: top, constant: padding.top).isActive = true
        }
        
        if let leading = leading {
            leadingAnchor.constraint(equalTo: leading, constant: padding.left).isActive = true
        }
        
        if let bottom = bottom {
            bottomAnchor.constraint(equalTo: bottom, constant: -padding.bottom).isActive = true
        }
        
        if let trailing = trailing {
            trailingAnchor.constraint(equalTo: trailing, constant: -padding.right).isActive = true
        }
        
        if let height = height {
            heightAnchor.constraint(equalToConstant: height).isActive = true
        }
        
        if let width = width {
            widthAnchor.constraint(equalToConstant: width).isActive = true
        }
    }
    
    /// set anchor
    /// - Parameters:
    ///   - centerX: center x anchor
    ///   - centerY: center y anchor
    ///   - offsetX: offset x
    ///   - offsetY: offset y
    func setCenterAnchor(centerX: NSLayoutXAxisAnchor?, centerY: NSLayoutYAxisAnchor?, offsetX: CGFloat = .zero, offsetY: CGFloat = .zero) {
        self.translatesAutoresizingMaskIntoConstraints = false
        if let centerX = centerX {
            centerXAnchor.constraint(equalTo: centerX, constant: offsetX).isActive = true
        }
        
        if let centerY = centerY {
            centerYAnchor.constraint(equalTo: centerY, constant: offsetY).isActive = true
        }
    }
}
