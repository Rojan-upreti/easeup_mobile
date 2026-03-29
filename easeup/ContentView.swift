//
//  ContentView.swift
//  easeup
//
//  Created by Rojan Upreti on 3/28/26.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedMode: AuthMode = .login
    @State private var fullName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var loginFlowStep: LoginFlowStep?

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.98, green: 0.95, blue: 0.90),
                    Color(red: 0.95, green: 0.91, blue: 0.84)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 28) {
                heroSection
                authCard
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 32)
        }
        .fullScreenCover(item: $loginFlowStep) { step in
            LoginFlowView(step: step) {
                handleLoginFlowAdvance()
            }
        }
    }

    private var heroSection: some View {
        VStack(spacing: 14) {
            Text("EaseUp")
                .font(.system(size: 42, weight: .bold, design: .serif))
                .foregroundStyle(Color(red: 0.26, green: 0.19, blue: 0.13))

            Text("Simplify your daily flow with a calm, focused space to log in, sign up, and get moving.")
                .font(.system(size: 17, weight: .medium, design: .rounded))
                .foregroundStyle(Color(red: 0.41, green: 0.33, blue: 0.27))
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .padding(.horizontal, 12)
        }
    }

    private var authCard: some View {
        VStack(alignment: .leading, spacing: 20) {
            Picker("Auth Mode", selection: $selectedMode) {
                ForEach(AuthMode.allCases) { mode in
                    Text(mode.title).tag(mode)
                }
            }
            .pickerStyle(.segmented)

            VStack(spacing: 14) {
                if selectedMode == .signup {
                    authField(
                        title: "Full Name",
                        text: $fullName,
                        prompt: "Enter your full name",
                        systemImage: "person"
                    )
                }

                authField(
                    title: "Email",
                    text: $email,
                    prompt: "Enter your email",
                    systemImage: "envelope"
                )
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)

                secureAuthField(
                    title: "Password",
                    text: $password,
                    prompt: "Enter your password",
                    systemImage: "lock"
                )

                if selectedMode == .signup {
                    secureAuthField(
                        title: "Confirm Password",
                        text: $confirmPassword,
                        prompt: "Confirm your password",
                        systemImage: "checkmark.shield"
                    )
                }
            }

            Button(action: handlePrimaryAction) {
                Text(selectedMode.primaryButtonTitle)
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color(red: 0.43, green: 0.30, blue: 0.20))
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            }
            .buttonStyle(.plain)

            HStack {
                Rectangle()
                    .fill(Color(red: 0.83, green: 0.77, blue: 0.69))
                    .frame(height: 1)

                Text("or")
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundStyle(Color(red: 0.52, green: 0.43, blue: 0.35))

                Rectangle()
                    .fill(Color(red: 0.83, green: 0.77, blue: 0.69))
                    .frame(height: 1)
            }

            Button(action: {}) {
                HStack(spacing: 12) {
                    Image(systemName: "globe")
                        .font(.system(size: 18, weight: .semibold))
                    Text("Sign in with Google")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(Color.white.opacity(0.82))
                .foregroundStyle(Color(red: 0.26, green: 0.19, blue: 0.13))
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(Color(red: 0.87, green: 0.80, blue: 0.73), lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            }
            .buttonStyle(.plain)

            Text(selectedMode.footerText)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(Color(red: 0.52, green: 0.43, blue: 0.35))
                .frame(maxWidth: .infinity, alignment: .center)
        }
        .padding(24)
        .background(.white.opacity(0.62))
        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .stroke(Color.white.opacity(0.55), lineWidth: 1.2)
        )
        .shadow(color: Color.black.opacity(0.08), radius: 24, x: 0, y: 12)
    }

    private func authField(
        title: String,
        text: Binding<String>,
        prompt: String,
        systemImage: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundStyle(Color(red: 0.34, green: 0.26, blue: 0.20))

            HStack(spacing: 10) {
                Image(systemName: systemImage)
                    .foregroundStyle(Color(red: 0.56, green: 0.43, blue: 0.29))

                TextField(prompt, text: text)
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundStyle(Color(red: 0.24, green: 0.18, blue: 0.12))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 15)
            .background(Color(red: 0.99, green: 0.97, blue: 0.94))
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }

    private func secureAuthField(
        title: String,
        text: Binding<String>,
        prompt: String,
        systemImage: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundStyle(Color(red: 0.34, green: 0.26, blue: 0.20))

            HStack(spacing: 10) {
                Image(systemName: systemImage)
                    .foregroundStyle(Color(red: 0.56, green: 0.43, blue: 0.29))

                SecureField(prompt, text: text)
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundStyle(Color(red: 0.24, green: 0.18, blue: 0.12))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 15)
            .background(Color(red: 0.99, green: 0.97, blue: 0.94))
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }

    private func handlePrimaryAction() {
        if selectedMode == .login {
            loginFlowStep = .healthAccess
        }
    }

    private func handleLoginFlowAdvance() {
        switch loginFlowStep {
        case .healthAccess:
            loginFlowStep = .thankYou
        case .thankYou:
            loginFlowStep = nil
        case .none:
            break
        }
    }
}

