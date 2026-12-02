//
//  ImageInMemoryStorage.swift
//  iTunesAPI
//
//  Created by Mehmet Özkan on 9.11.2026.
//

import UIKit

protocol ImageInMemoryStorageProtocol {
    var favoritesImages : [URL] { get set }
    
    func image(for url: URL) -> UIImage?
    func save(_ image: UIImage, for url: URL)
    func removeAll()
    func favoriteImage(url: URL)
    func isFavorite(url: URL) -> Bool
}

final class ImageInMemoryStorage {

    private let cache = NSCache<NSURL, UIImage>()
    var favoritesImages : [URL] = []
    
    init(countLimit: Int = 200) {
        cache.countLimit = countLimit
    }
}

// MARK: - ImageInMemoryStorageProtocol
extension ImageInMemoryStorage: ImageInMemoryStorageProtocol {


    func favoriteImage(url: URL) {
        if let index = favoritesImages.firstIndex(where: { url == $0 }) {
            favoritesImages.remove(at: index)
        } else {
            favoritesImages.append(url)
        }
    }
    
    func isFavorite(url: URL) -> Bool {
        if let fav = favoritesImages.first(where: { url == $0 }) {
           return true
        } else {
            return false
        }
    }
    
    func image(for url: URL) -> UIImage? {
        cache.object(forKey: url as NSURL)
    }

    func save(_ image: UIImage, for url: URL) {
        cache.setObject(image, forKey: url as NSURL)
    }

    func removeAll() {
        cache.removeAllObjects()
    }
}
