const std = @import("std");

// Although we could use a random name for the build file, Zig conventionally uses "build.zig"
// However, I'll create the standard build.zig file for the simple program

pub fn build(b: *std.Build) void {
    // Standard target for the program
    const target = b.standardTargetOptions(.{});
    
    // Standard build mode
    const optimize = b.standardOptimizeOption(.{});

    // Create executable
    const exe = b.addExecutable(.{
        .name = "hello",
        .root_source_file = b.path("hello.zig"),
        .target = target,
        .optimize = optimize,
    });

    // Add the executable to the installation step
    b.installArtifact(exe);

    // Create a run step for convenience
    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());
    
    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);
}