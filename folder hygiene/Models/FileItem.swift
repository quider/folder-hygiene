//
//  FileItem.swift
//  folder hygiene
//
//  Created by Adrian Kozłowski on 27/12/2025.
//

import Foundation

class FileItem {
    var id : UUID = UUID();
    var url : String;
    var name: String;
    var ext: String;
    var sizeBytes: String;
    var createdAt: Date;
    var modifiedAt: Date;
    var lastOpenedAt: Date;
    
    init(id: UUID, url: String, name: String, ext: String, sizeBytes: String, createdAt: Date, modifiedAt: Date, lastOpenedAt: Date) {
        self.id = id
        self.url = url
        self.name = name
        self.ext = ext
        self.sizeBytes = sizeBytes
        self.createdAt = createdAt
        self.modifiedAt = modifiedAt
        self.lastOpenedAt = lastOpenedAt
    }
}
