import Cocoa

// Modifying and adding default values to parameters
func printTimesTables(for number: Int, end: Int = 12) {
    for i in 1...end {
        print("\(i) x \(number) is \(i * number)")
    }
}

printTimesTables(for: 5, end: 20)

printTimesTables(for: 8)

// How to handle errors in functions
enum PasswordError: Error {
    case short, obvious
}

func checkPassword(_ password: String) throws -> String {
    if password.count < 5 { throw PasswordError.short }
    if password == "12345" { throw PasswordError.obvious }
    
    if password.count < 8 {
        return "OK"
    } else if password.count < 10 {
        return "Good"
    } else {
        return "Excellent"
    }
}

let string = "12345"

do {
    let result = try checkPassword(string)
    print("password rating: \(result)")
}catch PasswordError.short {
    print("Please use longer password.")
} catch PasswordError.obvious {
    print("I have the same combination on my luggage.")
} catch {
    print("There was an error: \(error.localizedDescription)")
}

// Checkpoint 4
enum MyError: Error {
    case outOfBounds,noRoot
}

func myRoot(input x: Int) throws -> Int {
    if x < 1 || x > 10_000 {
        throw MyError.outOfBounds
    }
    for i in 1...100 {
        if i * i == x {
            return i
        }
    }
    throw MyError.noRoot
}

do {
    let input = 25
    let result = try myRoot(input: input)
    print("Square root of \(input) is \(result).")
} catch MyError.outOfBounds {
    print("out of bounds")
} catch MyError.noRoot {
    print("no Root")
} catch {
    print("There was an error: \(error.localizedDescription)")
}

    

