//
//  PasswordCheckerCohort10Tests.swift
//  PasswordCheckerCohort10Tests
//
//  Created by Robert Vinson on 7/30/26.
//

import XCTest

@testable import PasswordCheckerCohort10

final class PasswordCheckerCohort10Tests: XCTestCase {

    private var sut: PasswordViewModel!

    override func setUp() {
        super.setUp()
        sut = PasswordViewModel()
    }

    override func tearDown() {
        sut = nil
        super.tearDown()
    }

    // MARK: TESTING AREA

    // This function passes if the password when "Empty" returns invalid
    // EX: "" == .invalid
    func testEmptyPassword() {

        // Arrange(create)
        let emptyPassword: String = ""

        // Act(Do, test, run, execute)
        sut.password = emptyPassword
        sut.checkStrength()

        // Assert(check if it passed)
        XCTAssertEqual(sut.strength, .invalid)
    }

    // "abc" is 3 characters — falls in the 3...5 range → weak
    func testWeakPassword() {

        // Arrange
        let weakPassword: String = "abc"

        // Act
        sut.password = weakPassword
        sut.checkStrength()

        // Assert
        XCTAssertEqual(sut.strength, .weak)
    }

    // "Password1" is 9 chars with uppercase and a digit but no special character → medium
    func testMediumPassword() {

        // Arrange
        let mediumPassword: String = "Password1"

        // Act
        sut.password = mediumPassword
        sut.checkStrength()

        // Assert
        XCTAssertEqual(sut.strength, .medium)
    }

    // "Password1!2" meets all strong criteria:
    //  - 11 characters (≥ 9)
    //  - uppercase: P
    //  - special character: !
    //  - two non-adjacent digits: 1 and 2 are separated by !
    func testStrongPassword() {

        // Arrange
        let strongPassword: String = "Password1!2"

        // Act
        sut.password = strongPassword
        sut.checkStrength()

        // Assert
        XCTAssertEqual(sut.strength, .strong)
    }
}
