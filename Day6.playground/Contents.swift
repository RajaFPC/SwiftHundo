import Cocoa

for i in 1...100 {
    if i.isMultiple(of: 3) && i.isMultiple(of: 5) {
        print("\(i) should print FizzBuzz")
    } else if i.isMultiple(of: 3) {
        print("\(i) should print Fizz")
    } else if i.isMultiple(of: 5) {
        print("\(i) should print Buzz")
    } else {
        print("\(i) should print \(i)")
    }
}
