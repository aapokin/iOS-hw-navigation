//
//  LoginFactory.swift
//  Navigation
//
//  Created by Artem Apokin on 07.08.2025.
//


protocol LoginFactory {
    func makeLoginInspector() -> LoginViewControllerDelegate
}

struct MyLoginFactory: LoginFactory {
    func makeLoginInspector() -> LoginViewControllerDelegate {
        return LoginInspector(service: CheckerService())
    }
}

