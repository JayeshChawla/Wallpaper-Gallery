//
//  LoaderView.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct LoaderView: View {
    var text: String? = nil
    var size: CGFloat = Constants.defaultSize

    @State private var isRotating = false
    
    private var lineWidth: CGFloat {
        size * Constants.lineWidthRatio
    }

    private var spinAnimation: Animation {
        .linear(duration: Constants.rotationDuration).repeatForever(autoreverses: false)
    }

    var body: some View {
        VStack(spacing: Constants.textSpacing) {
            spinner
            
            if let text {
                Text(text)
                    .font(.system(size: Constants.textSize))
                    .foregroundStyle(Color(.textSecondary))
            }
        }
        .onAppear { isRotating = true }
        .onDisappear { isRotating = false }
    }

    private var spinner: some View {
        ZStack {
            Circle()
                .stroke(Color(.loaderTrack), lineWidth: lineWidth)
            
            Circle()
                .trim(from: .zero, to: Constants.arcLength)
                .stroke(Color.accentColor, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(isRotating ? Constants.fullTurn : .zero))
                .animation(isRotating ? spinAnimation : nil, value: isRotating)
        }
        .frame(width: size, height: size)
    }
}

private enum Constants {
    static let defaultSize: CGFloat = 28
    static let lineWidthRatio: CGFloat = 0.11
    static let arcLength: CGFloat = 0.25
    static let fullTurn: Double = 360
    static let rotationDuration: Double = 0.9
    static let textSpacing: CGFloat = 12
    static let textSize: CGFloat = 13
}

#Preview {
    VStack(spacing: 40) {
        LoaderView()
        
        LoaderView(text: "Loading more…")
    }
}
