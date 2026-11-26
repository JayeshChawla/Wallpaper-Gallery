# Gallery

A SwiftUI gallery app: sign in with Google, browse a paginated list of wallpapers, and keep viewing them offline.

## Features

- **Sign in with Google**, with session restore on the next launch (online or offline)
- **Image gallery** in a 2-column grid with **pagination** (loads more on scroll) and **pull to refresh**
- **Offline support**: the photo list is stored in **Core Data** and images in a disk cache, so everything already loaded stays viewable without internet
- **Offline banner** that appears when the connection drops and clears on its own when it comes back, resuming pagination
- **Profile screen** with the Google name, email and photo, and **logout** with confirmation
- Loading, empty, error and offline states; light and dark mode

## Requirements

- **iOS 18.0+**, **iPhone only** (portrait)
- Swift Package Manager (dependencies resolve automatically when the project is opened)

## Getting started

1. Clone the repository and open `Gallery.xcodeproj`.
2. Wait for Swift Package Manager to finish resolving the packages.
3. Choose an iPhone simulator and run (⌘R).

No extra setup is needed: the Google OAuth **Client ID** and its **URL scheme** are already in `Gallery/Info.plist`. Google sign-in works with any Google account.

> If you change the bundle identifier (`com.company.Gallery`), create your own iOS OAuth client in the Google Cloud Console and replace `GIDClientID` and the URL scheme in `Info.plist`.

**Testing offline:** load a few pages, then turn off the network (Airplane mode on a device, or the Mac's Wi-Fi for the simulator) and relaunch the app. A real device reports network changes most reliably.

## Third-party libraries

Added with **Swift Package Manager**:

| Library | Version | Used for |
|---|---|---|
| [GoogleSignIn-iOS](https://github.com/google/GoogleSignIn-iOS) | 10.1.0 (up to next major) | Google sign-in, secure session storage in the Keychain, and session restore |
| [Kingfisher](https://github.com/onevcat/Kingfisher) | 8.16.0 (up to next major) | Downloading and caching images (memory and disk); the disk cache is what makes images available offline |

Everything else uses Apple frameworks: SwiftUI, Observation, Core Data, Network (`NWPathMonitor`) and URLSession.

## Image source

Images come from the free [Lorem Picsum](https://picsum.photos) API (no API key needed):

- List: `GET https://picsum.photos/v2/list?page={page}&limit=30`
- Grid thumbnails and the full-screen preview are requested as resized versions (`/id/{id}/{width}/{height}`) that keep each photo's aspect ratio, instead of downloading the full-resolution originals.

## Architecture

**MVVM** with SwiftUI and the Observation framework (`@Observable`).

- **Views** only render state and forward user actions.
- **ViewModels** (`AppViewModel`, `LoginViewModel`, `GalleryViewModel`) hold screen state and logic.
- **Services and managers** handle authentication, networking, storage and connectivity, so ViewModels never talk to SDKs directly.

### App flow

```
Splash ──(saved Google session in Keychain?)──► Gallery ──► Photo preview
   │                                               └──────► Profile ──(logout)──► Login
   └──(no session)──► Login ──(Google sign-in)──► Gallery
```

`AppViewModel` decides the route. On launch it only checks for a saved session locally (no network), so the app opens straight into the Gallery even when offline; the Google session is then refreshed in the background.

### Offline strategy

| Data | Stored in | Notes |
|---|---|---|
| Photo list (id, author, size, URLs, order) | **Core Data** (`PhotoEntity`) | Shown immediately on launch; each new page is saved; pull to refresh replaces the saved list |
| Images | **Kingfisher disk cache** | Set to never expire, with a 500 MB size limit (`ImageCacheConfigurator`) |
| User profile (name, email, photo URL) | **UserDefaults** | Lets the Profile and toolbar avatar work offline; no tokens are stored here |
| Google tokens | **Keychain** | Managed by the GoogleSignIn SDK |

`NetworkMonitor` is the single source of truth for connectivity. It combines `NWPathMonitor`, the outcome of real requests, and a lightweight server check while offline, so the banner doesn't flicker and recovers automatically.

Logging out clears the Google session and saved profile; the cached photos are kept on the device.

### Design patterns

- **MVVM** for every screen
- **Singleton** for shared managers (`GoogleSignInManager`, `CoreDataManager`, `NetworkMonitor`, `UserDefaultsManager`, `ApiClient`)
- **Protocol-based dependency injection** for authentication (`AuthServiceProtocol`), so it can be replaced with a mock
- **Environment injection** of `AppViewModel` to share the session across screens
- **Reusable components** (`LoaderView`, `StateMessageView`, `RemoteImageView`, `ProfileAvatarView`)
- **Centralised constants**: strings in `AppStrings`, image names in `AppImages`, colors in the asset catalog, and a `private enum Constants` in each file instead of magic numbers

### Project structure

```
Gallery/
├── Application/        App entry, root routing (RootView, AppViewModel, AppRoute)
├── Database/           Core Data model, PhotoEntity, CoreDataManager
├── GlobalComps/        Reusable views (loader, state message, remote image, avatar)
├── Network/            ApiClient
├── Screens/
│   ├── Splash/
│   ├── Login/          Screen, ViewModel, AuthUser model, components
│   ├── Gallery/        Screen, ViewModel, Photo model, grid cell, offline banner
│   ├── PhotoPreview/   Full-screen zoomable preview
│   └── Profile/        Profile and logout
├── Services/
│   ├── Auth/           GoogleSignInManager, AuthServiceProtocol, AuthError
│   ├── Network/        NetworkMonitor
│   └── Storage/        UserDefaultsManager
├── Utilities/          Constants, endpoints, extensions, image cache setup
└── Assets.xcassets     Colors (light and dark) and images
```
