//
//  MainResultView.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import UIKit

class MainResultView: UIView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private var dataList: [MainDataModel] = []
    
    lazy var tableView: UITableView = {
        let tv = UITableView()
        tv.register(MainResultCellView.self, forCellReuseIdentifier: "MainResultCellView")
        tv.separatorStyle = .singleLine
        tv.isScrollEnabled = false
        tv.delegate = self
        tv.dataSource = self
        return tv
    }()
}

// MARK: - functions
extension MainResultView {
    func updateData(_ data: [MainDataModel]) {
        self.dataList = data
        tableView.reloadData()
    }
}

// MARK: - Setup UI
private extension MainResultView {
    func setupUI() {
        setupBasic()
        setupTableView()
    }
    
    func setupBasic() {
        backgroundColor = .clear
    }
    
    func setupTableView() {
        addSubview(tableView)
        tableView.setAnchor(top: topAnchor, leading: leadingAnchor, trailing: trailingAnchor, bottom: bottomAnchor)
    }
}

// MARK: - UITableViewDataSource
extension MainResultView: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MainResultCellView", for: indexPath) as! MainResultCellView
        let data = dataList[indexPath.row]
        cell.updateData(data)
        return cell
    }
}

// MARK: - UITableViewDelegate
extension MainResultView: UITableViewDelegate {}
