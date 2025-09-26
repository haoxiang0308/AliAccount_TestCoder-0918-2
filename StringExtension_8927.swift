extension String {
    /// Reverses the string and returns a new String instance.
    /// Example:
    /// ```
    /// let original = "hello"
    /// let reversed = original.reversed()
    /// print(reversed) // Prints "olleh"
    /// ```
    func reversed() -> String {
        return String(self.reversed())
    }
}

// Example usage:
let myString = "Hello, world!"
let reversedString = myString.reversed()
print("Original: \(myString)")
print("Reversed: \(reversedString)")
