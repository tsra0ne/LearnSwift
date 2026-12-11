// Simple Values

print("Hello World!") // prints "Hello World!"

var myVariable = 42 // declaring variable
myVariable = 50 // changing the value of a variable

let myConstant = 42 // declaring a constant
// you cannot change the value of the constant again

// Note: value of constants is not known to compiler at compile time
// you must assign the value to the contant exactly once.

let implicitInteger = 70 // implicitly infer the type of the variable
let implicitDouble = 70.0
let explicitDouble: Double = 70 // explicitly mentioning the type of the variable

let explicitFloat: Float = 4

let label = "The width is "
let width = 94
let widthLabel = label + String(width) // "The width is 94"

// Note: if you dont change the type of the width you will get an error

let apples = 3
let oranges = 5
let appleSummary = "I have \(apples) apples."
let fruitSummary = "I have \(apples + oranges) piecies of fruit."

let subjectOneMarks: Float = 44.5
let subjectTwoMarks: Float = 45.5
let greeting = "Rahul scored \(subjectOneMarks + subjectTwoMarks) total in two subjects."

// Multiline Strings

let quotation = """
Even though there's whitespace to the left,
the actual lines aren't indented.
    Except for this line.
Double quotes (") can appear without being escaped.

I still have \(apples + oranges) pieces of fruit.
"""

// Arrays and Dictionaries

var fruits = ["straberries", "limes", "tangerines"]
fruits[1] = "grapes"

var occupations = [
    "Malcolm": "Captain",
    "Kaylee": "Mechanic",
]
occupations["Jayne"] = "Public Relations"

fruits.append("blueberries")
print(fruits)
// Prints ["straberries", "grapes", "tangerines", "blueberries"]

fruits = [] // To write empty array to fruits 
occupations = [:] // To write empty dictionary to occupations

let emptyArray: [String] = []
let emptyDictionary: [String: Float] = [:]

// Control Flow

let individualScores = [75, 43, 103, 87, 12]
var teamScore = 0
for score in individualScores {
    if score > 50 {
        teamScore += 3
    } else {
        teamScore += 1
    }
}
print(teamScore)
// Prints "11"

let scoreDecoration = if teamScore > 10 {
    "You Won"
} else {
    ""
}
print("Score:", teamScore, scoreDecoration)
// Prints "Score: 11 You Won"

var optionalString: String? = "Hello"
print(optionalString == nil)
// Prints "false"

var optionalName: String? = "John Appleseed"
var greetingString = "Hello!"
if let name = optionalName {
    greetingString = "Hello, \(name)"
}
print(greetingString)
// Prints "Hello, John Appleseed"

optionalName = nil
greetingString = "Hello!"
if let name = optionalName {
    greetingString = "Hello, \(name)"
} else {
    greetingString = "Hello, Bro!"
}
print(greetingString)
// Prints "Hello, Bro!"

let nickName: String? = nil
let fullName: String = "John Appleseed"
let informalGreeting = "Hi \(nickName ?? fullName)"
print(informalGreeting)
// Prints "Hi John Appleseed"

if let nickName {
    print("Hey, \(nickName)")
}
// Doesn't print anything, because nickName is nil.

let vegetable = "red pepper"
switch vegetable {
case "celery":
    print("Add some raisins and make ants on a log.")
case "cucumber", "watercress":
    print("That would make a good tea sandwich.")
case let x where x.hasSuffix("pepper"):
    print("Is it a spicy \(x)?")
default:
    print("Everything tastes good in soup.")
}
// Prints "Is it a spicy red pepper?"

// Note: switch must be exhaustive

let interestingNumbers = [
    "Prime": [2, 3, 5, 7, 11, 13],
    "Fibonacci": [1, 1, 2, 3, 5, 8],
    "Square": [1, 4, 9, 16, 25]
]
var largest = 0
var largestNumberType: String?
for (numberType, numbers) in interestingNumbers {
    for number in numbers {
        if number > largest {
            largest = number
            largestNumberType = numberType
        }
    }
}
print(largestNumberType ?? "Zero", largest)
// Prints "Square 25"

