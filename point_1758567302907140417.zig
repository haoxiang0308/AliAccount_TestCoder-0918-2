// Point structure in Zig
const std = @import("std");

pub const Point = struct {
    x: f32,
    y: f32,
    
    // Method to calculate distance from origin
    pub fn distanceFromOrigin(self: Point) f32 {
        return std.math.sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Method to calculate distance to another point
    pub fn distanceTo(self: Point, other: Point) f32 {
        const dx = self.x - other.x;
        const dy = self.y - other.y;
        return std.math.sqrt(dx * dx + dy * dy);
    }
};

// Example usage
pub fn main() void {
    const point1 = Point{ .x = 3.0, .y = 4.0 };
    const point2 = Point{ .x = 0.0, .y = 0.0 };
    
    std.debug.print("Point 1: ({d}, {d})\n", .{ point1.x, point1.y });
    std.debug.print("Distance from origin: {d}\n", .{point1.distanceFromOrigin()});
    
    std.debug.print("Point 2: ({d}, {d})\n", .{ point2.x, point2.y });
    std.debug.print("Distance between points: {d}\n", .{point1.distanceTo(point2)});
}