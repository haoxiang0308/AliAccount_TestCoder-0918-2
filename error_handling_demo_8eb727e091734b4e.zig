// Define a custom error set
const MyErrors = error{
    FileNotFound,
    PermissionDenied,
    InvalidInput,
    OutOfMemory,
};

// Define a union type that can hold either a success value or an error
const Result = union(enum) {
    success: i32,
    error: MyErrors,
};

// Function that demonstrates error handling with union enums
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .error = MyErrors.InvalidInput };
    }
    
    return Result{ .success = a / b };
}

// Another function that might fail
fn processNumber(input: i32) Result {
    if (input < 0) {
        return Result{ .error = MyErrors.InvalidInput };
    }
    
    if (input > 1000) {
        return Result{ .error = MyErrors.OutOfMemory }; // Just as an example
    }
    
    return Result{ .success = input * 2 };
}

// Function that chains operations and handles errors
fn complexOperation(x: i32, y: i32) Result {
    const division_result = divide(x, y);
    
    // Pattern match to handle the union
    switch (division_result) {
        .success => |value| {
            const processed = processNumber(value);
            return processed;
        },
        .error => |err| {
            return Result{ .error = err };
        },
    }
}

// Main function to demonstrate usage
pub fn main() void {
    // Test division by zero
    const result1 = divide(10, 0);
    switch (result1) {
        .success => |value| std.debug.print("Success: {d}\n", .{value}),
        .error => |err| std.debug.print("Error occurred: {any}\n", .{err}),
    }
    
    // Test valid division
    const result2 = divide(10, 2);
    switch (result2) {
        .success => |value| std.debug.print("Success: {d}\n", .{value}),
        .error => |err| std.debug.print("Error occurred: {any}\n", .{err}),
    }
    
    // Test complex operation
    const result3 = complexOperation(20, 4);
    switch (result3) {
        .success => |value| std.debug.print("Complex operation result: {d}\n", .{value}),
        .error => |err| std.debug.print("Complex operation error: {any}\n", .{err}),
    }
    
    // Test complex operation with error
    const result4 = complexOperation(20, 0);
    switch (result4) {
        .success => |value| std.debug.print("Complex operation result: {d}\n", .{value}),
        .error => |err| std.debug.print("Complex operation error: {any}\n", .{err}),
    }
}

const std = @import("std");