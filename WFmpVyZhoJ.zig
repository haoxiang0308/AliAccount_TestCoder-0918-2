// Point structure in Zig
const std = @import("std");

// Define a Point structure with x and y coordinates
pub const Point = struct {
    x: f64,
    y: f64,

    // Function to create a new point
    pub fn init(x: f64, y: f64) Point {
        return Point{ .x = x, .y = y };
    }

    // Function to calculate distance from origin
    pub fn distanceFromOrigin(self: Point) f64 {
        return std.math.sqrt(self.x * self.x + self.y * self.y);
    }

    // Function to print point information
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

// Main function for demonstration
pub fn main() void {
    // Create a point
    var point = Point.init(3.0, 4.0);
    
    // Print point information
    point.print();
    
    // Calculate and print distance from origin
    const distance = point.distanceFromOrigin();
    std.debug.print("Distance from origin: {d}\n", .{distance});
}