var n = 2
while n < 100 {
    n *= 2
}
print(n)
// Prints "128"

var m = 2
repeat {
    m *= 2
} while m < 100
print(m)
// Prints "128"

var total = 0
for i in 0..<4 {
    total += i
}
print(total)
// Prints "6".

// Functions and Closures

func greet(person: String, day: String) -> String {
    return "Hello \(person), today is \(day)"
}
let greetString = greet(person: "Bob", day: "Tuesday")
print(greetString)
// Prints "Hello Bob, today is Tuesday"

func greetTwo(_ person: String, on day: String) -> String {
    return "Hello \(person), today is \(day)"
}
let greetStringTwo = greetTwo("John", on: "Wednesday")
print(greetStringTwo)
// Prints "Hello John, today is Wednesday"

func calculateStatistics(scores: [Int]) -> (min: Int, max: Int, sum: Int) {
    var min = scores[0]
    var max = scores[0]
    var sum = 0

    for score in scores {
        if score > max {
            max = score
        } else if score < min {
            min = score
        }
        sum += score
    }

    return (min, max, sum)
}

let statistics = calculateStatistics(scores: [5, 3, 100, 3, 9])
print(statistics)
// Prints "(min: 3, max: 100, sum: 120)"
print(statistics.sum)
// Prints "120"
print(statistics.2)
// Prints "120"

func returnFifteen() -> Int {
    var y = 10
    func add() {
        y += 5
    }
    add()
    return y
}
let returnedValue = returnFifteen()
print(returnedValue)

func makeIncrementer() -> ((Int) -> Int) {
    func addOne(number: Int) -> Int {
        return 1 + number
    }
    return addOne
}

var increment = makeIncrementer()
let resultValue = increment(7)
print(resultValue)
// Prints "8"

func hasAnyMatches(list: [Int], condition: (Int) -> Bool) -> Bool {
    for item in list {
        if condition(item) {
            return true
        }
    }
    return false
}

func lessThanTen(number: Int) -> Bool {
    return number < 10
}

var numbers = [20, 19, 7, 12]
let boolValue = hasAnyMatches(list: numbers, condition: lessThanTen)
print(boolValue)
// Prints "true"

let newNumbers = numbers.map({ (number: Int) -> Int in
    let result = 3 * number
    return result
})
print(newNumbers)
// Prints "[60, 57, 21, 36]"

let newNumbersTwo = numbers.map({ (number: Int) -> Int in
    if (number % 2) == 1 {
        return 0
    }
    return number
})
print(newNumbersTwo)
// Prints "[20, 0, 0, 12]"

let mappedNumbers = numbers.map({ number in 3 * number })
print(mappedNumbers)
// Prints "[60, 57, 21, 36]"

let sortedNumbers = numbers.sorted { $0 > $1 }
print(sortedNumbers)
// Prints "[20, 19, 12, 7]"

// Objects and Classes

class Shape {
    var numberOfSides = 0

    func simpleDescription() -> String {
        return "A shape with \(numberOfSides) sides."
    }
}

var shape = Shape()
shape.numberOfSides = 7
var shapeDescription = shape.simpleDescription()
print(shapeDescription)
// Prints "A shape with 7 sides."

class NamedShape {
    var numberOfSides: Int = 0
    var name: String

    init(name: String) {
        self.name = name
    }

    func simpleDescription() -> String {
        return "A shape with \(numberOfSides) sides."
    }
}

// Note: use deinit if you want to perform any cleanup before the object is deallocated

class Square: NamedShape {
    var sideLength: Double

    init(sideLength: Double, name: String) {
        self.sideLength = sideLength
        super.init(name: name)
        numberOfSides = 4
    }

    func area() -> Double {
        return sideLength * sideLength
    }

    override func simpleDescription() -> String {
        return "A square with sides of length \(sideLength)"
    }
}

