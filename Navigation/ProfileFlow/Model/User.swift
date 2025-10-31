//
//  User.swift
//  Navigation
//
//  Created by Artem Apokin on 31.07.2025.
//

import UIKit
import RealmSwift


// Протокол сервиса:  функция отдеёт экземплр класса Пользователя, если лоин на входе соотвествует содержащемуся в сервисе логину класса
protocol UserService {
    
    // текущий пользователь
    var currentUser: User {get set}
    
}

// реализация  функции возвращения пользователя (по умолчанию)
extension UserService {
    
    func logUser(forLogin login: String) -> User? {
        return login == currentUser.login ? currentUser : nil
        
    }
    
    func logUser(forEmail email: String) -> User? {
        // Пока так, чтобы работало
        return currentUser
        
    }
    
}

// описание класса поддерживающего протокол
class CurrentUserService: UserService {
    
    var currentUser: User
    
    init(user: User) {
        self.currentUser = user
    }
    
}


// описание класса пользователя
class User {

    let login: String
    let fullName: String
    let email: String
    var status: String
    
    let avatar: UIImage
        
    init(login: String, fullName: String, email: String, status: String, avatar: UIImage) {
        self.login = login
        self.fullName = fullName
        self.email = email
        self.status = status
        self.avatar = avatar
    }
}


class LogginInUser: Object {
    @Persisted dynamic var login: String = ""
    @Persisted dynamic var password: String = ""
    @Persisted dynamic var isLoggedIn: Bool = false
    
    override static func primaryKey() -> String? {
        return "login"
    }
}

// для реализации отладки
final class TestUserService: UserService {
    
    var currentUser = User(
        login: "temko",
        fullName: "Тестовый Пользователь",
        email: "test@email.com",
        status: "Это тестовый статус",
        avatar: UIImage(systemName: "person.fill")!
        
    )

}
