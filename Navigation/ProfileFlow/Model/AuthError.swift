//
//  AuthError.swift
//  Navigation
//
//  Created by Artem Apokin on 15.09.2025.
//

// домен ошибок

enum AuthError: Error {
    
    case emptyLogin
    case emptyPassword
    case unknownLogin
    case wrongPassword
    case countOfAttemptsExceeded
    
    
}
