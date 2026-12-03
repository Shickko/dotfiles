local doTransparentBackground = true
local tab_spacing = 2

vim.opt.shiftwidth = tab_spacing
vim.opt.tabstop    = tab_spacing
vim.opt.termguicolors = true
vim.opt.expandtab     = true
vim.opt.number        = true

local function background_transparency(b)
  if (b == false) then return end
  vim.api.nvim_set_hl(0, "Pmenu",       { bg = "none" })
  vim.api.nvim_set_hl(0, "Normal",      { bg = "none" })
  vim.api.nvim_set_hl(0, "NormalLNC",   { bg = "none" })
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
  vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })
end

background_transparency(doTransparentBackground)

local cscheme = require("colorscheme")
if (!cscheme.is_initialized) then cscheme.init() end

cscheme.set_current_scheme(cscheme.cs_main)
cscheme.apply_current_scheme()
