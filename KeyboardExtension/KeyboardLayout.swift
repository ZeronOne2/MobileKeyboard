//
//  KeyboardLayout.swift
//  KeyboardExtension
//
//  Defines the keys and the rows that make up the QWERTY keyboard.
//

import Foundation

/// A single key and the action it performs when tapped.
enum Key: Equatable {
    /// Inserts a literal character (the displayed string is the character).
    case character(String)
    /// Toggles shift / caps lock.
    case shift
    /// Deletes the character before the cursor (backspace).
    case backspace
    /// Switches between the letters plane and the numbers/symbols plane.
    case modeSwitch
    /// Switches to the next system keyboard (globe key).
    case nextKeyboard
    /// Inserts a space.
    case space
    /// Inserts a newline / performs the return action.
    case `return`

    /// Relative width of the key within its row. Standard keys are `1`.
    var widthFactor: CGFloat {
        switch self {
        case .character: return 1
        case .shift, .backspace: return 1.5
        case .modeSwitch, .nextKeyboard, .return: return 1.5
        case .space: return 5
        }
    }

    /// Whether the key uses the darker "functional" styling.
    var isFunctional: Bool {
        switch self {
        case .character, .space: return false
        default: return true
        }
    }
}

/// The two input planes the keyboard can show.
enum KeyboardPlane {
    case letters
    case numbers
}

enum KeyboardLayout {

    /// Returns the rows of keys for the given plane and shift state.
    static func rows(for plane: KeyboardPlane, shifted: Bool) -> [[Key]] {
        switch plane {
        case .letters:
            return lettersRows(shifted: shifted)
        case .numbers:
            return numbersRows()
        }
    }

    private static func lettersRows(shifted: Bool) -> [[Key]] {
        let row1 = "qwertyuiop"
        let row2 = "asdfghjkl"
        let row3 = "zxcvbnm"

        func letters(_ string: String) -> [Key] {
            string.map { .character(shifted ? String($0).uppercased() : String($0)) }
        }

        return [
            letters(row1),
            letters(row2),
            [.shift] + letters(row3) + [.backspace],
            [.modeSwitch, .nextKeyboard, .space, .return],
        ]
    }

    private static func numbersRows() -> [[Key]] {
        func characters(_ string: String) -> [Key] {
            string.map { .character(String($0)) }
        }

        return [
            characters("1234567890"),
            characters("-/:;()$&@\""),
            [.modeSwitch] + characters(".,?!'") + [.backspace],
            [.modeSwitch, .nextKeyboard, .space, .return],
        ]
    }
}
