//
//  AuthManager.swift
//  Navigation
//
//  Created by Artem Apokin on 21.10.2025.
//

import Foundation
import RealmSwift

class AuthManager {
    private let realm = try! Realm()
    
    // Попытка автоматического входа
    func autoLogin() -> LogginInUser? {
        return realm.objects(LogginInUser.self).filter("isLoggedIn == true").first
    }
    
    // Авторизация с логином и паролем
    func login(login: String, password: String) -> Bool {
        if let user = realm.object(ofType: LogginInUser.self, forPrimaryKey: login) {
            if user.password == password {
                try! realm.write {
                    // Сбросить статус у всех пользователей
                    let loggedInUsers = realm.objects(LogginInUser.self).filter("isLoggedIn == true")
                    for u in loggedInUsers {
                        u.isLoggedIn = false
                    }
                    // Установить статус для текущего пользователя
                    user.isLoggedIn = true
                }
                return true
            }
            return false
        } else {
            // Если пользователь не найден, создать нового и авторизовать
            let newUser = LogginInUser()
            newUser.login = login
            newUser.password = password
            newUser.isLoggedIn = true
            
            try! realm.write {
                // Сбросить статус у всех пользователей
                let loggedInUsers = realm.objects(LogginInUser.self).filter("isLoggedIn == true")
                for u in loggedInUsers {
                    u.isLoggedIn = false
                }
                realm.add(newUser)
            }
            return true
        }
    }
    
    // Выход из аккаунта
    func logout() {
        try! realm.write {
            let loggedInUsers = realm.objects(LogginInUser.self).filter("isLoggedIn == true")
            for u in loggedInUsers {
                u.isLoggedIn = false
            }
        }
    }
    

}
