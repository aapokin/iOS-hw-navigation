//
//  TestTesta.swift
//  FeedViewModelTests
//
//  Created by Artem Apokin on 31.10.2025.
//

import XCTest

import XCTest

// Пример тестируемого класса
class MathOperations {
    func add(_ a: Int, _ b: Int) -> Int {
        return a + b
    }
}

// Тестовый класс
class MathOperationsTests: XCTestCase {
    
    var mathOperations: MathOperations!
    
    override func setUp() {
        super.setUp()
        mathOperations = MathOperations()
    }
    
    override func tearDown() {
        mathOperations = nil
        super.tearDown()
    }
    
    func testAddFunction() {
        // Arrange
        let a = 3
        let b = 5
        
        // Act
        let result = mathOperations.add(a, b)
        
        // Assert
        XCTAssertEqual(result, 8, "Функция add должна корректно складывать два числа")
    }
}
