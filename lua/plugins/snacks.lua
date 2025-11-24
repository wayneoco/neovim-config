return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          -- Ensure git status is enabled for the explorer
          git_status = true,
          -- Show ignored files/folders (optional, default is usually false)
          ignored = true,
        },
      },
      formatters = {
        file = {
          -- This ensures the git status color is applied to the filename
          git_status_hl = true,
        },
      },
    },
  },
}
