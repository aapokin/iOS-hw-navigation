//
//  HTTPError.swift
//  Navigation
//
//  Created by Artem Apokin on 26.09.2025.
//

enum HTTPError: Error {
    
    case wrongURL
    case noData
    case error(Error)
    case wrongAnswerCode
    
}
