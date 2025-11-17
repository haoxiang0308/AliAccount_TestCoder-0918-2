const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Define a structure to store point information
const Point = struct {
    x: f32,
    y: f32,
    z: f32 = 0.0, // Optional z-coordinate, default to 0
    label: []const u8 = "", // Optional label for the point

    // Function to initialize a new point
    pub fn init(x: f32, y: f32, z: f32, label: []const u8) Point {
        return Point{
            .x = x,
            .y = y,
            .z = z,
            .label = label,
        };
    }

    // Function to create a 2D point (z defaults to 0)
    pub fn init2D(x: f32, y: f32, label: []const u8) Point {
        return Point{
            .x = x,
            .y = y,
            .z = 0.0,
            .label = label,
        };
    }

    // Function to print the point information
    pub fn display(self: Point) void {
        print("Point({d}, {d}, {d}) - Label: {s}\n", .{ self.x, self.y, self.z, self.label });
    }
};

pub fn main() !void {
    // Create a random number generator
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr("random_seed")));
    var random = prng.random();

    // Create some point instances
    var points = ArrayList(Point).init(std.heap.page_allocator);
    defer points.deinit();

    // Add several points to the list
    try points.append(Point.init2D(10.5, 20.3, "Origin"));
    try points.append(Point.init(5.2, 8.7, 3.1, "Point A"));
    try points.append(Point.init(-2.3, 4.1, 0.0, "Point B"));
    try points.append(Point.init2D(0.0, 0.0, "Zero Point"));

    // Generate a random filename
    var filename_buffer: [20]u8 = undefined;
    const prefix = "point_data_";
    const suffix = ".dat";
    
    // Copy prefix to filename
    @memcpy(filename_buffer[0..prefix.len], prefix);
    
    // Generate random part of the filename
    const random_part_len = 8;
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    for (0..random_part_len) |i| {
        filename_buffer[prefix.len + i] = chars[random.uintAtMost(usize, chars.len - 1)];
    }
    
    // Add suffix
    @memcpy(filename_buffer[prefix.len + random_part_len..prefix.len + random_part_len + suffix.len], suffix);
    
    // Create null-terminated string
    var filename: [21]u8 = undefined;
    @memcpy(filename[0..prefix.len + random_part_len + suffix.len], filename_buffer[0..prefix.len + random_part_len + suffix.len]);
    filename[prefix.len + random_part_len + suffix.len] = 0;
    
    // Print the generated filename
    print("Saving points to file: {s}\n", .{filename[0 .. prefix.len + random_part_len + suffix.len - 1]});

    // Write the points to the file
    const file = try std.fs.cwd().createFile(filename[0 .. prefix.len + random_part_len + suffix.len - 1], .{});
    defer file.close();

    // Write number of points first
    try file.writeAll(std.mem.asBytes(&@as(u32, @intCast(points.items.len))));
    
    // Write each point
    for (points.items) |point| {
        // Write coordinates
        try file.writeAll(std.mem.asBytes(&point.x));
        try file.writeAll(std.mem.asBytes(&point.y));
        try file.writeAll(std.mem.asBytes(&point.z));
        
        // Write label length and label
        const label_len = @as(u32, @intCast(point.label.len));
        try file.writeAll(std.mem.asBytes(&label_len));
        try file.writeAll(point.label);
    }

    print("Successfully saved {d} points to {s}\n", .{ points.items.len, filename[0 .. prefix.len + random_part_len + suffix.len - 1] });

    // Display all points
    print("\nPoints saved:\n", .{});
    for (points.items) |point| {
        point.display();
    }
}