//
//  LoginInspector.swift
//  Navigation
//
//  Created by Artem Apokin on 06.08.2025.
//

import FirebaseAuth

// класс делегата проверки логина и пароля, раелизация протокола делегата
class LoginInspector: LoginViewControllerDelegate, CheckerServiceProtocol {
    
    private let service: CheckerServiceProtocol
    
    init(service: CheckerServiceProtocol) {
        self.service = service
    }
    
    func checkCredentials(email: String, password: String, completion: @escaping (Result<Bool, any Error>) -> Void) {
        
        service.checkCredentials(email: email, password: password, completion: completion)
    }
    
    func signUp(email: String, password: String, completion: @escaping (Result<String, any Error>) -> Void) {
        
        service.signUp(email: email, password: password, completion: completion)
        
    }
    

 

    // реализает метод чек из синглтона чекера
    func check(login: String, password: String) throws {
        
        try Checker.shared.check(login: login, password: password)
        
    }

    
}
