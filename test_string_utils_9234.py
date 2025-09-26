"""A pytest function to test string reversal."""

def test_reverse_string():
    """Test the string reversal function."""
    # Define a helper function for reversing a string
    def reverse_string(s):
        return s[::-1]

    # Test cases
    assert reverse_string("hello") == "olleh"
    assert reverse_string("world") == "dlrow"
    assert reverse_string("") == ""
    assert reverse_string("a") == "a"
    assert reverse_string("12321") == "12321"
