import Foundation

struct Point {
    var x: Double
    var y: Double
    
    // Инициализатор
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Метод для вычисления расстояния до другой точки
    func distance(to other: Point) -> Double {
        let deltaX = self.x - other.x
        let deltaY = self.y - other.y
        return sqrt(deltaX * deltaX + deltaY * deltaY)
    }
    
    // Метод для представления точки в виде строки
    func toString() -> String {
        return "Point(x: \(x), y: \(y))"
    }
}