//
//  CoreDataManager.swift
//  Gallery
//
//  Created by Jayesh on 25/11/26.
//

import CoreData

final class CoreDataManager {
    static let shared = CoreDataManager()

    private let container: NSPersistentContainer

    private var context: NSManagedObjectContext {
        container.viewContext
    }

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: Constants.modelName)

        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: Constants.inMemoryStorePath)
        }

        container.loadPersistentStores { _, error in
            if let error {
                assertionFailure("Core Data failed to load: \(error)")
            }
        }

        context.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
    }

    func fetchSavedPhotos() -> [Photo] {
        let request: NSFetchRequest<PhotoEntity> = PhotoEntity.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: Constants.positionKey, ascending: true)]

        do {
            return try context.fetch(request).compactMap(Photo.init(entity:))
        } catch {
            return []
        }
    }

    func savePhotos(_ photos: [Photo], startingAt position: Int) {
        for (offset, photo) in photos.enumerated() {
            let entity = PhotoEntity(context: context)
            fill(entity, with: photo, position: position + offset)
        }
        saveContext()
    }

    func replaceAllPhotos(with photos: [Photo]) {
        deleteAllPhotos()
        savePhotos(photos, startingAt: .zero)
    }

    private func deleteAllPhotos() {
        let request: NSFetchRequest<PhotoEntity> = PhotoEntity.fetchRequest()
        let savedEntities = (try? context.fetch(request)) ?? []
        savedEntities.forEach(context.delete)
    }

    private func fill(_ entity: PhotoEntity, with photo: Photo, position: Int) {
        entity.photoID = photo.id
        entity.author = photo.author
        entity.width = Int64(photo.width)
        entity.height = Int64(photo.height)
        entity.url = photo.url
        entity.downloadURL = photo.downloadURL
        entity.position = Int64(position)
    }

    private func saveContext() {
        guard context.hasChanges else { return }

        do {
            try context.save()
        } catch {
            context.rollback()
        }
    }
}

private enum Constants {
    static let modelName = "Gallery"
    static let positionKey = "position"
    static let inMemoryStorePath = "/dev/null"
}
