//
//  FeedViewViewModel.swift
//  Navigation
//
//  Created by Artem Apokin on 20.08.2025.
//

import Foundation
import StorageService


protocol FeedViewModelProtocol {
    
    func check(word: String) -> Bool
    var onDetail: Action? { get set }
    
}



final class FeedViewModel:FeedViewModelProtocol {
    
    
    var isBruteForceActive: Bool = false
    private let secretWord = "123"
    
    var onDetail: Action?
    
    func check(word: String) -> Bool {
        return word.lowercased() == secretWord.lowercased()
    }
    
    func bruteForce(passwordToUnlock: String) -> String {
        isBruteForceActive = true
        let ALLOWED_CHARACTERS:   [String] = String().printable.map { String($0) }

        var password: String = ""
        while password != passwordToUnlock {
            password = generateBruteForce(password, fromArray: ALLOWED_CHARACTERS)

        }
        
        return password
    }
    
    func generateRandomPassword(length: Int) -> Result<String, PasswordErr> {
        let ALLOWED_CHARACTERS:   [String] = String().printable.map { String($0) }
        var password: String = ""
        
        guard length > 0 else {
            return .failure(.invalidSize)
        }
        
        for _ in 0..<length {
            password.append(characterAt(index: Int.random(in: 0..<ALLOWED_CHARACTERS.count), ALLOWED_CHARACTERS))
        }
        
        return .success(password)
    }
    
    
    func _generateRandomPassword(length: Int) -> String {
        let ALLOWED_CHARACTERS:   [String] = String().printable.map { String($0) }
        var password: String = ""
        for _ in 0..<length {
            password.append(characterAt(index: Int.random(in: 0..<ALLOWED_CHARACTERS.count), ALLOWED_CHARACTERS))
        }
        
        return password
    }
    
    private func indexOf(character: Character, _ array: [String]) -> Int {
        return array.firstIndex(of: String(character))!
    }

    private func characterAt(index: Int, _ array: [String]) -> Character {
        return index < array.count ? Character(array[index])
                                   : Character("")
    }

    private func generateBruteForce(_ string: String, fromArray array: [String]) -> String {
        var str: String = string

        if str.count <= 0 {
            str.append(characterAt(index: 0, array))
        }
        else {
            str.replace(at: str.count - 1,
                        with: characterAt(index: (indexOf(character: str.last!, array) + 1) % array.count, array))

            if indexOf(character: str.last!, array) == 0 {
                str = String(generateBruteForce(String(str.dropLast()), fromArray: array)) + String(str.last!)
            }
        }
        return str
    }
    
}



extension String {
    var digits:      String { return "0123456789" }
    var lowercase:   String { return "abcdefghijklmnopqrstuvwxyz" }
    var uppercase:   String { return "ABCDEFGHIJKLMNOPQRSTUVWXYZ" }
    var punctuation: String { return "!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~" }
    var letters:     String { return lowercase + uppercase }
    var printable:   String { return digits + letters + punctuation }



    mutating func replace(at index: Int, with character: Character) {
        var stringArray = Array(self)
        stringArray[index] = character
        self = String(stringArray)
    }
}


