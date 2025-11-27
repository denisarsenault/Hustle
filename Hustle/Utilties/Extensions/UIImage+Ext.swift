//
//  UIImage+Ext.swift
//  Hustle
//
//  Created by Denis Arsenault on 6/2/25.
//

import CloudKit
import UIKit

extension UIImage {

    /// Images neeed to be converted to CKAsset to store in CloudKit
    /// Then they need to be converted from a CKAsset back to an Image to use in the app
    func convertToCKAsset() -> CKAsset? {
        guard let urlPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else { return nil }
        let fileUrl = urlPath.appendingPathComponent("selectedAvatarImage")
        guard let imageData = jpegData(compressionQuality: 0.25) else { return nil }
        
        do {
            try imageData.write(to: fileUrl)
            return CKAsset(fileURL: fileUrl)
        } catch {
            return nil
        }
    }
}
