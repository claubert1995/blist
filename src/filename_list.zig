const std = @import("std");
const out = @import("arguments.zig");

pub const Folder = struct {
    array_liste: std.ArrayList([]const u8) = .empty,

    pub fn init() Folder {
        return .{};
    }

    pub fn deinit(self: *Folder, gpa: std.mem.Allocator) void {
        for (self.array_liste.items) |value| {
            gpa.free(value);
        }
        defer self.array_liste.deinit(gpa);
    }

    pub fn add_element(self: *Folder, gpa: std.mem.Allocator, word: []const u8) !void {
        const word_copy = try gpa.dupe(u8, word);
        errdefer gpa.free(word_copy);
        try self.array_liste.append(gpa, word_copy);
    }

    pub fn get_size(self: Folder) usize {
        return self.array_liste.items.len;
    }

    pub fn show_list(self: Folder, io: std.Io) !void {
        for (self.array_liste.items) |value| {
            try out.outline(io, "{s}\n", .{value});
        }
    }

    pub fn show_list_filter(self: Folder) void {
        _ = self;
    }
};
