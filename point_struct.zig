// Zig structure to store point information
const std = @import("std");

// Define the Point structure
pub const Point = struct {
    x: f64,
    y: f64,
    
    // Constructor function
    pub fn init(x: f64, y: f64) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Function to display point information
    pub fn display(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
    
    // Function to calculate distance from origin
    pub fn distanceFromOrigin(self: Point) f64 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
};

// Example usage
pub fn main() void {
    // Create a point instance
    var point = Point.init(3.5, 4.2);
    
    // Display the point
    point.display();
    
    // Calculate distance from origin
    const distance = point.distanceFromOrigin();
    std.debug.print("Distance from origin: {d}\n", .{distance});
}