const std = @import("std");
const zlib = @import("zlib");
const dkplib = @import("dkplib.zig");
const string = zlib.string;

pub const promptInfo = struct {
    username: string.string,
    pwd: string.string,
    git: bool,
    branch: string.string,
};

pub const user = struct {
    pInfo: promptInfo,
    aliases: std.StringHashMap([]const u8),

    pub fn init(nArg: dkplib.neededArg)
};

