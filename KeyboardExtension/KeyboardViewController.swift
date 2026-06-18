//
//  KeyboardViewController.swift
//  KeyboardExtension
//
//  Principal class for the keyboard extension. Wires the KeyboardView up to
//  the text document proxy and handles the typing logic.
//

import UIKit

class KeyboardViewController: UIInputViewController {

    private var keyboardView: KeyboardView!

    /// Shift behaviour: off -> on (next char) -> caps lock -> off.
    private enum ShiftState {
        case off, on, locked
    }
    private var shiftState: ShiftState = .on {
        didSet { keyboardView.setShifted(shiftState != .off) }
    }

    private var lastShiftTap: Date?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupKeyboardView()
    }

    private func setupKeyboardView() {
        let keyboardView = KeyboardView(frame: .zero)
        keyboardView.translatesAutoresizingMaskIntoConstraints = false
        keyboardView.delegate = self
        view.addSubview(keyboardView)
        self.keyboardView = keyboardView

        NSLayoutConstraint.activate([
            keyboardView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            keyboardView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            keyboardView.topAnchor.constraint(equalTo: view.topAnchor),
            keyboardView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            keyboardView.heightAnchor.constraint(equalToConstant: 260),
        ])

        // Reflect the initial auto-capitalisation state.
        shiftState = .on
    }

    override func textDidChange(_ textInput: UITextInput?) {
        // Auto-capitalise at the start of input when shift is not locked.
        guard shiftState != .locked else { return }
        let isEmpty = (textDocumentProxy.documentContextBeforeInput ?? "").isEmpty
        shiftState = isEmpty ? .on : .off
    }

    // MARK: - Typing

    private func insert(_ text: String) {
        textDocumentProxy.insertText(text)
        if shiftState == .on {
            shiftState = .off
        }
    }

    private func handleShiftTap() {
        let now = Date()
        if let last = lastShiftTap, now.timeIntervalSince(last) < 0.3 {
            // Double tap -> caps lock.
            shiftState = .locked
            lastShiftTap = nil
            return
        }
        lastShiftTap = now

        switch shiftState {
        case .off: shiftState = .on
        case .on: shiftState = .off
        case .locked: shiftState = .off
        }
    }
}

// MARK: - KeyboardViewDelegate

extension KeyboardViewController: KeyboardViewDelegate {

    func keyboardView(_ view: KeyboardView, didTap key: Key) {
        switch key {
        case .character(let value):
            insert(value)
        case .space:
            insert(" ")
        case .return:
            insert("\n")
        case .backspace:
            textDocumentProxy.deleteBackward()
        case .shift:
            handleShiftTap()
        case .modeSwitch:
            keyboardView.togglePlane()
        case .nextKeyboard:
            advanceToNextInputMode()
        }
    }
}
