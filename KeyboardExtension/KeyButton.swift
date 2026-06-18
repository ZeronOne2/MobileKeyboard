//
//  KeyButton.swift
//  KeyboardExtension
//
//  A UIButton subclass that renders one key and carries its `Key` model.
//

import UIKit

final class KeyButton: UIButton {

    let key: Key

    init(key: Key, shifted: Bool, plane: KeyboardPlane) {
        self.key = key
        super.init(frame: .zero)
        configureAppearance(shifted: shifted, plane: plane)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configureAppearance(shifted: Bool, plane: KeyboardPlane) {
        translatesAutoresizingMaskIntoConstraints = false
        layer.cornerRadius = 6
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.25
        layer.shadowOffset = CGSize(width: 0, height: 1)
        layer.shadowRadius = 0

        titleLabel?.adjustsFontSizeToFitWidth = true
        titleLabel?.minimumScaleFactor = 0.6
        setTitleColor(.label, for: .normal)

        backgroundColor = key.isFunctional
            ? UIColor.systemGray2.withAlphaComponent(0.9)
            : .secondarySystemBackground

        setTitle(displayTitle(shifted: shifted, plane: plane), for: .normal)
        titleLabel?.font = .systemFont(ofSize: titleFontSize, weight: .regular)
    }

    private var titleFontSize: CGFloat {
        switch key {
        case .character: return 22
        default: return 16
        }
    }

    private func displayTitle(shifted: Bool, plane: KeyboardPlane) -> String {
        switch key {
        case .character(let value):
            return value
        case .shift:
            return shifted ? "⇧" : "⇪"
        case .backspace:
            return "⌫"
        case .modeSwitch:
            return plane == .letters ? "123" : "ABC"
        case .nextKeyboard:
            return "🌐"
        case .space:
            return "space"
        case .return:
            return "return"
        }
    }

    /// Visual feedback while the key is held down.
    func setHighlightedAppearance(_ highlighted: Bool) {
        UIView.animate(withDuration: 0.05) {
            self.transform = highlighted ? CGAffineTransform(scaleX: 1.05, y: 1.05) : .identity
        }
    }
}
