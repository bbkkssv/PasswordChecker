//
//  PasswordViewModel.swift
//  PasswordCheckerCohort10
//
//  Created by Robert Vinson on 7/30/26.
//

import Foundation
import Combine


class PasswordViewModel: ObservableObject {

    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    @Published var strength: PasswordStrength = .invalid

    var passwordsMatch: Bool {
        !confirmPassword.isEmpty && password == confirmPassword
    }

    //Challenge #1
    // Create a function that sets the value of "strength" base on the length of "password"
    // The value depends on how long the password is
    // EX: password == 0 then it is invalid
    func checkStrength() {
        switch password.count {
        case 0...2:
            strength = .invalid
        case 3...5:
            strength = .weak
        case 6...8:
            strength = .medium
        default:
            strength = meetsStrongCriteria(password) ? .strong : .medium
        }
    }

    // Challenge #2
    // Create a function that ONLY works inside this class
    // This function will test if there is a number inside my password
    // The return value for the function is a boolean
    // Lets use this function to make sure our password uses at least one number for my strong option

    // HOMEWORK:
    // Question 1: What is a regex
    // Question 2: how can i use regex in swift
    // Task 1: Make sure the password uses a regex that contains
    //          - 9 CHARACTERS
    //          - 1 Special character
    //          - 1 UpperCase
    //          - 2 numbers -> cant be consecutive

    // A regex (regular expression) is a pattern — like a rulebook — that describes what a piece of
    // text must look like. For example, "[A-Z]" is a pattern that matches any uppercase letter.
    // In Swift you use it by calling String.range(of: pattern, options: .regularExpression).
    // If it returns a non-nil range, the pattern was found inside the string.
    //
    // Interpretation of "2 non-consecutive digits": the password must contain at least 2 digit
    // characters, AND no two digit characters appear directly next to each other in the string.
    // Example: "Ab!1a2" qualifies (1 and 2 separated by 'a'); "Ab!12c" does not (1 and 2 adjacent).
    private func meetsStrongCriteria(_ password: String) -> Bool {
        guard password.count >= 9 else { return false }

        // [A-Z] matches any single uppercase letter
        let hasUppercase = password.range(of: "[A-Z]", options: .regularExpression) != nil

        // [^a-zA-Z0-9] matches any character that is NOT a letter or digit (i.e. a special char)
        let hasSpecial = password.range(of: "[^a-zA-Z0-9]", options: .regularExpression) != nil

        // Must have at least 2 digits total
        let digitCount = password.filter { $0.isNumber }.count

        // \d\d matches two digits that are directly next to each other
        let hasConsecutiveDigits = password.range(of: "\\d\\d", options: .regularExpression) != nil

        let hasTwoNonAdjacentDigits = digitCount >= 2 && !hasConsecutiveDigits

        return hasUppercase && hasSpecial && hasTwoNonAdjacentDigits
    }
}
