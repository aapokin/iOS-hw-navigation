//
//  LoginViewControllerDelegate.swift
//  Navigation
//
//  Created by Artem Apokin on 07.08.2025.
//


// протокол для организации делегата проверки соотвествия логина и раполья
protocol LoginViewControllerDelegate {
    
    func checkCredentials(email: String, password: String, completion: @escaping (Result<Bool, Error>) -> Void)
    
    func signUp(email: String, password: String, completion: @escaping (Result<String, Error>) -> Void)
    
    func check(login: String, password: String) throws
        
}
