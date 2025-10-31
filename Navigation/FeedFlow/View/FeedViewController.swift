//
//  FeedViewController.swift
//  Navigation
//
//  Created by Artem Apokin on 13.05.2025.
//

import UIKit
import StorageService

class FeedViewController: UIViewController {
    
    private let indicator = UIActivityIndicatorView(style: .medium)
    
    var viewModel: FeedViewModel? {
        willSet {
            guard let viewModel = viewModel else { return }
            if viewModel.isBruteForceActive {
                guessTextField.backgroundColor = .yellow
            } else {
                guessTextField.backgroundColor = .green
                guessTextField.isSecureTextEntry = false
            }
            
        }
    }
    
    // создаём кнопку показа постов
    let showPostButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Показать пост", for: .normal)
        button.tintColor = .white
        button.backgroundColor = .black
        
        return button
    }()
    
    
    private lazy var buttonOne = CustomButton(title: "Первая кнопка")
    private lazy var buttonTwo = CustomButton(title: "Вторая кнопка")
    
    
    private lazy var guessTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Введите пароль"
        textField.borderStyle = .roundedRect
        textField.backgroundColor = .white
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        textField.rightView = indicator
        textField.rightViewMode = .always
    
        return textField
    }()
    
    
    private lazy var checkGuessButton = CustomButton(title: "Проверить") { [weak self] in
        
        guard let self = self else { return }
        
        let guess = self.guessTextField.text ?? ""
        let isCorrect = self.viewModel!.check(word: guess)
        
        self.resultLabel.text = isCorrect ? "Верно!" : "Неверно!"
        self.resultLabel.textColor = isCorrect ? .systemGreen : .systemRed
        
        UIView.animate(withDuration: 0.3) {
            
            self.resultLabel.alpha = 1
            
        }
    }
    
    
    private lazy var bruteForceButton = CustomButton(title: "Подобрать пароль")
    
    private let resultLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textAlignment = .center
        label.alpha = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private lazy var stackView: UIStackView = { [unowned self] in let stackView = UIStackView()
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.clipsToBounds = true
        
        stackView.axis = .vertical
        stackView.distribution = .equalSpacing
        
        stackView.alignment = .center
        stackView.spacing = 10
        
        stackView.addArrangedSubview(buttonOne)
        stackView.addArrangedSubview(buttonTwo)
        stackView.addArrangedSubview(guessTextField)
        stackView.addArrangedSubview(checkGuessButton)
        stackView.addArrangedSubview(bruteForceButton)
        
        stackView.addArrangedSubview(resultLabel)
        
        return stackView
        
    }()
    
    
    init(viewModel: FeedViewModel) {
            self.viewModel = viewModel
            super.init(nibName: nil, bundle: nil)
        }
        
        required init?(coder aDecoder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }
    
    
//    init(viewModel: FeedViewModel) {
//        super.init(nibName: nil, bundle: nil)
//        self.viewModel = viewModel
//        
//    }
//    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Лента"
        view.backgroundColor = .systemGray3
        
        view.addSubview(stackView)
        
        buttonOne.addTarget(self, action: #selector(buttonTapped(sender:)), for: .touchUpInside)
        buttonTwo.addTarget(self, action: #selector(buttonTapped(sender:)), for: .touchUpInside)
        
        
        guessTextField.addTarget(self, action: #selector(guessTextFieldChanged), for: .editingChanged)
        bruteForceButton.addTarget(self, action: #selector(bruteForceButtonTapped), for: .touchUpInside)
        
        
        setupConstraints()
        
    }
    
    private func setupConstraints() {
        
        let safeAreaGuide = view.safeAreaLayoutGuide
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: safeAreaGuide.topAnchor),
            stackView.leadingAnchor.constraint(equalTo: safeAreaGuide.leadingAnchor),
            stackView.bottomAnchor.constraint(equalTo: safeAreaGuide.bottomAnchor),
            stackView.trailingAnchor.constraint(equalTo: safeAreaGuide.trailingAnchor),
            
            guessTextField.heightAnchor.constraint(equalToConstant: 30),
            checkGuessButton.heightAnchor.constraint(equalToConstant: 30),
            resultLabel.heightAnchor.constraint(equalToConstant: 30)
            
        ])
    }
    
    @objc func buttonTapped(sender: UIButton) {
        
        viewModel!.onDetail?()
        
//        let postViewModel: PostViewViewModel = PostViewViewModel(sourceTitle: sender.titleLabel?.text ?? "")
//        
//        let postViewController  = PostViewController(viewModel: postViewModel)
//        postViewController.viewModel = postViewModel
//        
//        // показываю пост втюконтроллер с помошью навигационного контроллера
//        self.navigationController?.pushViewController(postViewController, animated: true)
        
    }
    
    @objc func bruteForceButtonTapped(sender: UIButton) {
        viewModel?.isBruteForceActive = true
        indicator.startAnimating()
        guessTextField.text = ""
        
        
        switch viewModel?.generateRandomPassword(length: 4) {
        case .success(let password): DispatchQueue.global().async {
            let password = self.viewModel?.bruteForce(passwordToUnlock:  password)
            DispatchQueue.main.async {
                // UI
                self.guessTextField.text = password
                self.guessTextField.backgroundColor = .white
                self.indicator.stopAnimating()
            }
        }
        case .failure(let error):
            print("Ошибка подбора пароля: \(error.localizedDescription)")
        case .none: print("непонятно что")
        }
        
        
//        DispatchQueue.global().async {
//            let password = self.viewModel?.bruteForce(passwordToUnlock:  self.viewModel!.generateRandomPassword(length: 4))
//            DispatchQueue.main.async {
//                // UI
//                self.guessTextField.text = password
//                self.guessTextField.backgroundColor = .white
//                self.indicator.stopAnimating()
//            }
//        }
        
        
//        let postViewModel: PostViewViewModel = PostViewViewModel(sourceTitle: sender.titleLabel?.text ?? "")
//
//        let postViewController  = PostViewController(viewModel: postViewModel)
//        postViewController.viewModel = postViewModel
//
//        // показываю пост втюконтроллер с помошью навигационного контроллера
//        self.navigationController?.pushViewController(postViewController, animated: true)
        
    }
    
    @objc func guessTextFieldChanged() {
        
            resultLabel.alpha = 0
        
    }
    
    
}