let testSquare = Square(sideLength: 5.2, name: "my test square")
let testSquareArea = testSquare.area()
print(testSquareArea)
// Prints "27.040000000000003"
let testSquareDescription = testSquare.simpleDescription()
print(testSquareDescription)
// Prints "A square with sides of length 5.2"

class Circle: NamedShape {
    var radius: Double

    init(radius: Double, name: String) {
        self.radius = radius
        super.init(name: name)
    }

    func area() -> Double {
        return 3.14 * radius * radius
    }

    override func simpleDescription() -> String {
        return "A circle with the radius of \(radius)."
    }
}

let testCircle = Circle(radius: 5, name: "my test circle")
let testCircleArea = testCircle.area()
print(testCircleArea)
// Prints "78.5"

let testCircleDescription = testCircle.simpleDescription()
print(testCircleDescription)
// Prints "A circle with the radius of 5.0."

class EquilateralTriangle: NamedShape {
    var sideLength: Double

    init(sideLength: Double, name: String) {
        self.sideLength = sideLength
        super.init(name: name)
        numberOfSides = 3
    }

    var perimeter: Double {
        get {
            return 3.0 * sideLength
        }
        set {
            sideLength = newValue / 3.0
        }
    }

    override func simpleDescription() -> String {
        return "An equilateral triangle with the sides of length \(sideLength)."
    }
}

var testTriangle = EquilateralTriangle(sideLength: 3.1, name: "a triangle")
print(testTriangle.perimeter)
// Prints "9.3"

testTriangle.perimeter = 9.9
print(testTriangle.sideLength)
// Prints "3.3000000000000003"

class TriangleAndSquare {
    var triangle: EquilateralTriangle {
        willSet {
            square.sideLength = newValue.sideLength
        }
    }

    var square: Square {
        willSet {
            triangle.sideLength = newValue.sideLength
        }
    }

    init(size: Double, name: String) {
        square = Square(sideLength: size, name: name)
        triangle = EquilateralTriangle(sideLength: size, name: name)
    }
}

let triangleAndSquare = TriangleAndSquare(size: 10, name: "another test shape")
print(triangleAndSquare.square.sideLength)
// Prints "10.0"
print(triangleAndSquare.triangle.sideLength)
// Prints "10.0"
triangleAndSquare.square = Square(sideLength: 50, name: "larger square")
print(triangleAndSquare.square.sideLength)
// Prints "50.0"
print(triangleAndSquare.triangle.sideLength)
// Prints "50.0"

let optionalSquare: Square? = Square(sideLength: 2.5, name: "optional square")
let optionalSideLength = optionalSquare?.sideLength

// Enumerations and Structures

enum Rank: Int, CaseIterable {
    case ace = 1
    case two, three, four, five, six, seven, eight, nine, ten
    case jack, queen, king

    func simpleDescription() -> String {
        switch self {
        case .ace:
            return "ace"
        case .jack:
            return "jack"
        case .queen:
            return "queen"
        case .king:
            return "king"
        default:
            return String(self.rawValue)
        }
    }
}

let ace = Rank.ace
let fourValue = Rank.four
print(ace.rawValue)
// Prints "1"
print(ace.simpleDescription())
// Prints "ace"
print(fourValue.simpleDescription())
// Prints "4"

extension Rank {
    func compareRanks(rankA: Rank, rankB: Rank) -> Rank {
        return rankA.rawValue > rankB.rawValue ? rankA : rankB
    }
}

// Note: swift assigns the raw values starting at zero and incrementing by one each time
// You can change it by giving 1 to the first value
// Use the init?(rawValue:) initializer to make an instance of an enumeration from a raw value.

if let convertedRank = Rank(rawValue: 3) {
    let threeDescription = convertedRank.simpleDescription()
    print(threeDescription)
    // Prints "3"
}

enum Suit: CaseIterable {
    case spades, hearts, diamonds, clubs

    func simpleDescription() -> String {
        switch self {
        case .spades:
            return "spades"
        case .hearts:
            return "hearts"
        case .diamonds:
            return "diamonds"
        case .clubs:
            return "clubs"
        }
    }

