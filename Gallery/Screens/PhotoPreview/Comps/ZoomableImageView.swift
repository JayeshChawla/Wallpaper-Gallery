//
//  ZoomableImageView.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct ZoomableImageView: View {
    let url: URL?
    let placeholderURL: URL?
    @Binding var isZoomed: Bool

    @State private var scale = Constants.minScale
    @State private var lastScale = Constants.minScale
    @State private var offset = CGSize.zero
    @State private var lastOffset = CGSize.zero

    var body: some View {
        RemoteImageView(
            url: url,
            contentMode: .fit,
            placeholderURL: placeholderURL,
            fadesIn: false
        )
        .scaleEffect(scale)
        .offset(offset)
        .gesture(magnifyGesture)
        .simultaneousGesture(panGesture, including: scale > Constants.minScale ? .all : .subviews)
        .onTapGesture(count: Constants.doubleTapCount, perform: toggleZoom)
        .onChange(of: scale) { _, newScale in
            isZoomed = newScale > Constants.minScale
        }
    }

    private var magnifyGesture: some Gesture {
        MagnifyGesture()
            .onChanged { value in
                let newScale = lastScale * value.magnification
                scale = min(max(newScale, Constants.minPinchScale), Constants.maxScale)
            }
            .onEnded { _ in
                withAnimation(.spring(duration: Constants.springDuration)) {
                    if scale <= Constants.minScale {
                        resetZoom()
                    } else {
                        lastScale = scale
                    }
                }
            }
    }

    private var panGesture: some Gesture {
        DragGesture()
            .onChanged { value in
                offset = CGSize(
                    width: lastOffset.width + value.translation.width,
                    height: lastOffset.height + value.translation.height
                )
            }
            .onEnded { _ in
                lastOffset = offset
            }
    }

    private func toggleZoom() {
        withAnimation(.spring(duration: Constants.springDuration)) {
            if scale > Constants.minScale {
                resetZoom()
            } else {
                scale = Constants.doubleTapScale
                lastScale = Constants.doubleTapScale
            }
        }
    }

    private func resetZoom() {
        scale = Constants.minScale
        lastScale = Constants.minScale
        offset = .zero
        lastOffset = .zero
    }
}

private enum Constants {
    static let minScale: CGFloat = 1
    static let minPinchScale: CGFloat = 0.8
    static let maxScale: CGFloat = 4
    static let doubleTapScale: CGFloat = 2.5
    static let doubleTapCount = 2
    static let springDuration: Double = 0.3
}
