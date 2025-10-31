//
//  FeedViewModelTests.swift
//  FeedViewModelTests
//
//  Created by Artem Apokin on 30.10.2025.
//

import XCTest
@testable import Navigation

final class FeedViewModelTests: XCTestCase {
    
    var viewModel: FeedViewModel!
    
    override func setUp() {
        super.setUp()
        viewModel = FeedViewModel()
    }
    
    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }
    
    // Тест 1: Проверка метода check(word:)
    func testCheckWord() {
        XCTAssertTrue(viewModel.check(word: "123"), "Метод check должен вернуть true для паролья только из цифр")
        XCTAssertTrue(viewModel.check(word: "123".uppercased()), "Метод check должен быть нечувствителен к регистру")
        XCTAssertFalse(viewModel.check(word: "wrong"), "Метод check должен вернуть false для раполя содержащего буквы")
    }
    
    // Тест 2: Проверка генерации случайного пароля
    func testGenerateRandomPassword() {
        // Проверка успешного результата с длиной > 0
        let length = 4
        let result = viewModel.generateRandomPassword(length: length)
        switch result {
        case .success(let password):
            XCTAssertEqual(password.count, length, "Сгенерированный пароль должен иметь правильную длину")
        case .failure:
            XCTFail("Генерация пароля с корректной длиной не должна проваливаться")
        }
        
        // Проверка ошибки при длине <= 0
        let invalidResult = viewModel.generateRandomPassword(length: 0)
        switch invalidResult {
        case .success:
            XCTFail("Генерация пароля с длиной 0 должна возвращать ошибку")
        case .failure(let error):
            XCTAssertEqual(error, .invalidSize, "Ошибка должна быть .invalidSize при длине 0")
        }
    }
    
    // Тест 3: Проверка bruteForce метода
    func testBruteForceUnlocksPassword() {
        let passwordToUnlock = "abc"
        XCTAssertFalse(viewModel.isBruteForceActive, "isBruteForceActive должен быть false до запуска bruteForce")
        
        let unlockedPassword = viewModel.bruteForce(passwordToUnlock: passwordToUnlock)
        
        XCTAssertTrue(viewModel.isBruteForceActive, "isBruteForceActive должен быть true после запуска bruteForce")
        XCTAssertEqual(unlockedPassword, passwordToUnlock, "bruteForce должен вернуть правильный пароль")
    }
}
