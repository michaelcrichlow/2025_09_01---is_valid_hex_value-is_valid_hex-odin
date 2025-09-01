package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(is_valid_hex("1a3f"))

    // test cases
    // ✅ Valid hex strings
    assert(is_valid_hex("A1") == true)
    assert(is_valid_hex("1F") == true)
    assert(is_valid_hex("abc123") == true)        // lowercase allowed?
    assert(is_valid_hex("ABCDEF") == true)
    assert(is_valid_hex("0") == true)
    assert(is_valid_hex("F") == true)
    assert(is_valid_hex("1234567890ABCDEF") == true)

    // ❌ Invalid hex strings
    assert(is_valid_hex("G1") == false)           // 'G' is not a hex digit
    assert(is_valid_hex("1Z") == false)           // 'Z' is invalid
    assert(is_valid_hex("xyz") == false)          // all invalid lowercase
    assert(is_valid_hex("12 34") == false)        // space in the middle
    assert(is_valid_hex("") == false)             // empty string (I don't check for it in this implementation)
    assert(is_valid_hex("!@//") == false)          // special characters
    assert(is_valid_hex("A1\n") == false)         // newline character

    // 🤔 Optional edge cases (depending on your rules)
    assert(is_valid_hex("0x1A") == false)         // valid in many contexts, but not pure hex digits
    assert(is_valid_hex("0XFF") == false)         // same as above
    assert(is_valid_hex("aBcDeF") == true)        // if lowercase is allowed

    print("All asserts passed!")
}

// simple, 'first way I thought of' solution
// Average Time in Debug Build:      369 ns
// Average Time in Optimized Build:   45 ns
is_valid_hex :: proc(s: string) -> bool {
    if len(s) == 0 { return false }
    
    for val in s {
        if !is_valid_hex_value(val) {
            return false
        }
    }
    return true
}

// returns `true` if the passed rune `r` is a valid hex value. `false` otherwise
is_valid_hex_value :: proc(r: rune) -> bool {
    switch r {
        case '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F', 'a', 'b', 'c', 'd', 'e', 'f':
            return true
    }
    return false
}
