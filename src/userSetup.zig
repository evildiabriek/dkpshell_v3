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

    narg: dkplib.neededArg,

    pub fn init(nArg: dkplib.neededArg) !@This() {
        return .{
            .aliases = .init(nArg.allocator),
            .pInfo = .{
                .username = try .init(nArg.allocator, "<nouser>"),
                .pwd = try .init(nArg.allocator, "<nopwd>"),
                .git = false,
                .branch = try .init(nArg.allocator, "<nobranch>"),
            },
            .narg = nArg,
        };
    }
    pub fn deinit(self: *@This()) void {
        self.aliases.deinit();
        self.pInfo.username.deinit();
        self.pInfo.pwd.deinit();
        self.pInfo.branch.deinit();
    }

    pub fn startingInfo(self: *@This()) !void {
        try dkplib.cprintn("__stable__: {s}\n__stable__: {}\nUpdate Log:\n -{s}", dkplib.BLUE, self.narg.allocator, .{ dkplib.version, dkplib.stable, dkplib.updateLog });
    }

    pub fn getInputUser(self: *@This()) !void {
        try dkplib.cprintn("Voici le préfix: [ TIME ] [ user@scriptname:actual_path ] (optionnal git branch)\n$ ", dkplib.GREEN, self.narg.allocator, .{});
        if (try dkplib.cinput("username: ", dkplib.BLUE, self.narg, .{})) |buffer| {
            try self.pInfo.username.rewriteAlloc(buffer);
        }
        var sbuff: [std.os.linux.PATH_MAX]u8 = undefined;
        _ = try std.Io.Dir.cwd().realPath(self.narg.io, &sbuff);
        try self.pInfo.pwd.rewriteAlloc(&sbuff);
        zlib.fs._init(self.narg.io, self.narg.allocator);
        if (zlib.fs.File.ifExist(".git")) {
            self.pInfo.git = true;
            try self.pInfo.branch.rewriteAlloc(try self.getGitBranch());
        }
        const IsUpdate = try self.detectUpdate();
        if (IsUpdate.@"0") {
            defer self.narg.allocator.free(IsUpdate.@"1".?);
            try dkplib.cprintn("New version available: {s}", dkplib.ORANGE, self.narg.allocator, .{IsUpdate.@"1".?});
            try dkplib.cprintn("You can download it at https://github.com/evildiabriek/dkpshell_v3", dkplib.ORANGE, self.narg.allocator, .{});
        }
    }

    pub fn getGitBranch(self: *@This()) ![]u8 {
        var str = try string.string.init(self.narg.allocator, "etc");
        defer str.deinit();
        const bf = ".git/config";
        const bff = try zlib.fs.File.readFile(&bf.*, null);
        str.rewrite(bff);
        return blk: {
            if (str.findLast("branch")) |branch| {
                if (str.findAfterChr(branch, '"')) |fquote| {
                    if (str.findAfterChr(fquote + 1, '"')) |squote| {
                        break :blk str.slicing(fquote + 1, squote - 1);
                    }
                }
            }
            break :blk str.slicing(null, null);
        };
    }

    pub fn detectUpdate(self: *@This()) !struct { bool, ?[]u8 } {
        try zlib.net._init(self.narg.allocator, self.narg.io);
        defer zlib.net._deinit();
        const bufferV = try zlib.net.getPageRaw("https://raw.githubusercontent.com/evildiabriek/dkpshell_v3/refs/heads/master/src/version");
        return blk: {
            if (std.mem.eql(u8, dkplib.version, bufferV)) {
                break :blk .{ false, null };
            } else {
                break :blk .{ true, try self.narg.allocator.dupe(u8, bufferV) };
            }
        };
    }
};
