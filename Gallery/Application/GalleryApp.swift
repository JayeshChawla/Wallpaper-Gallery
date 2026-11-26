//
//  GalleryApp.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

@main
struct GalleryApp: App {
    
    init() {
        ImageCacheConfigurator.configure()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .onOpenURL { url in
                    GoogleSignInManager.shared.handle(url)
                }
        }
    }
}
