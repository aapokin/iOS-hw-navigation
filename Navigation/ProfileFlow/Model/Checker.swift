//
//  Checker.swift
//  Navigation
//
//  Created by Artem Apokin on 04.08.2025.
//

import FirebaseAuth


protocol CheckerServiceProtocol {
    
    func checkCredentials(email: String, password: String, completion: @escaping (Result<Bool,Error>) -> Void)
    
    func signUp(email: String, password: String, completion: @escaping (Result<String, Error>) -> Void)
    
}


class CheckerService: CheckerServiceProtocol {
    
    func checkCredentials(email: String, password: String, completion: @escaping (Result<Bool, any Error>) -> Void) {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(.failure(error   ))
            } else {
                completion(.success(true))
            }
        }
    }
    
    func signUp(email: String, password: String, completion: @escaping (Result<String, any Error>) -> Void) {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(.failure(error))
            } else {
                completion(.success(email))
            }
        }
    }
    
}



// реализация паттерна СИНГЛТОН
class Checker {
    
    private let login: String = "temko" 
    private let password: String = "123"
    private var countOfAttempts: Int = LoginManager.shared.maxPasswordAttempts
    
   // private let checkService: CheckerServiceProtocol = CheckerService()
    
    // инстанс шаред для обращения к синглтону
    static let shared = Checker()
    
    // интерфес доступа: проверяет 
    func check(login: String, password: String) throws {
        
        guard login != "" else {
            throw AuthError.emptyLogin
        }
        
        guard password != "" else {
            throw AuthError.emptyPassword
        }
        
        
        guard login == self.login else {
            throw AuthError.unknownLogin
        }
        
        guard password == self.password else {
            countOfAttempts -= 1
            if countOfAttempts <= 0 {
                    throw AuthError.countOfAttemptsExceeded
                }
            throw AuthError.wrongPassword
        }
        
        resetCountOfAttempts()
        
    }
    
    func resetCountOfAttempts() {
        countOfAttempts = LoginManager.shared.maxPasswordAttempts
    }
    
    // Приватный инициализатор
    private init() {}
    
}


