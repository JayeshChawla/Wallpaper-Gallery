//
//  GalleryViewModel.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation
import Observation

@Observable
final class GalleryViewModel {
    private(set) var photos: [Photo] = []
    private(set) var isLoading = false
    private(set) var isLoadingMore = false
    private(set) var hasMorePages = true
    private(set) var errorMessage: String?

    var isOffline: Bool {
        !networkMonitor.isConnected
    }

    @ObservationIgnored private var nextPage = Constants.firstPage
    @ObservationIgnored private var visibleLastPhotoID: String?
    @ObservationIgnored private let coreDataManager = CoreDataManager.shared
    @ObservationIgnored private let networkMonitor = NetworkMonitor.shared

    func loadInitialPhotos() async {
        guard photos.isEmpty else { return }

        let savedPhotos = coreDataManager.fetchSavedPhotos()
        guard savedPhotos.isEmpty else {
            photos = savedPhotos
            nextPage = savedPhotos.count / Constants.pageSize + Constants.firstPage
            return
        }

        await getPhotos()
    }

    func loadMorePhotos(currentPhoto: Photo) async {
        guard let lastPhoto = photos.last, lastPhoto.id == currentPhoto.id else { return }
        visibleLastPhotoID = currentPhoto.id

        guard errorMessage == nil else { return }
        await loadNextPage()
    }

    func photoDisappeared(_ photo: Photo) {
        guard visibleLastPhotoID == photo.id else { return }
        visibleLastPhotoID = nil
    }

    func retry() async {
        errorMessage = nil

        guard !photos.isEmpty else {
            await getPhotos()
            return
        }

        isLoadingMore = true
        defer { isLoadingMore = false }

        await getPhotos()
    }

    func refresh() async {
        guard !isLoading else { return }
        nextPage = Constants.firstPage
        hasMorePages = true
        errorMessage = nil

        await getPhotos(replacingExisting: true)
    }

    func connectionRestored() async {
        if errorMessage != nil {
            await retry()
        } else if visibleLastPhotoID != nil, visibleLastPhotoID == photos.last?.id {
            await loadNextPage()
        }
    }

    private func loadNextPage() async {
        guard !isLoading, hasMorePages else { return }

        isLoadingMore = true
        defer { isLoadingMore = false }

        await getPhotos()
    }

    private func getPhotos(replacingExisting: Bool = false) async {
        guard !isLoading, hasMorePages else { return }
        isLoading = true

        defer {
            isLoading = false
        }

        do {
            let newPhotos = try await ApiClient.shared.request(
                modelType: [Photo].self,
                type: EndPointItems.photos(page: nextPage, limit: Constants.pageSize)
            )

            if replacingExisting {
                photos = newPhotos
                coreDataManager.replaceAllPhotos(with: newPhotos)
            } else {
                let existingIDs = Set(photos.map(\.id))
                let uniquePhotos = newPhotos.filter { !existingIDs.contains($0.id) }
                coreDataManager.savePhotos(uniquePhotos, startingAt: photos.count)
                photos.append(contentsOf: uniquePhotos)
            }

            nextPage += 1
            hasMorePages = newPhotos.count == Constants.pageSize
            errorMessage = nil
            networkMonitor.reportConnectionSuccess()
        } catch {
            guard !Task.isCancelled else { return }
            errorMessage = AppStrings.Gallery.errorMessage

            if error.isConnectivityError {
                networkMonitor.reportConnectionFailure()
            }
        }
    }
}

private enum Constants {
    static let firstPage = 1
    static let pageSize = 30
}
