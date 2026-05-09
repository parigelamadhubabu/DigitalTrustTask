// MARK: - Quick Action Cell

import UIKit

final class QuickActionCell: UICollectionViewCell {

    static let reuseIdentifier = "QuickActionCell"

    // MARK: - UI
    private let iconContainer: UIView = {
        let v = UIView()
        v.backgroundColor    = .white
        v.layer.cornerRadius = 30
        v.layer.shadowColor  = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.10
        v.layer.shadowOffset  = CGSize(width: 0, height: 2)
        v.layer.shadowRadius  = 6
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let iconImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.tintColor   = UIColor(hex: "#8B6914")
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let labelText: UILabel = {
        let lbl = UILabel()
        lbl.font          = UIFont.systemFont(ofSize: 13, weight: .medium)
        lbl.textColor     = UIColor(hex: "#1A1A1A")
        lbl.textAlignment = .center
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    // MARK: - Setup
    private func setupUI() {
        iconContainer.addSubview(iconImageView)
        contentView.addSubview(iconContainer)
        contentView.addSubview(labelText)

        NSLayoutConstraint.activate([
            iconContainer.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 4),
            iconContainer.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            iconContainer.widthAnchor.constraint(equalToConstant: 60),
            iconContainer.heightAnchor.constraint(equalToConstant: 60),

            iconImageView.centerXAnchor.constraint(equalTo: iconContainer.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: iconContainer.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 26),
            iconImageView.heightAnchor.constraint(equalToConstant: 26),

            labelText.topAnchor.constraint(equalTo: iconContainer.bottomAnchor, constant: 8),
            labelText.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            labelText.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            labelText.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor)
        ])
    }


    // MARK: - Highlight
    override var isHighlighted: Bool {
        didSet {
            UIView.animate(withDuration: 0.15) {
                self.iconContainer.transform = self.isHighlighted
                    ? CGAffineTransform(scaleX: 0.92, y: 0.92)
                    : .identity
            }
        }
    }
}
