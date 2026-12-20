-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Wrap long lines by default (LazyVim disables wrap); toggle per window with <leader>uw
vim.opt.wrap = true

-- Check if the current OS is Windows (win32 is the Vim identifier)
if vim.fn.has("win32") == 1 then
  -- Set the shell to PowerShell, which is the preferred modern shell
  vim.opt.shell = "powershell.exe"

  -- PowerShell requires this option for arguments/paths to be handled correctly
  vim.opt.shellcmdflag =
    -- '-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String((Get-Content -Raw -Path "$1" | Select-Object -First 1))) | Invoke-Expression'
    "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command"
  -- Tell Neovim where PowerShell stores temporary files
  vim.opt.shellxquote = ""
end