private struct LoginFlowView: View {
    let step: LoginFlowStep
    let action: () -> Void
    @State private var isShowingApprovalAlert = false
    @State private var areAllAccessesApproved = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.97, green: 0.94, blue: 0.88),
                    Color(red: 0.94, green: 0.89, blue: 0.82)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 28) {
                Spacer()

                Image(systemName: step.symbolName)
                    .font(.system(size: 42, weight: .medium))
                    .foregroundStyle(Color(red: 0.43, green: 0.30, blue: 0.20))
                    .frame(width: 90, height: 90)
                    .background(Color.white.opacity(0.7))
                    .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))

                VStack(spacing: 12) {
                    Text(step.title)
                        .font(.system(size: 34, weight: .bold, design: .serif))
                        .foregroundStyle(Color(red: 0.25, green: 0.18, blue: 0.12))
                        .multilineTextAlignment(.center)

                    Text(step.message)
                        .font(.system(size: 17, weight: .medium, design: .rounded))
                        .foregroundStyle(Color(red: 0.42, green: 0.33, blue: 0.27))
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                }
                .padding(.horizontal, 18)

                if step == .healthAccess {
                    fakeHealthAccessCard
                } else {
                    thankYouCard
                }

                Button(action: action) {
                    Text(step.buttonTitle)
                        .font(.system(size: 17, weight: .semibold, design: .rounded))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color(red: 0.43, green: 0.30, blue: 0.20))
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
                .buttonStyle(.plain)

                Spacer()
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 36)
        }
        .alert("Access Approved", isPresented: $isShowingApprovalAlert) {
            Button("OK") {
                areAllAccessesApproved = true
            }
        } message: {
            Text("Access approved for Sleep, Activity, and Recovery.")
        }
    }

    private var fakeHealthAccessCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Label("Health Data Access", systemImage: "heart.text.square.fill")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundStyle(Color(red: 0.33, green: 0.23, blue: 0.16))

            Text("EaseUp would like to read your wellness signals so we can personalize your experience and prepare your wellness score.")
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundStyle(Color(red: 0.43, green: 0.35, blue: 0.29))
                .lineSpacing(3)

            VStack(spacing: 10) {
                infoRow(title: "Sleep")
                infoRow(title: "Activity")
                infoRow(title: "Recovery")
            }
        }
        .padding(22)
        .background(.white.opacity(0.68))
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(Color.white.opacity(0.6), lineWidth: 1.2)
        )
        .shadow(color: Color.black.opacity(0.08), radius: 18, x: 0, y: 10)
    }

    private var thankYouCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Label("You're All Set", systemImage: "checkmark.seal.fill")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundStyle(Color(red: 0.33, green: 0.23, blue: 0.16))

            Text("Thank you. Please see it on Website all your Wellness Score.")
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundStyle(Color(red: 0.43, green: 0.35, blue: 0.29))
                .lineSpacing(3)

            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Website")
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundStyle(Color(red: 0.54, green: 0.45, blue: 0.37))
                    Text("usnepalhackathon.onrender.com")
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundStyle(Color(red: 0.27, green: 0.20, blue: 0.14))
                }

                Spacer()

                Image(systemName: "arrow.up.right.square")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(Color(red: 0.43, green: 0.30, blue: 0.20))
            }
            .padding(16)
            .background(Color.white.opacity(0.82))
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
        .padding(22)
        .background(.white.opacity(0.68))
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .stroke(Color.white.opacity(0.6), lineWidth: 1.2)
        )
        .shadow(color: Color.black.opacity(0.08), radius: 18, x: 0, y: 10)
    }

    private func infoRow(title: String) -> some View {
        HStack {
            Text(title)
                .font(.system(size: 15, weight: .semibold, design: .rounded))
                .foregroundStyle(Color(red: 0.29, green: 0.22, blue: 0.16))

            Spacer()

            Button {
                if !areAllAccessesApproved {
                    isShowingApprovalAlert = true
                }
            } label: {
                Text(areAllAccessesApproved ? "Access approved" : "Access requested")
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundStyle(
                        areAllAccessesApproved
                            ? Color(red: 0.23, green: 0.49, blue: 0.31)
                            : Color(red: 0.67, green: 0.43, blue: 0.30)
                    )
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(
                        areAllAccessesApproved
                            ? Color(red: 0.90, green: 0.97, blue: 0.91)
                            : Color(red: 0.98, green: 0.94, blue: 0.90)
                    )
                    .clipShape(Capsule())
            }
            .buttonStyle(.plain)
        }
    }
}

private enum LoginFlowStep: Identifiable {
    case healthAccess
    case thankYou

    var id: String {
        switch self {
        case .healthAccess:
            return "healthAccess"
        case .thankYou:
            return "thankYou"
        }
    }

    var title: String {
        switch self {
        case .healthAccess:
            return "Welcome to EaseUp"
        case .thankYou:
            return "Thank You"
        }
    }

    var message: String {
        switch self {
        case .healthAccess:
            return "Before we continue, we need your permission to prepare a wellness view tailored to your daily health patterns."
        case .thankYou:
            return "Your access has been noted. Please continue on the website to view your wellness score."
        }
    }

    var buttonTitle: String {
        switch self {
        case .healthAccess:
            return "OK"
        case .thankYou:
            return "Done"
        }
    }

    var symbolName: String {
        switch self {
        case .healthAccess:
            return "heart.circle.fill"
        case .thankYou:
            return "sparkles"
        }
    }
}

private enum AuthMode: String, CaseIterable, Identifiable {
    case login
    case signup

    var id: String { rawValue }

    var title: String {
        switch self {
        case .login:
            return "Login"
        case .signup:
            return "Sign Up"
        }
    }

    var primaryButtonTitle: String {
        switch self {
        case .login:
            return "Login to EaseUp"
        case .signup:
            return "Create Your Account"
        }
    }

    var footerText: String {
        switch self {
        case .login:
            return "Welcome back. Pick up where you left off."
        case .signup:
            return "Join EaseUp and start with a smoother routine."
        }
    }
}

#Preview {
    ContentView()
}
