//
//  GoogleLoginButton.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct GoogleLoginButton: View {
    var isDisabled = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Constants.contentSpacing) {
                googleMark
                Text(AppStrings.Login.signInWithGoogle)
            }
            .font(.system(size: Constants.titleSize, weight: .semibold))
            .foregroundStyle(Color(.textPrimary))
            .frame(maxWidth: .infinity)
            .frame(height: Constants.height)
            .background(Color(.cardBackground), in: shape)
            .overlay {
                shape.strokeBorder(Color(.borderSubtle), lineWidth: Constants.borderWidth)
            }
            .contentShape(shape)
        }
        .buttonStyle(.plain)
        .disabled(isDisabled)
        .opacity(isDisabled ? Constants.disabledOpacity : Constants.enabledOpacity)
    }

    private var googleMark: some View {
        Text(Constants.markLetter)
            .font(.system(size: Constants.markLetterSize, weight: .bold))
            .frame(width: Constants.markSize, height: Constants.markSize)
            .overlay {
                Circle().strokeBorder(Color(.textPrimary), lineWidth: Constants.markBorderWidth)
            }
            .accessibilityHidden(true)
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: Constants.cornerRadius, style: .continuous)
    }
}

private enum Constants {
    static let height: CGFloat = 54
    static let cornerRadius: CGFloat = 14
    static let borderWidth: CGFloat = 1
    static let contentSpacing: CGFloat = 12
    static let titleSize: CGFloat = 17
    static let markLetter = "G"
    static let markSize: CGFloat = 26
    static let markLetterSize: CGFloat = 14
    static let markBorderWidth: CGFloat = 1.5
    static let enabledOpacity: Double = 1
    static let disabledOpacity: Double = 0.6
}

#Preview {
    VStack(spacing: 16) {
        GoogleLoginButton {}
        GoogleLoginButton(isDisabled: true) {}
    }
    .padding()
    .background(Color(.appBackground))
}
