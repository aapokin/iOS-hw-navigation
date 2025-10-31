//
//  Post.swift
//  Navigation
//
//  Created by Artem Apokin on 14.05.2025.
//

import Foundation
import CryptoKit

// описание структуры поста

public struct Post {
    
    public var author: String
    public var description: String
    public var image: String
    public var likes: Int
    public var views: Int
    
    public var id: String {
        // Формируем строку из всех свойств
        let combinedString = "\(author)|\(description)|\(image)"
        // Преобразуем строку в данные
        let data = Data(combinedString.utf8)
        // Вычисляем SHA256 хеш
        let hash = SHA256.hash(data: data)
        // Преобразуем хеш в шестнадцатеричную строку
        return hash.compactMap { String(format: "%02x", $0) }.joined()
    }
    
    public init(author: String,
                description: String,
                image: String,
                likes: Int,
                views: Int) {
        self.author = author
        self.description = description
        self.image = image
        self.likes = likes
        self.views = views
    }
    
    
    
}


extension Post {
    
    public static func make() -> [Post] {
        [
        Post(author: "ВанЁк - лучший из кросавчегов и первый из крутышей, потому что гладиолус - и снова в Бой",
             description: "Привет! Это моя первая публикация.",
             image: "image1",
             likes: 10,
             views: 50),
        
        Post(author: "Жанна Рупе",
             description: "Сегодня была отличная прогулка! Мы вышли прогуляться вечером, тёплый ветер ласково касался лица, наполняя лёгкими свежестью и ароматом цветов. Улица была тихой, слышались лишь шаги да шелест листьев над головой. Сердце наполнялось спокойствием и радостью от простых мгновений, прожитых рядом с любимым человеком. Каждый миг казался особенным, будто весь мир замер вокруг, оставляя нам возможность насладиться тишиной и уютом летней ночи.",
             image: "image2",
             likes: 8,
             views: 75),
        
        Post(author: "Владимир Росси",
             description: "Новый пейзаж нарисован!",
             image: "image3",
             likes: 15,
             views: 120),
        
        Post(author: "ху из Alice",
             description: "Погружение в мир фэнтези... «Зазеркалье», путешествие сквозь волшебство и приключения — вот ключевые элементы, объединяющие двух знаменитых героинь детской литературы: Алису Льюиса Кэрролла и Алису Селезнёву Кирилла Булычёва. Несмотря на разницу эпох и культур, обе девушки стали символами приключений, открытий и внутренней силы. Давайте попробуем разобраться, почему истории о приключениях маленьких девочек остаются такими близкими сердцу читателей разных поколений.",
             image: "image4",
             likes: 20,
             views: 150)
    ]
}
}
