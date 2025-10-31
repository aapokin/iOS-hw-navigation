//
//  LoginManager.swift
//  Navigation
//
//  Created by Artem Apokin on 09.09.2025.
//


class LoginManager {
    
    // Синглтон экземпляр класса
    static let shared = LoginManager()
    
    private init() {}
    
    // Константа: максимальное число попыток ввода пароля
    let maxPasswordAttempts = 3

    // Константа: задержка блокировки после превышения числа попыток (в секундах)
    let lockoutDelaySeconds = 15
    
}
