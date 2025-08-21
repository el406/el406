require("spadeconfig.remap")
require("spadeconfig.set")


local M = {}
M.copmilers = { vim.fn.getenv('CC'),"g++", "cc", "gcc", "clang", "cl", "zig" }
vim.opt_local.makeprg = "gcc -std=c11"

print("teehee")
