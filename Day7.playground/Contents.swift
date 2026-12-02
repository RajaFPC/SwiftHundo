import Cocoa

// Functions - Reuse the CODE
print("Welcome to my app!")
print("By default This prints out a conversion")
print("chart from centimeters to inches, but you")
print("can also set a custom range if you want.")

func showWelcome(){
    print("Welcome to my app!")
    print("By default This prints out a conversion")
    print("chart from centimeters to inches, but you")
    print("can also set a custom range if you want.")
}

// () - you are able to customize the functions by passing in the value
/// Example 1
let number = 139

if number.isMultiple(of: 2) {
    print("Even")
} else {
    print("Odd")
}

/// Example 2
func printTimesTables(number: Int) {
    for i in 1...12 {
        print("\(i) x \(number) is \(i * number)")
    }
}

printTimesTables(number: 5)

/// Example 3
func printTimesTables(number: Int, end: Int) {
    for i in 1...12 {
        print("\(i) x \(number) is \(i * number)")
    }
}

printTimesTables(number: 5, end: 20)

// Parameter - Placeholder ("number" & "End")
    // Argument - Actual Value being passed " 5 " & " 20 "

// How to return values from Functions
let root = sqrt(144)
print(root)

func rollDice() -> Int {
    return Int.random(in: 1...6)
}

let Dice1 = rollDice()
print(Dice1)

let string1 = "blah blah"
let string2 = "blah halb"

func stringEqualityChecker(String1: String, String2: String) -> Bool {
   return String1.sorted() == String2.sorted()
}

stringEqualityChecker(String1: string1, String2: string2)

/// How to return multiple values from functions using tuples since it's better than dictionaries
func getUser() -> (firstName: String, lastName: String) {
    (firstName: "Taylor", lastName: "Swift")
}

let user = getUser()
print("Name: \(user.firstName) \(user.lastName)")

/// or you could say smtg like
let (firstName, _) = getUser()
print("Name: \(firstName)")

// No parameter name when using func
func isUppercase(_ string: String) -> Bool {
    string == string.uppercased()
}

let string = "HELLO, WORLD"
let result = isUppercase(string)

// External & Internal parameter names
func printTimesTables(for number: Int) {
    for i in 1...12 {
        print("\(i) x \(number) is \(i * number)")
    }
}

printTimesTables(for: 5)

