//
//  PasswordView.swift
//  PasswordCheckerCohort10
//
//  Created by Robert Vinson on 7/30/26.
//

import SwiftUI
import Combine

struct PasswordView: View {

    // THIS IS AN INSTANCE OF MY VIEWMODEL
    // var viewModel:PasswordViewModel = PasswordViewModel()
    @StateObject private var viewModel: PasswordViewModel = PasswordViewModel()
    @State private var showInvalidAlert = false

    var body: some View {
        VStack(spacing: 16) {
            Text("Password Strength Checker")
                .font(.title)
                .fontWeight(.bold)

            SecureField("Enter your password...", text: $viewModel.password)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
                .onChange(of: viewModel.password) {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        viewModel.checkStrength()
                    }
                }

            SecureField("Confirm your password...", text: $viewModel.confirmPassword)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)

            if !viewModel.confirmPassword.isEmpty && !viewModel.passwordsMatch {
                Text("Passwords do not match")
                    .foregroundStyle(.red)
                    .font(.caption)
                    .transition(.opacity)
            }

            Text(viewModel.strength.rawValue)
                .font(.headline)
                .foregroundStyle(strengthColor)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(strengthColor.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 8))

            Button("Check Password") {
                if viewModel.strength == .invalid {
                    showInvalidAlert = true
                }
            }
            .buttonStyle(.borderedProminent)
            .padding(.top, 8)
        }
        .padding()
        .animation(.easeInOut(duration: 0.3), value: viewModel.strength)
        .alert("Invalid Password", isPresented: $showInvalidAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Password is too short. Please enter at least 3 characters.")
        }
    }

    private var strengthColor: Color {
        switch viewModel.strength {
        case .invalid: return .red
        case .weak:    return .orange
        case .medium:  return .yellow
        case .strong:  return .green
        }
    }
}

// HOMEWORK:
// Task 1: Add a confirm password
//  - Both passwords must be the same
//  - Add styling and animtions for each enum values
//      EX: invalid -> Color.red and Alert

#Preview {
    PasswordView()
}
