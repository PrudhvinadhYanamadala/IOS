import SwiftUI
import UIKit

struct UIKitSecurityBadge: UIViewRepresentable {
    func makeUIView(context: Context) -> SecurityBadgeView {
        SecurityBadgeView()
    }

    func updateUIView(_ uiView: SecurityBadgeView, context: Context) {
        uiView.configure(text: LegacyAuditFormatter.auditMessage(forUser: "demo"))
    }
}

final class SecurityBadgeView: UIView {
    private let iconView = UIImageView(image: UIImage(systemName: "checkmark.shield.fill"))
    private let label = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureLayout()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        configureLayout()
    }

    func configure(text: String) {
        label.text = text
    }

    private func configureLayout() {
        backgroundColor = .secondarySystemBackground
        layer.cornerRadius = 8

        iconView.tintColor = .systemGreen
        iconView.translatesAutoresizingMaskIntoConstraints = false

        label.font = .preferredFont(forTextStyle: .footnote)
        label.textColor = .secondaryLabel
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false

        addSubview(iconView)
        addSubview(label)

        NSLayoutConstraint.activate([
            iconView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 14),
            iconView.centerYAnchor.constraint(equalTo: centerYAnchor),
            iconView.widthAnchor.constraint(equalToConstant: 24),
            iconView.heightAnchor.constraint(equalToConstant: 24),
            label.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 10),
            label.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -14),
            label.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}
