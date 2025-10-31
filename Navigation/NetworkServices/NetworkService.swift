//
//  NetworkService.swift
//  Navigation
//
//  Created by Artem Apokin on 23.09.2025.
//

import Foundation
import Foundation

// Протокол для абстракции сетевого вызова
protocol NetworkSessionProtocol {
    func data(from url: URL) async throws -> (Data, URLResponse)
    func dataTask(with url: URL, completionHandler: @escaping (Data?, URLResponse?, Error?) -> Void) -> URLSessionDataTask
}

// Расширение для URLSession, чтобы соответствовать протоколу
extension URLSession: NetworkSessionProtocol {}

// Переписанный NetworkService с внедрением зависимости
struct NetworkService {
    
    private let session: NetworkSessionProtocol
    
    init(session: NetworkSessionProtocol = URLSession.shared) {
        self.session = session
    }
    
    // Асинхронный метод с использованием session
    func urlSessionAsync(stringURL: String) async {
        do {
            guard let url = URL(string: stringURL) else { return }
            let (data, response) = try await session.data(from: url)
            if let httpResponse = response as? HTTPURLResponse {
                print("\nDATA: \(String(decoding: data, as: UTF8.self))")
                print("\nRESPONSE STATUS: \(httpResponse.statusCode)")
                print("\nRESPONSE HEADER: \(httpResponse.allHeaderFields)")
            }
        } catch {
            print(error.localizedDescription)
        }
    }
    
    // Метод с completion handler
    func request(for configuration: AppConfiguration) {
        guard let finalURL = URL(string: configuration.rawValue) else { return }
        
        let task = session.dataTask(with: finalURL) { data, response, error in
            if let err = error {
                print("Ошибка загрузки данных:", err.localizedDescription)
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200..<300).contains(httpResponse.statusCode),
                  let receivedData = data else {
                      print("Неверный статус HTTP")
                      return
                  }
            
            do {
                if let jsonObject = try JSONSerialization.jsonObject(with: receivedData, options: []) as? [String: Any] {
                    print("JSON: \(jsonObject)")
                }
            } catch {
                print("Ошибка парсинга JSON:", error.localizedDescription)
            }
        }
        
        task.resume()
    }


//struct NetworkService {
//    
//    
//    static func urlSessionAsync(stringURL: String) async {
//        do {
//            guard let url = URL(string: stringURL) else { return }
//            let (data, response) = try await URLSession.shared.data(from: url)
//            if let httpResponse = response as? HTTPURLResponse {
//                print("\nDATA: \(String(decoding: data, as: UTF8.self))")
//                print("\nRESPONSE STATUS: \(httpResponse.statusCode)")
//                print("\nRESPONSE HEADER: \(httpResponse.allHeaderFields)")
//            }
//        } catch {
//            print(error.localizedDescription)
//        }
//    }
//    
//    static func request(for configuration: AppConfiguration) {
//            
//            guard let finalURL = URL(string: configuration.rawValue) else { return }
//        
//            // Выполняем HTTP-запрос с использованием URLSession
//            let task = URLSession.shared.dataTask(with: finalURL) { data, response, error in
//                if let err = error {
//                    print("Ошибка загрузки данных:", err.localizedDescription)
//                    return
//                }
//                
//                guard let httpResponse = response as? HTTPURLResponse,
//                      (200..<300).contains(httpResponse.statusCode),
//                      let receivedData = data else {
//                          print("Неверный статус HTTP")
//                          return
//                  }
//              
//              do {
//                  // Парсим JSON-данные
//                  if let jsonObject = try JSONSerialization.jsonObject(with: receivedData, options: []) as? [String: Any] {
//                      
//                      print("JSON: \(jsonObject)")
//                      
//                  }
//              } catch {
//                  
//                  print("Ошибка парсинга JSON:", error.localizedDescription)
//                  
//              }
//          }
//          
//          task.resume()
//        
//        }
//    
    
    
}
