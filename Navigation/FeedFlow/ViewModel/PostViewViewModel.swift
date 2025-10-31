//
//  PostViewViewModel.swift
//  Navigation
//
//  Created by Artem Apokin on 27.08.2025.
//
import Foundation

class PostViewViewModel {
    
    private var sourceTitle: String?
    
    var title: String {
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
        
        guard let sourceTitle = sourceTitle else {
            return "Пост из неоткуда \(dateFormatter.string(from: Date()))"
        }
        
        return "Пост \(sourceTitle), \(dateFormatter.string(from: Date()))"
        
    }
    
    
    init (sourceTitle: String) {
        self.sourceTitle = sourceTitle
        
    }
    
    func setSource(_ title: String?) {
        self.sourceTitle = title
    }
    
    
}
