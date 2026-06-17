//
//  PhotoCell.swift
//  DocumentsPhotoApp
//
//  Created by Sasha Soldatov on 17.06.2026.
//

import UIKit

final class PhotoCell: UITableViewCell {
    
    static let reuseID = "PhotoCell"
    
    private let photoView: UIImageView = {
        let photoView = UIImageView()
        photoView.translatesAutoresizingMaskIntoConstraints = false
        photoView.contentMode = .scaleAspectFill
        photoView.clipsToBounds = true
        photoView.layer.cornerRadius = 8
        photoView.backgroundColor = .secondarySystemBackground
        return photoView
    }()
    
    private let titleLabel: UILabel = {
        let titleLabel = UILabel()
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.font = .systemFont(ofSize: 13)
        titleLabel.textColor = .secondaryLabel
        titleLabel.numberOfLines = 2
        return titleLabel
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupLayout()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupLayout() {
        contentView.addSubview(photoView)
        contentView.addSubview(titleLabel)
        
        NSLayoutConstraint.activate([
            photoView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            photoView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            photoView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            photoView.widthAnchor.constraint(equalTo: photoView.heightAnchor),
            
            titleLabel.leadingAnchor.constraint(equalTo: photoView.trailingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            titleLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }
    
    func configure(with image: UIImage?, title: String) {
        photoView.image = image
        titleLabel.text = title
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        photoView.image = nil
        titleLabel.text = nil
    }
}
