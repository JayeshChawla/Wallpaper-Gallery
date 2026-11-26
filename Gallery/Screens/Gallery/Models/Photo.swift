//
//  Photo.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation

struct Photo: Codable, Identifiable, Hashable {
    let id: String
    let author: String
    let width: Int
    let height: Int
    let url: String
    let downloadURL: String

    enum CodingKeys: String, CodingKey {
        case id, author, width, height, url
        case downloadURL = "download_url"
    }
}

extension Photo {
    var thumbnailURL: URL? {
        resizedURL(width: Constants.thumbnailWidth)
    }

    var previewURL: URL? {
        resizedURL(width: Constants.previewWidth)
    }

    var detailsText: String {
        AppStrings.Preview.details(size: sizeText, id: id)
    }

    var sizeText: String {
        AppStrings.Gallery.imageSize(width: width, height: height)
    }
    
    private func resizedURL(width targetWidth: Int) -> URL? {
        guard width > .zero else { return nil }
        let targetHeight = targetWidth * height / width
        return URL(string: "\(Constants.imageBaseURL)/\(id)/\(targetWidth)/\(targetHeight)")
    }
}

private enum Constants {
    static let imageBaseURL = "https://picsum.photos/id"
    static let thumbnailWidth = 600
    static let previewWidth = 1200
}
