const std = @import("std");
const arr = @import("filename_list.zig");
const arg = @import("arguments.zig");

// Program name: blist (Basic List)
// Version: 0.0.1
// Author: Jonasson Claubert Joachin
// Objective: Learn the basics of Zig version 0.17.1
// Date: December 5, 2026

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const dir = std.Io.Dir.cwd();
    const gpa = std.heap.page_allocator;

    //arguments capture
    const args: std.process.Args = init.minimal.args;
    var list_argument = try arg.get_argument(gpa, args);
    defer list_argument.deinit(gpa);

    //==================================================================
    //Folder initialize and destroy pointer
    var list = arr.Folder.init();
    defer list.deinit(gpa);
    //==================================================================
    //loop folder
    if (std.mem.eql(u8, list_argument.getLast(), "help") != true) {
        try arg.work(list_argument, dir, io, &list, gpa);
    }

    //std.debug.print("{}\n", .{std.mem.eql(u8, list_argument.getLast(), "help")});

    if (list_argument.items.len < 2) {
        std.debug.print("Usage : blist <commande> [chemin]\n", .{});
        return;
    }

    if (std.meta.stringToEnum(ArgumentCommand, list_argument.items[1])) |argu| {
        try switch (argu) {
            .list => list.show_list(init.io),
            .filter => try list.show_list_filter(init.io, &list_argument),
            .count => std.debug.print("{} Elements \n", .{list.get_size()}),
            .help => try list.help(init.io),
        };
    } else {
        try arg.outline(io, "Commande inconnue : '{s}'. Commandes valides : list, filter, count.\n", .{list_argument.items[1]});
    }
}

const ArgumentCommand = enum { list, filter, count, help };
