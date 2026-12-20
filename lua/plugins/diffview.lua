-- diffview+: VSCode-style review of all changed files, merge conflicts and file history.
-- Actively maintained fork of sindrets/diffview.nvim (same :Diffview* commands).
return {
  "dlyongemallo/diffview-plus.nvim",
  version = "*",
  cmd = {
    "DiffviewOpen",
    "DiffviewClose",
    "DiffviewToggle",
    "DiffviewToggleFiles",
    "DiffviewFocusFiles",
    "DiffviewRefresh",
    "DiffviewFileHistory",
    "DiffviewDiffFiles",
    "DiffviewLog",
  },
  keys = {
    { "<leader>gv", "<cmd>DiffviewToggle<cr>", desc = "Diffview (Toggle)" },
    { "<leader>gH", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview File History" },
    { "<leader>gV", "<cmd>DiffviewFileHistory<cr>", desc = "Diffview Repo History" },
  },
  opts = {},
}
