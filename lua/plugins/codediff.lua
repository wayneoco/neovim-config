-- codediff.nvim: VSCode-style side-by-side/inline diffs, live repo review, history and conflicts.
-- Downloads a prebuilt native diff library (libvscode_diff) from GitHub releases on first use;
-- pinned to tagged releases so the plugin always matches a published binary.
return {
  "esmuellert/codediff.nvim",
  version = "*",
  cmd = "CodeDiff",
  keys = {
    { "<leader>gv", "<cmd>CodeDiff<cr>", desc = "CodeDiff (Changes)" },
    { "<leader>gH", "<cmd>CodeDiff history %<cr>", desc = "CodeDiff File History" },
    { "<leader>gV", "<cmd>CodeDiff history<cr>", desc = "CodeDiff Repo History" },
  },
  opts = {},
}
