const std = @import("std");
const arr = @import("filename_list.zig");

//function argument getter
pub fn get_argument(gpa: std.mem.Allocator, args: std.process.Args) !std.ArrayList([]const u8) {
    var list_argument: std.ArrayList([]const u8) = .empty;

    const arg = try args.toSlice(gpa);

    //clean memory
    defer gpa.free(arg);
    errdefer list_argument.deinit(gpa);

    //add element in array
    for (arg) |value| {
        try list_argument.append(gpa, value);
    }

    return list_argument;
}

pub fn work(list_argument: std.ArrayList([]const u8), dir: std.Io.Dir, io: std.Io, list: *arr.Folder, gpa: std.mem.Allocator) !void {
    const chemin = std.mem.trim(u8, list_argument.getLast(), "\r\n");
    //open directory and return error if FileNotFound
    const dos = std.Io.Dir.openDir(dir, io, chemin, .{ .iterate = true }) catch |err| switch (err) {
        error.FileNotFound, error.NotDir => {
            std.debug.print("Dossier introuvable ou invalide : '{s}'\n", .{chemin});
            return;
        },
        else => return err,
    };

    //close file
    defer dos.close(io);
    var it = dos.iterate();

    while (try it.next(io)) |val| {
        try list.add_element(gpa, val.name);
    }
}

//this function for write to stdout file system
pub fn outline(io: std.Io, comptime fmt: []const u8, args: anytype) !void {
    var b: [1024]u8 = undefined;
    var writer = std.Io.File.stdout().writerStreaming(io, &b);

    const out = &writer.interface;

    try out.print(fmt, args);

    try out.flush();
}
