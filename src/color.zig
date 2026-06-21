const std = @import("std");
const vec3 = @import("vec3.zig");

pub const Color = vec3.Vec3;

pub fn writeColor(writer: *std.Io.Writer, pixelColor: Color) !void {
    const r: f64 = pixelColor.x;
    const g: f64 = pixelColor.y;
    const b: f64 = pixelColor.z;

    const rbyte: i32 = @intFromFloat(255.999 * r);
    const gbyte: i32 = @intFromFloat(255.999 * g);
    const bbyte: i32 = @intFromFloat(255.999 * b);

    try writer.print("{} {} {}\n", .{ rbyte, gbyte, bbyte });
}
