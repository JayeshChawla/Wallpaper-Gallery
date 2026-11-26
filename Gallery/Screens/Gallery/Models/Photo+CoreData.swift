//
//  Photo+CoreData.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import Foundation

extension Photo {
    init?(entity: PhotoEntity) {
        guard let id = entity.photoID,
              let author = entity.author,
              let url = entity.url,
              let downloadURL = entity.downloadURL else { return nil }

        self.init(
            id: id,
            author: author,
            width: Int(entity.width),
            height: Int(entity.height),
            url: url,
            downloadURL: downloadURL
        )
    }
}
