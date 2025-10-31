//
//  Secure.swift
//  Navigation
//
//  Created by Artem Apokin on 21.10.2025.
//

import UIKit

class Key {
    
    let newKey: [UInt8] = []
    
    let key = "djhkhk4jhkjdhkjh!HJkhkjdhkjhk!!!jkhkdhkdjhkhkj!kwssd"
    
    func codeKey(key: String) -> [UInt8] {
        var array = [UInt8]()
        for byte in key.data(using: .utf8)! {
            array.append(byte)
        }
        print(array)
        return array
    }
    
    func decodeKey(key: [UInt8]) -> String {
        let string = String(data: Data(key), encoding: .utf8)!
        return string
    }
    
    
    
}
