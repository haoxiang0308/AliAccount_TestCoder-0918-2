// Point structure in Zig
// This structure represents a point in 2D space

const std = @import("std");
const print = std.debug.print;

// Define a Point structure
pub const Point = struct {
    x: f32,
    y: f32,
    
    // Method to create a new point
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Method to calculate distance from origin
    pub fn distanceFromOrigin(self: Point) f32 {
        return std.math.sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Method to print point information
    pub fn printInfo(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

// Example usage
pub fn main() void {
    var point = Point.init(3.0, 4.0);
    point.printInfo();
    print("Distance from origin: {d}\n", .{ point.distanceFromOrigin() });
}