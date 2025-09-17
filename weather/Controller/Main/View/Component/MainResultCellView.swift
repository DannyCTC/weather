//
//  MainResultCellView.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import UIKit

class MainResultCellView: UITableViewCell {
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private var data: MainDataModel?
    
    private lazy var titlePeriod: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 12, weight: .bold)
        l.text = "~"
        return l
    }()
    
    private lazy var titleStart: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 12, weight: .bold)
        l.textAlignment = .center
        l.numberOfLines = 2
        return l
    }()
    
    private lazy var titleEnd: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 12, weight: .bold)
        l.textAlignment = .center
        l.numberOfLines = 2
        return l
    }()
    
    private lazy var temLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 12)
        return l
    }()
    
    private lazy var wxLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 12)
        return l
    }()
    
    private lazy var popLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 12)
        return l
    }()
    
    private lazy var ciLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 12)
        return l
    }()
}

// MARK: - functions
extension MainResultCellView {
    func updateData(_ data: MainDataModel) {
        self.data = data
        updateUI()
    }
}

// MARK: - Setup UI
private extension MainResultCellView {
    func setupUI() {
        setupTitle()
        setupTemLabel()
        setupWxLabel()
        setupPopLabel()
        setupCiLabel()
    }
    
    func setupTitle() {
        contentView.addSubview(titlePeriod)
        contentView.addSubview(titleStart)
        contentView.addSubview(titleEnd)
        
        titlePeriod.setAnchor(top: contentView.topAnchor, padding: UIEdgeInsets(top: 20, left: 0, bottom: 0, right: 0))
        titlePeriod.setCenterAnchor(centerX: contentView.centerXAnchor, centerY: nil)
        titleStart.setAnchor(leading: contentView.leadingAnchor, trailing: titlePeriod.leadingAnchor, height: 40, padding: UIEdgeInsets(top: 0, left: 4, bottom: 0, right: 8))
        titleStart.setCenterAnchor(centerX: nil, centerY: titlePeriod.centerYAnchor)
        titleEnd.setAnchor(leading: titlePeriod.leadingAnchor, trailing: contentView.trailingAnchor, height: 40, padding: UIEdgeInsets(top: 0, left: 8, bottom: 0, right: 4))
        titleEnd.setCenterAnchor(centerX: nil, centerY: titlePeriod.centerYAnchor)
    }
    
    func setupTemLabel() {
        contentView.addSubview(temLabel)
        
        temLabel.setAnchor(top: titleStart.bottomAnchor, leading: leadingAnchor, padding: UIEdgeInsets(top: 4, left: 4, bottom: 0, right: 0))
    }
    
    func setupWxLabel() {
        contentView.addSubview(wxLabel)
        
        wxLabel.setAnchor(top: temLabel.bottomAnchor, leading: contentView.leadingAnchor, padding: UIEdgeInsets(top: 4, left: 4, bottom: 0, right: 0))
    }
    
    func setupPopLabel() {
        contentView.addSubview(popLabel)
        
        popLabel.setAnchor(top: wxLabel.bottomAnchor, leading: contentView.leadingAnchor, padding: UIEdgeInsets(top: 4, left: 4, bottom: 0, right: 0))
    }
    
    func setupCiLabel() {
        contentView.addSubview(ciLabel)
        
        ciLabel.setAnchor(top: popLabel.bottomAnchor, leading: contentView.leadingAnchor, bottom: contentView.bottomAnchor, padding: UIEdgeInsets(top: 4, left: 4, bottom: 12, right: 0))
    }
    
    func updateUI() {
        guard let data = data else { return }
        titleStart.text = data.startTime.replacingOccurrences(of: " ", with: "\n")
        titleEnd.text = data.endTime.replacingOccurrences(of: " ", with: "\n")
        temLabel.text = "溫度：\(data.minT)°C~\(data.maxT)°C"
        wxLabel.text = "天氣狀況：\(data.wx)"
        popLabel.text = "降雨機率：\(data.pop)%"
        ciLabel.text = "體感：\(data.ci)"
    }
}
