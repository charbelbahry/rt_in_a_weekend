const std = @import("std");
const vec3 = @import("vec3.zig");
const color = @import("color.zig");

pub fn main(init: std.process.Init) !void {
    const cwd = std.Io.Dir.cwd();
    const io = init.io;

    const image_width: u16 = 256;
    const image_height: u16 = 256;

    const file = try std.Io.Dir.createFile(cwd, io, "image.ppm", .{});
    defer file.close(io);

    var buffer: [1024]u8 = undefined;

    var file_writer: std.Io.File.Writer = file.writer(io, &buffer);
    const writer = &file_writer.interface;

    _ = try writer.print("P3\n{} {}\n255\n", .{ image_width, image_height });
    try writer.flush();

    for (0..image_height) |i| {
        std.debug.print("\x1b[2K\rScanlines remaining: {}", .{(image_height - i)});
        for (0..image_width) |j| {
            const pixelColor: color.Color = .init(@as(f64, @floatFromInt(j)) / (image_width - 1), @as(f64, @floatFromInt(i)) / (image_height - 1), 0.0);
            try color.writeColor(writer, pixelColor);
        }
    }
    try writer.flush();
    std.debug.print("\x1b[2K\rDone.\n", .{});
}
