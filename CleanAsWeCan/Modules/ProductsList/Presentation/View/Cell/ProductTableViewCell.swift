//
//  ProductTableViewCell.swift
//  CleanAsWeCan
//
//  Created by Moaz on 30/05/2026.
//

import UIKit

class ProductTableViewCell: UITableViewCell {
    static let identifier = String(describing: ProductTableViewCell.self)
    
    
    @IBOutlet var productImageView: UIImageView!
    @IBOutlet var productPrice: UILabel!
    @IBOutlet var productDescription: UILabel!
    @IBOutlet var productTitle: UILabel!
    
    func setup(product : Product) {
        productImageView.image = UIImage(systemName: "photo.fill")
        
        productTitle.text = product.title
        productDescription.text = product.description
        productPrice.text = "\(product.price)"
      
        
    }
}
