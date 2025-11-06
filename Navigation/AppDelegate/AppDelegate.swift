//
//  AppDelegate.swift
//  Navigation
//
//  Created by Artem Apokin on 12.05.2025.
//

import UIKit

import FirebaseCore
import FirebaseAuth

import UserNotifications

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        
        FirebaseApp.configure()
        
     //  UNUserNotificationCenter.current().delegate = self
        
        LocalNotificationsService.shared.requestNotificationPermissions()
        
        Task {
            if await LocalNotificationsService.shared.checkNotificationPermissions() {
                LocalNotificationsService.shared.removeAllNotifications()
          //      LocalNotificationsService.shared.addWeeklyNotification()
                LocalNotificationsService.shared.addInstantNotification(date: Date.now.addingTimeInterval(5))
                print("Установлены еженедельные уведомления")
            }
        }
  
        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        
        do {
            try Auth.auth().signOut()
        } catch {
            print(error.localizedDescription)
        }
    }


}

//extension AppDelegate: UNUserNotificationCenterDelegate {
//
//    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification) async -> UNNotificationPresentationOptions {
//        // Отрабатывает когда открыто приложение и прилетает уведомление
//        
//        return [.badge, .banner]
//        
//    }
//    
//    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse) async {
//        // Отрабатывает когда пользователь нажимает на кнопку
//        
//        if response.actionIdentifier == LocalNotificationsService.updateAction {
//            print("Нажали на кнопку")
//        }
//    }
//}
