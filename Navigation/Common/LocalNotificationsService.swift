//
//  LocalNotificationsService.swift
//  Navigation
//
//  Created by Artem Apokin on 05.11.2025.
//

import Foundation
import UserNotifications
import UIKit

final class LocalNotificationsService: NSObject {
    
    static let shared = LocalNotificationsService()
    
    private let center = UNUserNotificationCenter.current()
    
    private var updatesCategory = "update"
    static var updateAction = "updateAction"
    
    
    private override init() {
        super.init()
        center.delegate = self
        setCategory()
    }
    
    // Функция запроса авторизации
    func requestNotificationPermissions() {
        
        center.requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if granted {
                print("Уведомления разрешены.")
            } else {
                print("Уведомления запрещены.")
            }
            
            if error != nil {
                print(error?.localizedDescription)
            }
        }
    }
    
    //функция проверки  текущй авторизации
    func checkNotificationPermissions() async -> Bool {
        await center.notificationSettings().authorizationStatus == .authorized
        }
    
    
    func addWeeklyNotification() {
        
        let content = UNMutableNotificationContent()
        content.title = "Есть новости!"
        content.body = "Посмотрите последние обновления"
        content.sound = UNNotificationSound.default
        content.categoryIdentifier = updatesCategory
        
        var dateComponents = DateComponents()
        dateComponents.hour = 19
        dateComponents.minute = 00
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
        
        center.add(request)
    }
    
    func addInstantNotification(date: Date) {
        
        
        if date < Date.now {
            return
        }
        
        let content = UNMutableNotificationContent()
        content.title = "\(date) секунд!"
        content.body = "Это много или мало?"
        content.sound = UNNotificationSound.default
        content.categoryIdentifier = updatesCategory
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: date.timeIntervalSinceNow, repeats: false)
        
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
        
        center.add(request)
    }
    
    
    func removeAllNotifications() {
        center.removeAllPendingNotificationRequests()
        center.removeAllDeliveredNotifications()
    }
    
    func setBadgeValue(_ value: Int) {
        if #available(iOS 16.0, *) {
            center.setBadgeCount(value)
        } else {
            // Fallback on earlier versions
        }
    }
    
    private func setCategory() {
        
        let action = UNNotificationAction(identifier: Self.updateAction, title: "Нажми на кнопку", options: [])
        let category = UNNotificationCategory(identifier: updatesCategory, actions: [action], intentIdentifiers: [])
        center.setNotificationCategories([category])
        
    }
    
    
    
}


// Ппрописываем имя для наблюдателя, чтобы статус разрешения на авторизацию определялся верно при изменении его без закрытия приложения

extension NSNotification {
    static var sceneDidBeconeActive: NSNotification.Name {
        NSNotification.Name("sceneDidBecomeActive")
    }
}



extension LocalNotificationsService: UNUserNotificationCenterDelegate {

    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification) async -> UNNotificationPresentationOptions {
        // Отрабатывает когда открыто приложение и прилетает уведомление
        
        return [.badge, .banner]
        
    }
    
    func userNotificationCenter(
           _ center: UNUserNotificationCenter,
           didReceive response: UNNotificationResponse,
           withCompletionHandler completionHandler: @escaping () -> Void
       ) {
           if response.actionIdentifier == Self.updateAction {
               DispatchQueue.main.async {
                   // Получаем корневой контроллер окна
                   if let rootVC = UIApplication.shared.windows.first(where: { $0.isKeyWindow })?.rootViewController {
                       // Создаём алерт
                       let alert = UIAlertController(
                        title: "Уведомление",
                        message: "Вы нажали кнопку в уведомлении!",
                        preferredStyle: .alert
                       )
                       alert.addAction(UIAlertAction(title: "Ой!", style: .default))
                       
                       // Показываем алерт
                       rootVC.present(alert, animated: true)
                   }
               }
           }
           
           completionHandler()
       }
    

    
}
