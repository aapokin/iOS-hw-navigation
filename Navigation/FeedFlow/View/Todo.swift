//
//  Todo.swift
//  Navigation
//
//  Created by Artem Apokin on 25.09.2025.
//

import Foundation

struct Todo: Decodable {
    
    var userId: Int
    var id: Int
    var title: String
    var completed: Bool
    
}


let todoUrl: String = "https://jsonplaceholder.typicode.com/todos/3"

