//
//  PersonalInfoTVCell.swift
//  DigitalTrustTask
//
//  Created by RAC on 09/05/26.
//

import UIKit

class PersonalInfoTVCell: UITableViewCell {
    
    
    @IBOutlet weak var bgView: UIView!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var statusView: UIView!
    @IBOutlet weak var statusLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        bgView.layer.cornerRadius = 8
        bgView.clipsToBounds = true
//        bgView.backgroundColor = UIColor.lightGray
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    // MARK: - Configure
    func configure(with item: PersonalInfoItem) {
        nameLabel.text  = "\(item.category)"
        dateLabel.text      = item.date
        imgView.image = UIImage(systemName: item.iconName)

        let colorHex: String
        switch item.status {
        case .active:
            colorHex = "#4CAF50"
            statusView.backgroundColor = UIColor(hex: "#E8F5E9")
        case .pending:
            colorHex = "#2196F3"
            statusView.backgroundColor = UIColor(hex: "#E3F2FD")
        case .inactive:
            colorHex = "#9E9E9E"
            statusView.backgroundColor = UIColor(hex: "#F5F5F5")
        }

        let color = UIColor(hex: colorHex)
        statusView.tintColor = color
        statusView.layer.borderColor = color.cgColor
        statusView.layer.borderWidth = 1
        statusView.layer.cornerRadius = 5
        statusLabel.text = item.status.rawValue
    }
    
    // MARK: - Highlight
    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        UIView.animate(withDuration: 0.15) {
            self.bgView.alpha = highlighted ? 0.7 : 1.0
        }
    }
    
}
