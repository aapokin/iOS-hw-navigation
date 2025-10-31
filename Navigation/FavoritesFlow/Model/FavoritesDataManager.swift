//
//  FavoritesDataManager.swift
//  Navigation
//
//  Created by Artem Apokin on 24.10.2025.
//

import Foundation
import CoreData

final class FavoritesDataManager {
    
    static let shared = FavoritesDataManager()
    
    private init() {}
    
    private lazy var persistentContainer: NSPersistentContainer = {
        
        let container = NSPersistentContainer(name: "Favorites")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container

    }()
    
    // Фоновый контекст для записи и удаления
//    private var backgroundContext: NSManagedObjectContext {
//        return persistentContainer.newBackgroundContext()
//    }
    
    func fetchPosts() -> [FPost] {
        
        let request = FPost.fetchRequest()
        return (try? persistentContainer.viewContext.fetch(request)) ?? []
        
    }
    
    func savePost(text: String, author: String, image: Data, id: String) {
        
//        backgroundContext.perform {
//                    
//                    let fpost = FPost(context: self.backgroundContext)
//                    fpost.text = text
//                    fpost.author = author
//                    fpost.image = image
//                    fpost.id = id
//                    
//                    do {
//                        try self.backgroundContext.save()
//                    } catch {
//                        print("Ошибка сохранения поста в backgroundContext: \(error)")
//                    }
//                }
        
        let fpost = FPost(context: persistentContainer.viewContext)
        fpost.text = text
        fpost.author = author
        fpost.image = image
        fpost.id = id
        
        try? persistentContainer.viewContext.save()
        
    }
    
    func deletePost(_ post: FPost) {
        
//        let postInContext = self.backgroundContext.object(with: post.objectID)
//            self.backgroundContext.delete(postInContext)
//            do {
//                try self.backgroundContext.save()
//            } catch {
//                print("Ошибка удаления поста в backgroundContext: \(error)")
//            }
        
        
                let context = post.managedObjectContext
                context?.delete(post)
                try? context?.save()
        
    }
    
    func deletePost(withId id: String) {
        if let postToDelete = fetchPosts().first(where: { $0.id == id }) {
            deletePost(postToDelete)
        }
    }
    
    func checkFavoringPost(id: String) -> Bool {
        let fetchRequest: NSFetchRequest<FPost> = FPost.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", id)
        fetchRequest.fetchLimit = 1
        
        if let result = try? persistentContainer.viewContext.fetch(fetchRequest) {
            return !result.isEmpty
        }
        return false
    }
        

 
    
}
