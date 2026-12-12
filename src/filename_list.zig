const std = @import("std");
const out = @import("arguments.zig");

pub const Folder = struct {
    array_liste: std.ArrayList([]const u8) = .empty,

    pub fn init() Folder {
        return .{};
    }

    //free allocator ArrayList
    pub fn deinit(self: *Folder, gpa: std.mem.Allocator) void {
        for (self.array_liste.items) |value| {
            gpa.free(value);
        }
        defer self.array_liste.deinit(gpa);
    }

    // Add filename on array list
    pub fn add_element(self: *Folder, gpa: std.mem.Allocator, word: []const u8) !void {
        const word_copy = try gpa.dupe(u8, word);
        errdefer gpa.free(word_copy);
        try self.array_liste.append(gpa, word_copy);
    }

    //get quantity file on folder
    pub fn get_size(self: Folder) usize {
        return self.array_liste.items.len;
    }

    //List all file
    pub fn show_list(self: Folder, io: std.Io) !void {
        for (self.array_liste.items) |value| {
            try out.outline(io, "{s}\n", .{value});
        }
    }

    //List file by extension
    pub fn show_list_filter(self: Folder, io: std.Io, ext: anytype) !void {
        for (self.array_liste.items) |value| {
            if (std.mem.endsWith(u8, value, ext.items[2]) == true) {
                try out.outline(io, "{s}\n", .{value});
            }
        }
    }

    //function help
    pub fn help(self: Folder, io: std.Io) !void {
        _ = self;
        const help_text =
            \\USAGE: blist [command] [argument]
            \\
            \\list [path]                   -- List all files in a folder
            \\filter [extension] [path]     -- List all files by extension
            \\count [path]                  -- Count elements in a folder
            \\help                          -- Show this help message
            \\
        ;
        try out.outline(io, help_text, .{});
    }
};
