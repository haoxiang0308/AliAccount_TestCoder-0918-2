struct Point {
    var x: Double
    var y: Double
    
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Optional: A default initializer
    init() {
        self.x = 0.0
        self.y = 0.0
    }
}

// Example usage:
let point1 = Point(x: 3.5, y: 4.2)
let origin = Point()

print("Point 1: (\(point1.x), \(point1.y))")
print("Origin: (\(origin.x), \(origin.y))")