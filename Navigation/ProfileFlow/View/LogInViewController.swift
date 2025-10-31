//
//  LogInViewController.swift
//  Navigation
//
//  Created by Artem Apokin on 04.06.2025.
//

import UIKit
import FirebaseAuth


class LogInViewController: UIViewController, UITextFieldDelegate {
    
    private var lockTimer: Timer?
    private var loginAttemptCount: Int = LoginManager.shared.maxPasswordAttempts
    private var remainingLockTime: Int = LoginManager.shared.lockoutDelaySeconds
    
    
    // экземпляр делегата проверки логина и пароля
    private var loginDelegate: LoginViewControllerDelegate?
    
    
    private var isKeyboardVisible = false
    
    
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
    
    private lazy var signUpButton: UIButton = {
        let button = UIButton(type: .custom)
        button.backgroundColor = .systemBackground
        button.setTitle("Загистрироваться", for: .normal)
        button.setTitleColor(.systemBlue, for: .normal)
        button.layer.cornerRadius = 10
        button.clipsToBounds = true
        button.layer.borderColor = UIColor.systemBlue.cgColor
        button.layer.borderWidth = 1
        button.isHidden = true
        
        button.addTarget(self, action: #selector(signUpButtonTapped), for: .touchUpInside)
        
        button.translatesAutoresizingMaskIntoConstraints = false
        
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
        
        view.addArrangedSubview(emailTextField)
        view.addArrangedSubview(separatorView)
        view.addArrangedSubview(passwordTextField)
        
        return view
    }()
    
    private lazy var emailTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Email or phone"
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.textColor = .black
        textField.backgroundColor = .systemGray6
        textField.autocapitalizationType = .none
        
        textField.borderStyle = .none
        
        textField.keyboardType = UIKeyboardType.default
        textField.autocorrectionType = .no
        textField.clearButtonMode = .whileEditing
        textField.contentVerticalAlignment = .center
        textField.delegate = self
        
        textField.setLeftPaddingPoints(10)
        
        textField.addTarget(self, action: #selector(emailTextChanged), for: .editingChanged)
        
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
        
        textField.keyboardType = UIKeyboardType.default
        textField.autocorrectionType = .no
        textField.clearButtonMode = .whileEditing
        textField.contentVerticalAlignment = .center
        
        textField.setLeftPaddingPoints(10)
        
        textField.delegate = self
        
        textField.addTarget(self, action: #selector(passwordTextChanged), for: .editingChanged)
        
        return textField
        
    }()
    
    private let userService: UserService
    
    // внедрение зависимости сервиса предоставления пользователя и протокола
    init(userService: UserService, loginDelegate: LoginViewControllerDelegate) {
        
        self.userService = userService
        
        
        
        super.init(nibName: nil, bundle: nil)
        // назначение делегата
        
        let checkerService = CheckerService()
        let inspector = LoginInspector(service: checkerService)
        self.loginDelegate = inspector
        
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        
        addViews()
        viewSetup()
        
        emailTextField.becomeFirstResponder()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        
        setupKeyboardObservers()
        
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        
        removeKeyboardObservers()
        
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
        
        view.addSubview(scrollView)
        scrollView.addSubview(logInView)
        logInView.addSubview(logoView)
        
        logInView.addSubview(logInStackView)
        
        
        logInView.addSubview(logInButton)
        logInView.addSubview(signUpButton)
        setupButtonBackgrounds(for: logInButton)
        
    }
    
    private func viewSetup() {
        
        let safeAreaGuide = view.safeAreaLayoutGuide
        
        NSLayoutConstraint.activate([
            
            
            scrollView.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: safeAreaGuide.trailingAnchor),
            scrollView.topAnchor.constraint(equalTo: safeAreaGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: safeAreaGuide.bottomAnchor),
            
            logInView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            logInView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            logInView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            logInView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            logInView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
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
           
            
            signUpButton.topAnchor.constraint(equalTo: logInButton.bottomAnchor, constant: 16),
            signUpButton.heightAnchor.constraint(equalToConstant: 50),
            signUpButton.leadingAnchor.constraint(equalTo: logInView.leadingAnchor, constant: 16),
            signUpButton.trailingAnchor.constraint(equalTo: logInView.trailingAnchor, constant: -16),
            signUpButton.bottomAnchor.constraint(equalTo: logInView.bottomAnchor),
            
        ])
        
    }
    
    
    
    private func setupKeyboardObservers() {
        
        let notificationCenter = NotificationCenter.default
        
        notificationCenter.addObserver(self,
                                       selector: #selector(self.willShowKeyboard(_:)),
                                       name: UIResponder.keyboardWillShowNotification,
                                       object: nil)
        
        notificationCenter.addObserver(self,
                                       selector: #selector(self.willHideKeyboard(_:)),
                                       name: UIResponder.keyboardWillHideNotification,
                                       object: nil)
        
    }
    
    
    private func removeKeyboardObservers() {
        let notificationCenter = NotificationCenter.default
        notificationCenter.removeObserver(self)
    }
    
    
    // Действия
    
    @objc func willShowKeyboard(_ notification: NSNotification) {
        if !isKeyboardVisible {
            
            let keyboardHeight = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue.height
            scrollView.contentInset.bottom += keyboardHeight ?? 0.0
            isKeyboardVisible = true
        }
        
    }
    
    @objc func willHideKeyboard(_ notification: NSNotification) {
        scrollView.contentInset.bottom = 0.0
        isKeyboardVisible = false
    }
    
    
    @objc func emailTextChanged() {
        
        //       login = emailTextField.text ?? ""
        
    }
    
    @objc func passwordTextChanged() {
        
        //       password = passwordTextField.text ?? ""
        
    }
    
    @objc func logInButtonTapped() {
        
        guard let email = emailTextField.text,
              !email.isEmpty,
              let password = passwordTextField.text,
              !password.isEmpty
        else {
            return
        }
        
        loginDelegate?.checkCredentials(email: email, password: password) { [weak self] result in
            switch result {
                
            case .success(_):
                self?.goToProfile(withLogin: email)
                
            case .failure(let error):
                
                self?.loginDelegate?.signUp(email: email, password: password) { [weak self] result in
                    switch result {
                    case .success(_):
                        self?.goToProfile(withLogin: email)
                        
                    case .failure(let error):
                        self?.showAlert(for: error)
                        print(error.localizedDescription)
                    }
                    
                    
                    //  self?.showAlert(for: error)
                    print(error.localizedDescription)
                }
            }
            
        }
    }
    
    @objc func signUpButtonTapped() {
        
        guard let email = emailTextField.text,
              !email.isEmpty,
              let password = passwordTextField.text,
              !password.isEmpty
        else {
            return
        }
        
        self.loginDelegate?.signUp(email: email, password: password) { [weak self] result in
            switch result {
            case .success(_):
                self?.goToProfile(withLogin: email)
                
            case .failure(let error):
                self?.showAlert(for: error)
                print(error.localizedDescription)
            }
        }
        
        /*
        loginDelegate?.checkCredentials(email: email, password: password) { [weak self] result in
            switch result {
            case .success(_):
                
                self?.goToProfile(withLogin: email)
                
            case .failure(_):
                
                self?.loginDelegate?.signUp(email: email, password: password) { [weak self] result in
                    switch result {
                    case .success(_):
                        self?.goToProfile(withLogin: email)
                        
                    case .failure(let error):
                        self?.showAlert(for: error)
                        print(error.localizedDescription)
                    }
                }
            }
        } */
    }
    
    private func logInButtonTitleUpdate() {
        if lockTimer != nil {
            logInButton.setTitle("Заблокировано (\(remainingLockTime) сек.)", for: .normal)
        }
        else {

            logInButton.setTitle("Войти", for: .normal)
            
        }
    }

    @objc func lockTimerUpdate() {
        
        remainingLockTime -= 1
        
        if remainingLockTime <= 0 {
            lockTimer?.invalidate()
            lockTimer = nil
            logInButton.isEnabled = true
            remainingLockTime = LoginManager.shared.lockoutDelaySeconds
            
        }
        
        logInButtonTitleUpdate()
  
    }
    
    // Вспомогательная функция для отображения предупреждения
    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Внимание", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    private func showAlert(for error: Error) {
        let alert = UIAlertController(title: "Ошибка", message: formatFirebaseError(error), preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "ОК", style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
    func formatFirebaseError(_ error: Error) -> String {
            if let firebaseError = error as? NSError {
                switch AuthErrorCode(rawValue: firebaseError.code) {
                case .invalidEmail:
                    return "Электронная почта введена неверно."
                case .invalidCredential:
                    return "Неправильный адрес или пароль"
                case .userDisabled:
                    return "Пользователь заблокирован."
                case .wrongPassword:
                    return "Вы ввели неправильный пароль."
                case .networkError:
                    return "Нет подключения к сети."
                case .tooManyRequests:
                    return "Слишком много запросов, попробуйте позже."
                case .userNotFound:
                    return "Пользователь с таким адресом электронной почты не найден."
                default:
                    break
                }
            }
            return error.localizedDescription
    }
}

extension LogInViewController {
    
    func textFieldShouldReturn(
        _ textField: UITextField
    ) -> Bool {
        textField.resignFirstResponder()
        
        return true
    }
}


extension LogInViewController {
    
    func goToProfile(withLogin email: String) {
        
        guard let user = userService.logUser(forEmail: email)
        else {
            print("Пользователь не найден")
            return
        }
        
        let profileViewController = ProfileViewController()
        profileViewController.user = user
        navigationController?.pushViewController(profileViewController, animated: true)
        isLoggedIn = true
        emailTextField.text = nil
        loginAttemptCount = LoginManager.shared.maxPasswordAttempts
        
    }
    
    func checkByThrow(_ login: String, _ password: String) {
        
        guard let delegate = loginDelegate else {
            return
        }
        
        
        delegate.checkCredentials(email: login, password: password) { [weak self] result in
            switch result {
                
            case .success(_):
                self?.goToProfile(withLogin: login)
                
            case .failure(let error):
                let err = error as NSError
                //            print(err.code)
                //            print(AuthErrorCode.invalidCredential.rawValue)
                switch err.code {
                case AuthErrorCode.invalidCredential.rawValue:
                    print("Неверный адрес почты или пароль")
                default:
                    print(error.localizedDescription)
                }
                
                print(error.localizedDescription)
            }
            
            /*
             do {
             
             try delegate.check(login: login, password: password)
             
             
             goToProfile(withLogin: login)
             
             } catch let authError as AuthError {
             let errText: String
             switch authError {
             case .emptyLogin:
             errText = "Логин не может быть пустым"
             case .emptyPassword:
             errText = "Пароль не может быть пустым"
             case .unknownLogin:
             errText = "Неизвестный логин"
             case .wrongPassword:
             errText = "Неверный пароль"
             case .countOfAttemptsExceeded:
             errText = "Превышено количество попыток входа"
             startBlockLoginButtonTimer()
             
             
             }
             
             showAlert(message: errText)
             
             
             } catch {
             
             assert(false, "Неизвестная ошибка \(error)")
             
             }
             */
            
        }
        
        func startBlockLoginButtonTimer() {
            lockTimer = Timer.scheduledTimer(
                timeInterval: 1,
                target: self,
                selector: #selector(lockTimerUpdate),
                userInfo: nil,
                repeats: true
            )
            
            logInButton.isEnabled = false
            Checker.shared.resetCountOfAttempts()
        }
        
    }
}
