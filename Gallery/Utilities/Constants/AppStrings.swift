//
//  AppStrings.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation

enum AppStrings {
    enum Splash {
        static let appName = "Gallery"
        static let tagline = "Wallpapers, even offline"
        static let checkingSignIn = "Checking your sign-in…"
    }

    enum Login {
        static let title = "Your wallpapers, everywhere"
        static let subtitle = "Sign in to browse fresh images. Everything you load stays on your device, so you can view it offline."
        static let signInWithGoogle = "Sign in with Google"
        static let signingIn = "Signing In"
        static let error = "Error"
    }

    enum Gallery {
        static let title = "Gallery"
        static let loadingPhotos = "Loading images…"
        static let loadingMore = "Loading more…"
        static let emptyTitle = "No images yet"
        static let emptyMessage = "Pull down or tap Try again to load images."
        static let errorTitle = "Couldn't load images"
        static let errorMessage = "Check your internet connection and try again."
        static let loadMoreFailed = "Couldn't load more images."
        static let tryAgain = "Try again"
        static let openProfile = "Open profile"
        static let offlineTitle = "You're offline"
        static let offlineMessage = "Showing images saved on this device"
        static let offlineEndOfList = "That's everything saved. Connect to the internet to load more."
        static let offlineEmptyMessage = "Connect to the internet to load your first images. After that, they stay available offline."

        static func imageSize(width: Int, height: Int) -> String {
            "\(width) × \(height)"
        }
    }

    enum Preview {
        static let title = "Photo"

        static func details(size: String, id: String) -> String {
            "\(size) · ID \(id)"
        }
    }

    enum Profile {
        static let title = "Profile"
        static let signedInWith = "Signed in with"
        static let google = "Google"
        static let offlineImages = "Offline images"
        static let savedOnDevice = "Saved on device"
        static let logOut = "Log Out"
        static let logOutAlertTitle = "Log out?"
        static let logOutAlertMessage = "You'll need to sign in with Google again. Your saved images stay on this device."
        static let cancel = "Cancel"

        static func version(_ version: String) -> String {
            "Version \(version)"
        }
    }

    enum Common {
        static let ok = "OK"
    }
}