    func color() -> String {
        switch self {
        case .spades, .clubs:
            return "black"
        case .hearts, .diamonds:
            return "red"
        }
    }
}

let hearts = Suit.hearts
let heartsDescription = hearts.simpleDescription()
print(heartsDescription)
// Prints "hearts"
print(hearts.color())
// Prints "red"

enum ServerResponse {
    case result(String, String)
    case failure(String)
}

let success = ServerResponse.result("6:00 am", "8.09 pm")
let failure = ServerResponse.failure("Out of cheese.")

switch success {
    case let .result(sunrise, sunset):
        print("Sunrise is at \(sunrise) and sunset is at \(sunset)")
    case let .failure(message):
        print("Failure... \(message)")
}
// Prints "Sunrise is at 6:00 am and sunset is at 8.09 pm"

struct Card {
    var rank: Rank
    var suit: Suit

    func simpleDescription() -> String {
        return "The \(rank.simpleDescription()) of \(suit.simpleDescription())"
    }
}

let threeOfSpades = Card(rank: .three, suit: .spades)
let threeOfSpadesDescription = threeOfSpades.simpleDescription()
print(threeOfSpadesDescription)
// Prints "The 3 of spades"

var deck: [Card] = []

for suit in Suit.allCases {
    for rank in Rank.allCases {
        deck.append(Card(rank: rank, suit: suit))
    }
}

print(deck)
// Prints a array of all deck of cards

// Note: If we want to iterate over enum cases, it should be confirmed to CaseIterable

// Concurrency

func fetchUserID(from server: String) async -> Int {
    if server == "primary" {
        return 97
    }
    return 501
}

func fetchUserName(from server: String) async -> String {
    let userID = await fetchUserID(from: server)
    if userID == 501 {
        return "John Appleseed"
    }
    return "Guest"
}

Task {
    let userIDValue = await fetchUserID(from: "primary")
    print(userIDValue)
    // Prints "97"
}

Task {
    let userNameValue = await fetchUserName(from: "primary")
    print(userNameValue)
    // Prints "Guest"
}

func connectUser(from server: String) async {
    async let userID = fetchUserID(from: server)
    async let userName = fetchUserName(from: server)
    let greeting = await "Hello \(userName), user ID \(userID)"
    print(greeting)
}

Task {
    await connectUser(from: "primary")
    // Prints "Hello Guest, user ID 97"
}

let userIDs = await withTaskGroup(of: Int.self) { group in
    for server in ["primary", "secondary", "development"] {
        group.addTask {
            await fetchUserID(from: server)
        }
    }

    var results: [Int] = []
    for await result in group {
        results.append(result)
    }
    return results
}

print(userIDs)
// Prints "[97, 501, 501]"

actor ServerConnection {
    var server: String = "primary"
    private var activeUsers: [Int] = []

    func connect() async -> Int {
        let userID = await fetchUserID(from: server)
        // ... communicate with server
        activeUsers.append(userID)
        return userID
    }
}

let server = ServerConnection()
let userID = await server.connect()

// Protocols

protocol ExampleProtocol {
    var simpleDescription: String { get }
    var anotherProperty: Int { get }
    mutating func adjust()
}

class SimpleClass: ExampleProtocol {
    var simpleDescription: String = "A very simple class."
    var anotherProperty: Int = 69105

    var secondProperty: Int = 20

    func adjust() {
        simpleDescription += " Now 100% adjusted."
    }
}

var a = SimpleClass()
a.adjust()
let aDescription = a.simpleDescription

struct SimpleStructure: ExampleProtocol {
    var simpleDescription: String = "A simple structure"
    var anotherProperty: Int = 69105

    mutating func adjust() {
        simpleDescription += " (adjusted)"
    }
}

var b = SimpleStructure()
b.adjust()
let bDescription = b.simpleDescription

extension Int: ExampleProtocol {
    var simpleDescription: String {
        return "The number \(self)"
    }

