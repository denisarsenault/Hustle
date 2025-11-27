//
//  CKAsset+Ext.swift
//  Hustle
//
//  Created by Denis Arsenault on 5/29/25.
//

import CloudKit
import UIKit

extension CKAsset {

    /// Images neeed to be converted to CKAsset to store in CloudKit
    /// Then they need to be converted from a CKAsset back to an Image to use in the app
    func convertToUIImage(in dimension: ImageDimension) -> UIImage {
        guard let fileUrl = self.fileURL else { return dimension.placeholder }
        
        do {
            let data = try Data(contentsOf: fileUrl)
            return UIImage(data: data) ?? dimension.placeholder
        } catch {
            return dimension.placeholder
        }
    }
}
