// MARK: - QR Card View

import UIKit

final class QRCardView: UIView {

    // MARK: - UI
    private let backgroundGradient = CAGradientLayer()

    private let qrContainerView: UIView = {
        let v = UIView()
        v.backgroundColor    = .white
        v.layer.cornerRadius = 12
        v.layer.shadowColor  = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.15
        v.layer.shadowOffset  = CGSize(width: 0, height: 4)
        v.layer.shadowRadius  = 10
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private let qrImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let dragIndicator: UIView = {
        let v = UIView()
        v.backgroundColor    = UIColor.white.withAlphaComponent(0.6)
        v.layer.cornerRadius = 2
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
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

    // MARK: - Layout
    override func layoutSubviews() {
        super.layoutSubviews()
        backgroundGradient.frame = bounds
    }

    // MARK: - Setup
    private func setupUI() {
        // Passport-style gradient background
        backgroundGradient.colors = [
            UIColor(hex: "#B8D4E8").cgColor,
            UIColor(hex: "#D4C5B0").cgColor,
            UIColor(hex: "#C8B89A").cgColor
        ]
        backgroundGradient.startPoint = CGPoint(x: 0, y: 0)
        backgroundGradient.endPoint   = CGPoint(x: 1, y: 1)
        layer.insertSublayer(backgroundGradient, at: 0)

        qrContainerView.addSubview(qrImageView)
        addSubview(dragIndicator)
        addSubview(qrContainerView)

        NSLayoutConstraint.activate([
            dragIndicator.topAnchor.constraint(equalTo: topAnchor, constant: 10),
            dragIndicator.centerXAnchor.constraint(equalTo: centerXAnchor),
            dragIndicator.widthAnchor.constraint(equalToConstant: 36),
            dragIndicator.heightAnchor.constraint(equalToConstant: 4),

            qrContainerView.centerXAnchor.constraint(equalTo: centerXAnchor),
            qrContainerView.centerYAnchor.constraint(equalTo: centerYAnchor),
            qrContainerView.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.55),
            qrContainerView.heightAnchor.constraint(equalTo: qrContainerView.widthAnchor),

            qrImageView.topAnchor.constraint(equalTo: qrContainerView.topAnchor, constant: 12),
            qrImageView.bottomAnchor.constraint(equalTo: qrContainerView.bottomAnchor, constant: -12),
            qrImageView.leadingAnchor.constraint(equalTo: qrContainerView.leadingAnchor, constant: 12),
            qrImageView.trailingAnchor.constraint(equalTo: qrContainerView.trailingAnchor, constant: -12)
        ])
    }

//    // MARK: - Configure
//    func configure(with qrCard: QRCard) {
//        qrImageView.image = generateQRCode(from: qrCard.qrData)
//    }

    // MARK: - QR Generator
    private func generateQRCode(from string: String) -> UIImage? {
        let data = string.data(using: .ascii)
        guard let filter = CIFilter(name: "CIQRCodeGenerator") else { return nil }
        filter.setValue(data, forKey: "inputMessage")
        filter.setValue("H", forKey: "inputCorrectionLevel")

        guard let ciImage = filter.outputImage else { return nil }

        let scale     = 10.0
        let transform = CGAffineTransform(scaleX: scale, y: scale)
        let scaled    = ciImage.transformed(by: transform)

        let context   = CIContext()
        guard let cgImage = context.createCGImage(scaled, from: scaled.extent) else { return nil }
        return UIImage(cgImage: cgImage)
    }
}