    var anotherProperty: Int {
        return 12
    }

    mutating func adjust() {
        self += 42
    }
}

print(7.simpleDescription)
// Prints "The number 7"

// Note: Extensions cannot have stored properties

protocol DoubleExtension {
    var absoluteValue: Double { get }
    mutating func addValue()
}

extension Double: DoubleExtension {
    var absoluteValue: Double {
        return 20
    }

    mutating func addValue() {
        self += absoluteValue
        print(self)
    }
}

var aDoubleValue = 22.5
aDoubleValue.addValue()
// Prints "42.5"

let protocolValue: any ExampleProtocol = a
print(protocolValue.simpleDescription)
// Prints "A very simple class. Now 100% adjusted."
// print(protocolValue.secondProperty) // Gives "value of type 'any ExampleProtocol' has no member 'secondProperty'" error

// Instead we need to use below code
print((protocolValue as? SimpleClass)?.secondProperty)
// Prints "Optional(20)"

// Error Handling

enum PrinterError: Error {
    case outOfPaper
    case noToner
    case onFire
}

func send(job: Int, toPrinter printerName: String) throws -> String {
    if printerName == "Never Has Toner" {
        throw PrinterError.noToner
    }
    return "Job sent"
}

do {
    let printerResponse = try send(job: 1040, toPrinter: "Bi Sheng")
    print(printerResponse)
} catch {
    print(error)
}
// Prints "Job sent"

do {
    let printerResponse = try send(job: 1440, toPrinter: "Gutenberg")
    print(printerResponse)
    throw PrinterError.onFire
} catch PrinterError.onFire {
    print("I'll just put this over here, with the rest of the fire.")
} catch let printerError as PrinterError {
    print("Printer Error: \(printerError).")
} catch {
    print(error)
}
// Prints "Job sent"
// Prints "I'll just put this over here, with the rest of the fire."

// Note: you can use try? instead of handling do catch

let printerSuccess = try? send(job: 1884, toPrinter: "Mergenthaler")
let printerFailure = try? send(job: 1885, toPrinter: "Never Has Toner")
print(printerSuccess ?? "nil")
// Prints "Job sent"
print(printerFailure ?? "nil")
// Prints "nil"

var fridgeIsOpen = false
let fridgeContent = ["milk", "eggs", "leftovers"]

func fridgeContains(_ food: String) -> Bool {
    fridgeIsOpen = true
    defer {
        fridgeIsOpen = false
    }

    let result = fridgeContent.contains(food)
    return result
}

if fridgeContains("banana") {
    print("Found a banana")
}

print(fridgeIsOpen)
// Prints "false"

// Note: The code is executed regardless of whether the function throws an error

// Generics

func makeArray<T>(repeating item: T, numberOfTimes: Int) -> [T] {
    var result: [T] = []
    for _ in 0..<numberOfTimes {
        result.append(item)
    }
    return result
}

let genericArray = makeArray(repeating: "knock", numberOfTimes: 4)
print(genericArray)
// Prints "["knock", "knock", "knock", "knock"]"

// Reimplement the swift standard library's optional type

enum OptionalValue<T> {
    case none
    case some(T)
}

var possibleInteger: OptionalValue<Int> = .none
possibleInteger = .some(100)

// Note: you can use where - to require the type to implement a protocol, 
// to require two types to be the same, or to require a class to have a particular superclass.

func anyCommonElements<T: Sequence, U: Sequence>(_ lhs: T, _ rhs: U) -> Bool
    where T.Element: Equatable, T.Element == U.Element
{
    for lhsItem in lhs {
        for rhsItem in rhs {
            if lhsItem == rhsItem {
                return true
            }
        }
    }
    return false
}

// Note: T.Element == U.Element is a same-type constraint
// Writing <T: Equatable> is the same as writing <T> ... where T: Equatable.

let hasCommonElements = anyCommonElements([1, 2, 3], [3])
print(hasCommonElements)
// Prints "true"

