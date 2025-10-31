//
//  InfoViewViewModel.swift
//  Navigation
//
//  Created by Artem Apokin on 25.09.2025.
//

import Foundation

protocol InfoViewViewModelProtocol {
    
    func showTodo(completion: @escaping (Todo?) -> Void) 
    
}

final class InfoViewViewModel: InfoViewViewModelProtocol {
    
    
    private var todo = Todo(userId: 0, id: 0, title: "", completed: false)
    private var planet: Planet?
    var persons: [Person]? = []
    
    func setPersons(persons: [Person]) {
        self.persons = persons
    }
    
    func showTodo(completion: @escaping (Todo?) -> Void) {
        
        parseTodoData {result in
            switch result {
            case .success(let todo):
                print("Получили и распарсили \(todo.title)")
                completion(todo)
            case.failure(let error):
                print("Получили ошибку \(error)")
            }
        }
        
        completion(todo)
        print(todo.title)
        
    }
    
    
    
    
    func parseTodoData(completion: @escaping (Result<Todo, Error>) -> Void){
        
        
        loadData(fromurl: todoUrl) { result in
            switch result {
            case .success(let data):
                do {
                    let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]
                    
                    guard let title = json?["title"] as? String,
                          let userId = json?["userId"] as? Int,
                          let id = json?["id"] as? Int,
                          let completed = json?["completed"] as? Bool
                            
                    else {
                        throw ParsingError.invalidValue
                    }
                    
                    let todo = Todo(userId: userId, id: id, title: title, completed: completed)
                    completion(.success(todo))
                    
                    print("Заголовок: \(todo.title)")
                    
                } catch {
                    completion(.failure(ParsingError.invalidValue))
                    print("Ошибка парсинга: \(error.localizedDescription)")
                    
                }
            case .failure(let error):
                completion(.failure(error))
                print("Ошибка cети: \(error.localizedDescription)")
            }
        }
        
        
    }
    
    
    private func loadData(fromurl: String,  result: ((Result<Data, HTTPError>) -> Void)?) {
        
        let session = URLSession.shared
        
        guard let url = URL(string: fromurl) else {
            result?(.failure(HTTPError.wrongURL))
            return
        }
        
        let task = session.dataTask(with: url) { data, response, error in
            
            if let error = error {
                
                result?(.failure(.error(error)))
                return
                
            }
            
            if let hppturlresponse = response as? HTTPURLResponse, hppturlresponse.statusCode != 200 {
                print("Ошибка, код ответа: \(hppturlresponse.statusCode)")
                result?(.failure(.wrongAnswerCode))
                return
            }
            
            
            guard let data = data else {
                print("Ошибка! Нет данных")
                result?(.failure(.noData))
                return
            }
            
            result?(.success(data))
            
        }
        
        task.resume()
    }
    
    
    
    func parsePlanetData(completion: @escaping (Result<Planet, Error>) -> Void){
        
        loadData(fromurl: planetsUrl) { result in
            switch result {
            case .success(let data):
                do {
                    
                    print(data)
                    
                    let decoder = JSONDecoder()
                    decoder.dateDecodingStrategy = .iso8601
                    
                    do {
                        let planet = try decoder.decode(Planet.self, from: data)
                        
                        completion(.success(planet))
                        
                        
                        
                        print("Планета называется: \(planet.name)")
                        
                    } catch DecodingError.keyNotFound(let key, _) {
                        print("Key '\(key)' not found.")
                    } catch DecodingError.valueNotFound(_, _) {
                        print("Value not found for a required field.")
                    } catch {
                        print(error.localizedDescription)
                    }
                    
                    
                }
            case .failure(let error):
                completion(.failure(error))
                print("Ошибка cети: \(error.localizedDescription)")
            }
        }
        
        
    }
    
    func parsePeopleData(planetResidence: [String]?, completion: @escaping (Result<[Person], Error>) -> Void){
        
        guard let planetResidence = planetResidence else {
            completion(.failure(ParsingError.invalidValue))
            return
        }
        
        let group = DispatchGroup()
        var persons: [Person] = []
        var errors: [Error] = []
        
        for personUrl in planetResidence {
            group.enter()
            loadData(fromurl: personUrl) { result in
                defer { group.leave() }
                switch result {
                case .success(let data):
                    do {
                        let decoder = JSONDecoder()
                        decoder.dateDecodingStrategy = .iso8601
                        
                        let person = try decoder.decode(Person.self, from: data)
                        persons.append(person)
                    } catch {
                        errors.append(error)
                    }
                case .failure(let error):
                    errors.append(error)
                }
            }
        }
        
        group.notify(queue: .main) {
            if !errors.isEmpty {
                completion(.failure(errors.first ?? ParsingError.invalidValue))
            } else {
                completion(.success(persons))
            }
        }
    }
    
    
}
