//
//  PickedImage.swift
//  AlphaTrim
//
//  Created by Tufan Cakir on 12.07.26.
//

import CoreTransferable
import UniformTypeIdentifiers

struct PickedImage: Transferable {
    let data: Data

    static var transferRepresentation: some TransferRepresentation {
        DataRepresentation(importedContentType: .image) { data in
            PickedImage(data: data)
        }
    }
}
