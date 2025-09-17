//
//  MainView.swift
//  weather
//
//  Created by CI-Danny.Zhong on 2025/9/16.
//

import UIKit

class MainView: UIView {
    
    var buttonClick: ((String?) -> Void)?
    
    override init(frame: CGRect = .zero) {
        super.init(frame: frame)
         setupUI()
         Bind()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        endEditing(true)
    }
    
    private var data: MainModel = MainModel()
    
    private lazy var textField: UITextField = {
        let tf = UITextField()
        tf.borderStyle = .roundedRect
        tf.placeholder = "請輸入城市名稱"
        tf.text = nil
        return tf
    }()
    
    private lazy var button: WTButtonView = {
        let b = WTButtonView(title: "確認")
        return b
    }()
    
    /// 底部畫面，對齊用
    private lazy var contentView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        return v
    }()
    
    /// 結果畫面
    private lazy var resultView: MainResultView = {
        let v = MainResultView()
        return v
    }()
    
    /// 基礎畫面
    private lazy var basicView: MainBasicView = {
        let v = MainBasicView()
        return v
    }()
    
    /// 錯誤畫面
    private lazy var errorView: MainErrorView = {
        let v = MainErrorView()
        return v
    }()
    
    /// 讀取畫面
    private lazy var loadingView: MainLoadingView = {
        let v = MainLoadingView()
        return v
    }()
}

// MARK: - functions
extension MainView {
    func updateData(_ data: MainModel) {
        DispatchQueue.main.async {
            self.data = data
            self.updateUI()
        }
    }
}

// MARK: - private functions
private extension MainView {
    func click() {
        endEditing(true)
        buttonClick?(textField.text)
    }
}

// MARK: - Setup UI
private extension MainView {
    func setupUI() {
        setupBasic()
        
        setupButton()
        setupTextfield()
        setupContentView()
        setupContentSubView()
        
        updateUI()
    }
    
    func setupBasic() {
        backgroundColor = .lightGray
    }
    
    func setupButton() {
        addSubview(button)
        
        button.setAnchor(top: safeAreaLayoutGuide.topAnchor, trailing: trailingAnchor, height: 50, width: 150, padding: UIEdgeInsets(top: 12, left: 0, bottom: 0, right: 8))
    }
    
    func setupTextfield() {
        addSubview(textField)
        
        textField.setCenterAnchor(centerX: nil, centerY: button.centerYAnchor)
        textField.setAnchor(leading: leadingAnchor, trailing: button.leadingAnchor, height: 50, padding: UIEdgeInsets(top: 0, left: 8, bottom: 0, right: 8))
    }
    
    func setupContentView() {
        addSubview(contentView)
        
        contentView.setAnchor(top: textField.bottomAnchor, leading: leadingAnchor, trailing: trailingAnchor, bottom: safeAreaLayoutGuide.bottomAnchor, padding: UIEdgeInsets(top: 12, left: 8, bottom: 8, right: 8))
    }
    
    func setupContentSubView() {
        let vArray = [basicView, loadingView, resultView, errorView]
        vArray.forEach { v in
            contentView.addSubview(v)
            v.setAnchor(top: contentView.topAnchor, leading: contentView.leadingAnchor, trailing: contentView.trailingAnchor, bottom: contentView.bottomAnchor, padding: UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0))
        }
    }
    
    func updateUI() {
        updateContentView(data.type)
        switch data.type {
        case .success:
            resultView.updateData(data.data)
        case .error:
            errorView.updateText(data.descript)
        default:
            break
        }
    }
    
    func updateContentView(_ type: MainPageType) {
        let vArray = [basicView, loadingView, resultView, errorView]
        vArray.forEach {
            $0.isHidden = !type.matches(view: $0)
        }
    }
}

// MARK: - bind
private extension MainView {
    func Bind() {
        button.click = {[weak self] in
            guard let self = self else { return }
            self.click()
        }
    }
}
