//
//  GalleryScreen.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import SwiftUI

struct GalleryScreen: View {
    @State private var viewModel = GalleryViewModel()
    @State private var selectedPhoto: Photo?
    @State private var isShowingProfile = false

    @Environment(AppViewModel.self) private var appViewModel

    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: Constants.columnSpacing),
        count: Constants.columnCount
    )

    var body: some View {
        NavigationStack {
            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(
                    Color(.appBackground)
                        .ignoresSafeArea()
                )
                .navigationTitle(AppStrings.Gallery.title)
                .navigationBarTitleDisplayMode(.large)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        profileButton
                    }
                }
                .navigationDestination(item: $selectedPhoto) { photo in
                    PhotoPreviewScreen(photo: photo)
                }
                .navigationDestination(isPresented: $isShowingProfile) {
                    ProfileScreen()
                }
                .onChange(of: viewModel.isOffline) { _, isOffline in
                    guard !isOffline else { return }
                    Task { await viewModel.connectionRestored() }
                }
        }
        .task {
            await viewModel.loadInitialPhotos()
        }
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.photos.isEmpty {
            emptyStateContent
        } else {
            ScrollView {
                if viewModel.isOffline {
                    OfflineBannerView()
                        .padding(.horizontal, Constants.horizontalPadding)
                        .padding(.top, Constants.gridTopPadding)
                        .transition(.opacity)
                }

                photoGrid

                footer
            }
            .animation(.easeInOut(duration: Constants.bannerAnimationDuration), value: viewModel.isOffline)
            .refreshable {
                await viewModel.refresh()
            }
        }
    }

    private var photoGrid: some View {
        LazyVGrid(columns: columns, spacing: Constants.rowSpacing) {
            ForEach(viewModel.photos) { photo in
                Button {
                    selectedPhoto = photo
                } label: {
                    PhotoGridCell(photo: photo)
                }
                .buttonStyle(.plain)
                .onAppear {
                    Task {
                        await viewModel.loadMorePhotos(currentPhoto: photo)
                    }
                }
                .onDisappear {
                    viewModel.photoDisappeared(photo)
                }
            }
        }
        .padding(.horizontal, Constants.horizontalPadding)
        .padding(.top, Constants.gridTopPadding)
    }

    private var profileButton: some View {
        Button {
            isShowingProfile = true
        } label: {
            ProfileAvatarView(user: appViewModel.currentUser, size: Constants.avatarSize)
        }
        .accessibilityLabel(AppStrings.Gallery.openProfile)
    }

    @ViewBuilder
    private var emptyStateContent: some View {
        if viewModel.isLoading {
            LoaderView(text: AppStrings.Gallery.loadingPhotos)
        } else if viewModel.isOffline {
            StateMessageView(
                systemImage: AppImages.Symbols.wifiSlash,
                title: AppStrings.Gallery.emptyTitle,
                message: AppStrings.Gallery.offlineEmptyMessage,
                buttonTitle: AppStrings.Gallery.tryAgain,
                action: retry
            )
        } else if viewModel.errorMessage != nil {
            StateMessageView(
                systemImage: AppImages.Symbols.error,
                title: AppStrings.Gallery.errorTitle,
                message: AppStrings.Gallery.errorMessage,
                buttonTitle: AppStrings.Gallery.tryAgain,
                action: retry
            )
        } else {
            StateMessageView(
                systemImage: AppImages.Symbols.emptyGallery,
                title: AppStrings.Gallery.emptyTitle,
                message: AppStrings.Gallery.emptyMessage,
                buttonTitle: AppStrings.Gallery.tryAgain,
                action: retry
            )
        }
    }

    @ViewBuilder
    private var footer: some View {
        Group {
            if viewModel.isLoadingMore {
                LoaderView(text: AppStrings.Gallery.loadingMore, size: Constants.footerLoaderSize)
            } else if viewModel.isOffline {
                Text(AppStrings.Gallery.offlineEndOfList)
                    .font(.system(size: Constants.footerTextSize))
                    .foregroundStyle(Color(.textSecondary))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, Constants.footerHorizontalPadding)
            } else if viewModel.errorMessage != nil {
                VStack(spacing: Constants.footerSpacing) {
                    Text(AppStrings.Gallery.loadMoreFailed)
                        .font(.system(size: Constants.footerTextSize))
                        .foregroundStyle(Color(.textSecondary))

                    Button(AppStrings.Gallery.tryAgain, action: retry)
                        .font(.system(size: Constants.footerTextSize, weight: .semibold))
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Constants.footerVerticalPadding)
    }

    private func retry() {
        Task { await viewModel.retry() }
    }
}

private enum Constants {
    static let columnCount = 2
    static let columnSpacing: CGFloat = 12
    static let rowSpacing: CGFloat = 16
    static let horizontalPadding: CGFloat = 16
    static let gridTopPadding: CGFloat = 8
    static let footerLoaderSize: CGFloat = 20
    static let footerSpacing: CGFloat = 8
    static let footerTextSize: CGFloat = 13
    static let footerVerticalPadding: CGFloat = 20
    static let avatarSize: CGFloat = 32
    static let footerHorizontalPadding: CGFloat = 32
    static let bannerAnimationDuration: Double = 0.25
}

#Preview {
    GalleryScreen()
        .environment(AppViewModel())
}
