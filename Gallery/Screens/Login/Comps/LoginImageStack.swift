//
//  LoginImageStack.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct LoginImageStack: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    
    @State private var isSpread = false

    var body: some View {
        ZStack {
            sideCard(.left)
            
            sideCard(.right)
            
            centerCard
        }
        .frame(maxWidth: .infinity)
        .frame(height: Constants.stackHeight)
        .onAppear { spread() }
        .onDisappear { isSpread = false }
    }

    private var centerCard: some View {
        photo(
            AppImages.loginCenter,
            width: Constants.centerWidth,
            height: Constants.centerHeight,
            cornerRadius: Constants.centerCornerRadius
        )
        .overlay {
            RoundedRectangle(cornerRadius: Constants.centerCornerRadius)
                .strokeBorder(Color(.cardBackground), lineWidth: Constants.centerBorderWidth)
        }
        .shadow(color: .black.opacity(Constants.centerShadowOpacity), radius: Constants.centerShadowRadius, y: Constants.centerShadowY)
        .scaleEffect(isSpread ? Constants.fullScale : Constants.collapsedCenterScale)
        .offset(y: Constants.centerYOffset)
    }

    private func sideCard(_ side: Side) -> some View {
        photo(
            side.imageName,
            width: Constants.sideWidth,
            height: Constants.sideHeight,
            cornerRadius: Constants.sideCornerRadius
        )
        .shadow(color: .black.opacity(Constants.sideShadowOpacity), radius: Constants.sideShadowRadius, y: Constants.sideShadowY)
        .scaleEffect(isSpread ? Constants.fullScale : Constants.collapsedSideScale)
        .rotationEffect(.degrees(isSpread ? side.angle : .zero))
        .offset(x: isSpread ? side.xOffset : .zero, y: side.yOffset)
    }

    private func photo(_ name: String, width: CGFloat, height: CGFloat, cornerRadius: CGFloat) -> some View {
        Image(name)
            .resizable()
            .scaledToFill()
            .frame(width: width, height: height)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }

    private func spread() {
        guard !isSpread else { return }

        guard !reduceMotion else {
            isSpread = true
            return
        }

        withAnimation(.spring(response: Constants.springResponse, dampingFraction: Constants.springDamping).delay(Constants.spreadDelay)) {
            isSpread = true
        }
    }
}

private enum Side {
    case left
    case right

    var imageName: String {
        switch self {
        case .left: AppImages.loginLeft
        case .right: AppImages.loginRight
        }
    }

    var angle: Double {
        switch self {
        case .left: Constants.leftAngle
        case .right: Constants.rightAngle
        }
    }

    var xOffset: CGFloat {
        switch self {
        case .left: -Constants.sideXOffset
        case .right: Constants.sideXOffset
        }
    }

    var yOffset: CGFloat {
        switch self {
        case .left: Constants.leftYOffset
        case .right: Constants.rightYOffset
        }
    }
}

private enum Constants {
    static let stackHeight: CGFloat = 320

    static let centerWidth: CGFloat = 180
    static let centerHeight: CGFloat = 250
    static let centerCornerRadius: CGFloat = 20
    static let centerBorderWidth: CGFloat = 4
    static let centerYOffset: CGFloat = -25
    static let centerShadowOpacity: Double = 0.18
    static let centerShadowRadius: CGFloat = 16
    static let centerShadowY: CGFloat = 12

    
    static let sideWidth: CGFloat = 170
    static let sideHeight: CGFloat = 220
    static let sideCornerRadius: CGFloat = 18
    static let sideXOffset: CGFloat = 86
    static let leftYOffset: CGFloat = 10
    static let rightYOffset: CGFloat = 0
    static let leftAngle: Double = -7
    static let rightAngle: Double = 6
    static let sideShadowOpacity: Double = 0.14
    static let sideShadowRadius: CGFloat = 12
    static let sideShadowY: CGFloat = 10

    static let fullScale: CGFloat = 1
    static let collapsedCenterScale: CGFloat = 0.96
    static let collapsedSideScale: CGFloat = 0.9
    static let springResponse: Double = 0.7
    static let springDamping: Double = 0.72
    static let spreadDelay: Double = 0.2
}

#Preview {
    LoginImageStack()
        .padding()
        .background(Color(.appBackground))
}
