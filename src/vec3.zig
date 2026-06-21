const std = @import("std");
const m = std.math;

pub const Vec3 = struct {
    x: f64,
    y: f64,
    z: f64,

    pub fn init(x: f64, y: f64, z: f64) Vec3 {
        return Vec3{ .x = x, .y = y, .z = z };
    }

    pub fn negate(self: Vec3) Vec3 {
        return Vec3.init(-self.x, -self.y, -self.z);
    }

    pub fn addAssign(self: *Vec3, v: Vec3) void {
        self.x += v.x;
        self.y += v.y;
        self.z += v.z;
    }

    pub fn mulAssign(self: *Vec3, t: f64) void {
        self.x *= t;
        self.y *= t;
        self.z *= t;
    }

    pub fn divAssign(self: *Vec3, t: f64) void {
        self.mulAssign(1.0 / t);
    }

    pub fn lengthSquared(self: Vec3) f64 {
        return (self.x * self.x) + (self.y * self.y) + (self.z * self.z);
    }

    pub fn length(self: Vec3) f64 {
        return m.sqrt(self.lengthSquared());
    }

    pub fn format(self: Vec3, comptime fmt: []const u8, options: std.fmt.Options, writer: anytype) !void {
        _ = fmt;
        _ = options;

        try writer.print("{d} {d} {d}", .{ self.x, self.y, self.z });
    }
};

pub const Point3 = Vec3;

pub fn addVec(u: Vec3, v: Vec3) Vec3 {
    return Vec3.init(u.x + v.x, u.y + v.y, u.z + v.z);
}

pub fn subVec(u: Vec3, v: Vec3) Vec3 {
    return Vec3.init(u.x - v.x, u.y - v.y, u.z - v.z);
}

pub fn mulVec(u: Vec3, v: Vec3) Vec3 {
    return Vec3.init(u.x * v.x, u.y * v.y, u.z * v.z);
}

pub fn sclrMulVec(t: f64, v: Vec3) Vec3 {
    return Vec3.init(t * v.x, t * v.y, t * v.z);
}

pub fn divVec(v: Vec3, t: f64) Vec3 {
    return Vec3.init(v.x / t, v.y / t, v.z / t);
}

pub fn dot(u: Vec3, v: Vec3) f64 {
    return (u.x * v.x) + (u.y * v.y) + (u.z * v.z);
}

pub fn cross(u: Vec3, v: Vec3) Vec3 {
    return Vec3.init((u.y * v.z) - (u.z * v.y), (u.z * v.x) - (u.x * v.z), (u.x * v.y) - (u.y * v.z));
}

pub fn unitVec(v: Vec3) Vec3 {
    return divVec(v, v.length());
}
