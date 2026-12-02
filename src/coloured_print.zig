const std = @import("std");

pub const BLACK = 0;
pub const RED = 1;
pub const BLUE = 2;
pub const ORANGE = 3;
pub const YELLOW = 4;
pub const GREEN = 5;
pub const RESET = 6;

const colors = [7][]const u8{
    "\x1b[30m",
    "\x1b[31m",
    "\x1b[34m",
    "\x1b[38;5;208m",
    "\x1b[93m",
    "\x1b[32m",
    "\x1b[0m",
};

pub fn cprintn(comptime fmt: []const u8, clr: comptime_int, gpa: std.mem.Allocator, args: anytype) !void {
    const fmtt = try gpa.print(fmt, args);
    defer gpa.free(fmtt);
    std.debug.print("{s}{s}{s}\n", .{ colors[clr], fmtt, colors[6] });
}

pub fn cprint(comptime fmt: []const u8, clr: comptime_int, gpa: std.mem.Allocator, args: anytype) !void {
    const fmtt = try gpa.print(fmt, args);
    defer gpa.free(fmtt);
    std.debug.print("{s}{s}{s}", .{ colors[clr], fmtt, colors[6] });
}
