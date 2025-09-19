// Zig structure for storing point information
const std = @import("std");

// Point structure with x and y coordinates
pub const Point = struct {
    x: f64,
    y: f64,
    
    // Method to calculate distance from origin
    pub fn distanceFromOrigin(self: Point) f64 {
        return std.math.sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Method to calculate distance to another point
    pub fn distanceTo(self: Point, other: Point) f64 {
        const dx = self.x - other.x;
        const dy = self.y - other.y;
        return std.math.sqrt(dx * dx + dy * dy);
    }
    
    // Method to create a new point
    pub fn init(x: f64, y: f64) Point {
        return Point{ .x = x, .y = y };
    }
};

// Example usage
pub fn main() void {
    const point1 = Point.init(3.0, 4.0);
    const point2 = Point.init(0.0, 0.0);
    
    std.debug.print("Point 1: ({}, {})\n", .{ point1.x, point1.y });
    std.debug.print("Distance from origin: {}\n", .{point1.distanceFromOrigin()});
    
    std.debug.print("Point 2: ({}, {})\n", .{ point2.x, point2.y });
    std.debug.print("Distance between points: {}\n", .{point1.distanceTo(point2)});
}