//
//  KeyboardView.swift
//  KeyboardExtension
//
//  Builds the grid of keys from a layout and reports taps to its delegate.
//

import UIKit

protocol KeyboardViewDelegate: AnyObject {
    func keyboardView(_ view: KeyboardView, didTap key: Key)
}

final class KeyboardView: UIView {

    weak var delegate: KeyboardViewDelegate?

    private var plane: KeyboardPlane = .letters
    private var isShifted: Bool = false

    private let rowsStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.distribution = .fillEqually
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setup() {
        addSubview(rowsStack)
        NSLayoutConstraint.activate([
            rowsStack.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            rowsStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 4),
            rowsStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -4),
            rowsStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -6),
        ])
        rebuild()
    }

    // MARK: - State

    func setShifted(_ shifted: Bool) {
        guard shifted != isShifted else { return }
        isShifted = shifted
        rebuild()
    }

    func togglePlane() {
        plane = (plane == .letters) ? .numbers : .letters
        isShifted = false
        rebuild()
    }

    // MARK: - Building

    private func rebuild() {
        rowsStack.arrangedSubviews.forEach { $0.removeFromSuperview() }

        let rows = KeyboardLayout.rows(for: plane, shifted: isShifted)
        for row in rows {
            rowsStack.addArrangedSubview(makeRow(row))
        }
    }

    private func makeRow(_ keys: [Key]) -> UIView {
        let rowStack = UIStackView()
        rowStack.axis = .horizontal
        rowStack.distribution = .fill
        rowStack.spacing = 6
        rowStack.alignment = .fill

        var referenceButton: KeyButton?

        for key in keys {
            let button = KeyButton(key: key, shifted: isShifted, plane: plane)
            button.addTarget(self, action: #selector(keyTouchDown(_:)), for: .touchDown)
            button.addTarget(self, action: #selector(keyTouchUp(_:)), for: [.touchUpInside, .touchUpOutside, .touchCancel])
            rowStack.addArrangedSubview(button)

            // Constrain relative widths so functional keys are wider.
            if let reference = referenceButton {
                button.widthAnchor.constraint(
                    equalTo: reference.widthAnchor,
                    multiplier: key.widthFactor / reference.key.widthFactor
                ).isActive = true
            } else {
                referenceButton = button
            }
        }

        return rowStack
    }

    // MARK: - Actions

    @objc private func keyTouchDown(_ sender: KeyButton) {
        sender.setHighlightedAppearance(true)
    }

    @objc private func keyTouchUp(_ sender: KeyButton) {
        sender.setHighlightedAppearance(false)
        delegate?.keyboardView(self, didTap: sender.key)
    }
}
