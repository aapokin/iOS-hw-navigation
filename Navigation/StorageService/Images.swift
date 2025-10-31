//
//  Images.swift
//  Navigation
//
//  Created by Artem Apokin on 19.06.2025.
//

import Foundation


// описание структуры картинок

public struct Images {
    
    public var image: String
    public var description: String
    
    public init(image: String, description: String) {
        self.image = image
        self.description = description
    }
    
}


extension Images {
    
    public static func make() -> [Images] {
        
        (0...19).map { Images(image: "gal\($0 + 1)", description: "\($0 + 1)") }
        
}
    
    public static func takeAFewRandomImages(count: Int) -> [Images]
    {
        let images = Images.make()
        var fewImages: [Images] = []
        
        for _ in 0..<count {
            fewImages.append(images[Int.random(in: 0..<images.count)])
        }
        
        return fewImages
    }
    
    public static func takeAFewFirstImages(count: Int) -> [Images]
    {
        let images = Images.make()
        var fewImages: [Images] = []
        
        for i in 0..<count {
            fewImages.append(images[i])
        }
        
        return fewImages
    }
    
    
    public static func takeARandomImage() -> Images
    {
        
        let images = Images.make()
        return images.randomElement()!
        
    }
}
