//
//  LoginViewControllerRealm.swift
//  Navigation
//
//  Created by Artem Apokin on 21.10.2025.
//
import UIKit


class LoginViewControllerRealm: UIViewController {
    
    private let authManager = AuthManager()
    
    weak var delegate: LoginViewControllerRealmDelegate?
    
    
    private var scrollView: UIScrollView = {
        let view = UIScrollView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.showsVerticalScrollIndicator = false
        view.backgroundColor = .white
        return view
        
    }()
    
    // контент вью
    private lazy var logInView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
        
    }()
    
    
    private lazy var logoView: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: "vkLogo"))
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        return imageView
    }()
    
    private lazy var logInButton: UIButton = {
        let button = UIButton(type: .custom)
        
        button.setTitle("Log In", for: .normal)
        
        button.addTarget(self, action: #selector(logInButtonTapped), for: .touchUpInside)
        
        button.translatesAutoresizingMaskIntoConstraints = false
        
        
        button.layer.cornerRadius = 10
        button.clipsToBounds = true
        button.setTitleColor(.white, for: .normal)
        
        return button
        
    }()
    
    private lazy var logOutButton: UIButton = {
        let button = UIButton(type: .custom)
        
        button.setTitle("Log Out", for: .normal)
        
        button.addTarget(self, action: #selector(logOutButtonTapped), for: .touchUpInside)
        
        button.translatesAutoresizingMaskIntoConstraints = false
        
        
        button.layer.cornerRadius = 10
        button.clipsToBounds = true
        button.setTitleColor(.white, for: .normal)
        
        return button
        
    }()
    
    private lazy var logInStackView: UIStackView = {
        
        let view = UIStackView()
        view.axis = .vertical
        view.distribution = .fillProportionally
        view.spacing = 0
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .systemGray6
        view.layer.cornerRadius = 10
        view.layer.borderColor = UIColor.lightGray.cgColor
        view.layer.borderWidth = 0.5
        
        view.clipsToBounds = true
        
        view.addArrangedSubview(loginTextField)
        view.addArrangedSubview(separatorView)
        view.addArrangedSubview(passwordTextField)
        
        return view
    }()
    
    private lazy var loginTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Email or phone"
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.textColor = .black
        textField.backgroundColor = .systemGray6
        textField.autocapitalizationType = .none
        
        textField.borderStyle = .none
        
//        textField.keyboardType = UIKeyboardType.default
        textField.autocorrectionType = .no
        textField.clearButtonMode = .whileEditing
        textField.contentVerticalAlignment = .center
        textField.setLeftPaddingPoints(10)
        
 //       textField.addTarget(self, action: #selector(emailTextChanged), for: .editingChanged)
        
        return textField
    }()
    
    private lazy var separatorView: UIView = {
        let view = UIView()
        
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor.lightGray
        
        return view
    }()
    
    private lazy var passwordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Password"
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.textColor = .black
        textField.backgroundColor = .systemGray6
        textField.isSecureTextEntry = true
        
        textField.borderStyle = .none
        
  //      textField.keyboardType = UIKeyboardType.default
        textField.autocorrectionType = .no
        textField.clearButtonMode = .whileEditing
        textField.contentVerticalAlignment = .center
        
        textField.setLeftPaddingPoints(10)
        
 //       textField.delegate = self
//        textField.addTarget(self, action: #selector(passwordTextChanged), for: .editingChanged)
        
        return textField
        
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        
        addViews()
        viewSetup()
        
        
        // Автоматический вход при запуске
        if let user = authManager.autoLogin() {
            print("Пользователь \(user.login) автоматически авторизован")
            proceedToMainScreen()
        }
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        
    }
    
    // Установка изображений для всех необходимых состояний
    private func setupButtonBackgrounds(for button: UIButton) {
        // Фоновая картинка
        guard let backgroundImage = UIImage(named: "bluePixel")?.withRenderingMode(.alwaysOriginal) else { return }
        
        let normalBG = backgroundImage.withAlpha(1)
        button.setBackgroundImage(normalBG, for: .normal)
        
        let selectedBG = backgroundImage.withAlpha(0.8)
        button.setBackgroundImage(selectedBG, for: .selected)
        
        let highlightedBG = backgroundImage.withAlpha(0.8)
        button.setBackgroundImage(highlightedBG, for: .highlighted)
        
        let disabledBG = backgroundImage.withAlpha(0.8)
        button.setBackgroundImage(disabledBG, for: .disabled)
    }
    
    private func addViews() {
        
        view.addSubview(logInView)
 //       scrollView.addSubview(logInView)
        logInView.addSubview(logoView)
        logInView.addSubview(logInStackView)
        logInView.addSubview(logInButton)
        logInView.addSubview(logOutButton)
        setupButtonBackgrounds(for: logInButton)
        
    }
    
    private func viewSetup() {
        
        let safeAreaGuide = view.safeAreaLayoutGuide
        
        NSLayoutConstraint.activate([
            
            logInView.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor),
            logInView.trailingAnchor.constraint(equalTo: safeAreaGuide.trailingAnchor),
            logInView.topAnchor.constraint(equalTo: safeAreaGuide.topAnchor),
            logInView.bottomAnchor.constraint(equalTo: safeAreaGuide.bottomAnchor),
    
            
            logoView.heightAnchor.constraint(equalToConstant: 100),
            logoView.widthAnchor.constraint(equalToConstant: 100),
            logoView.centerXAnchor.constraint(equalTo: logInView.centerXAnchor),
            logoView.topAnchor.constraint(equalTo: logInView.topAnchor, constant: 120),
            
            logInStackView.heightAnchor.constraint(equalToConstant: 100),
            logInStackView.leadingAnchor.constraint(equalTo: logInView.leadingAnchor, constant: 16),
            logInStackView.trailingAnchor.constraint(equalTo: logInView.trailingAnchor, constant: -16),
            logInStackView.topAnchor.constraint(equalTo: logoView.bottomAnchor, constant: 120),
            
            separatorView.heightAnchor.constraint(equalToConstant: 0.5),
            
            logInButton.topAnchor.constraint(equalTo: logInStackView.bottomAnchor, constant: 16),
            logInButton.heightAnchor.constraint(equalToConstant: 50),
            logInButton.leadingAnchor.constraint(equalTo: logInView.leadingAnchor, constant: 16),
            logInButton.trailingAnchor.constraint(equalTo: logInView.trailingAnchor, constant: -16),
           
            
            logOutButton.topAnchor.constraint(equalTo: logInButton.bottomAnchor, constant: 16),
            logOutButton.heightAnchor.constraint(equalToConstant: 50),
            logOutButton.leadingAnchor.constraint(equalTo: logInView.leadingAnchor, constant: 16),
            logInButton.trailingAnchor.constraint(equalTo: logInView.trailingAnchor, constant: -16),
        ])
        
    }
    
    
    @objc func logInButtonTapped() {
        guard let login = loginTextField.text, !login.isEmpty,
              let password = passwordTextField.text, !password.isEmpty else {
            showAlert(message: "Введите логин и пароль")
            return
        }
        
        if authManager.login(login: login, password: password) {
            proceedToMainScreen()
        } else {
            showAlert(message: "Неверный логин или пароль")
        }
    }
    
    
    @objc func logOutButtonTapped() {

        authManager.logout()

    }
    
    private func proceedToMainScreen() {
        
        delegate?.loginDidSucceed()
    }
    
    private func showAlert(message: String) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "ОК", style: .default))
        present(alert, animated: true)
    }
}
