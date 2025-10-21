struct Point {
    var x: Double
    var y: Double
    
    // Initialize with default values
    init() {
        self.x = 0.0
        self.y = 0.0
    }
    
    // Initialize with custom values
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Calculate distance from origin
    func distanceFromOrigin() -> Double {
        return sqrt(x * x + y * y)
    }
    
    // Move point by dx and dy
    mutating func moveBy(dx: Double, dy: Double) {
        x += dx
        y += dy
    }
}

// Example usage:
let origin = Point()
let point = Point(x: 3.0, y: 4.0)

print("Origin: (\(origin.x), \(origin.y))")
print("Point: (\(point.x), \(point.y))")
print("Distance from origin: \(point.distanceFromOrigin())")

var mutablePoint = Point(x: 1.0, y: 2.0)
mutablePoint.moveBy(dx: 2.0, dy: 3.0)
print("Moved point: (\(mutablePoint.x), \(mutablePoint.y))")