//
//  PhotoEntity.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import CoreData

@objc(PhotoEntity)
nonisolated final class PhotoEntity: NSManagedObject {
    static let entityName = "PhotoEntity"

    @NSManaged var photoID: String?
    @NSManaged var author: String?
    @NSManaged var width: Int64
    @NSManaged var height: Int64
    @NSManaged var url: String?
    @NSManaged var downloadURL: String?
    @NSManaged var position: Int64

    @nonobjc class func fetchRequest() -> NSFetchRequest<PhotoEntity> {
        NSFetchRequest<PhotoEntity>(entityName: entityName)
    }
}
