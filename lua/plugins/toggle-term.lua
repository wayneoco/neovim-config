return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    local is_windows = vim.fn.has("win32") == 1

    local config = {
      size = 20,
      open_mapping = [[<c-\>]],
      direction = "horizontal",
    }

    -- Windows-specific configuration
    if is_windows then
      local path = vim.env.PATH or os.getenv("PATH") or ""
      config.shell = "pwsh.exe -ExecutionPolicy Bypass -NoLogo"
      config.env = {
        PATH = path .. ";C:\\Program Files\\GitHub CLI",
      }
    end

    require("toggleterm").setup(config)
  end,
}
