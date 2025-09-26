//
//  StringExtension.swift
//  StringExtension
//
//  Created by User on 2023-10-27.
//

import Foundation

extension String {
    /// Reverses the string and returns a new string.
    /// - Returns: A new string with the characters in reverse order.
    func reversed() -> String {
        return String(self.reversed())
    }
}

// Example usage:
let originalString = "Hello, world!"
let reversedString = originalString.reversed()
print("Original: \(originalString)")
print("Reversed: \(reversedString)")
