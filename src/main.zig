const userSetup = @import("userSetup.zig");
const dkplib = @import("dkplib.zig");
const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const na = dkplib.neededArg{ .allocator = init.gpa, .io = init.io, .arenaAllocator = init.arena, .map = init.environ_map };
    var user = try userSetup.user.init(na);
    defer user.deinit();
    try user.startingInfo();
    try user.getInputUser();
}
