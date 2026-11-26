//
//  ImageCacheConfigurator.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Kingfisher

enum ImageCacheConfigurator {
    static func configure() {
        let cache = ImageCache.default
        cache.diskStorage.config.expiration = .never
        cache.diskStorage.config.sizeLimit = Constants.diskSizeLimit
        cache.memoryStorage.config.totalCostLimit = Constants.memoryCostLimit
    }
}

private enum Constants {
    static let bytesInMegabyte = 1024 * 1024
    static let diskSizeLimit = UInt(500 * bytesInMegabyte)
    static let memoryCostLimit = 100 * bytesInMegabyte
}
