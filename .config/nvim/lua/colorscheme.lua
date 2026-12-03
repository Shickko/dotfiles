local ts = require("nvim-treesitter")
local rs = {
  is_initialized = false,
  current_scheme = 0
}
rs.cs_main = {
  scheme_important = "#F94878",
  scheme_index = "#F5276C",
  scheme_light = "#FFACB9",
  scheme_dark  = "#700529",
  scheme_func  = "#63DFF8",
  scheme_var   = "#27D3F5",
  scheme_val   = "#27F5B0",
}

local function ts_apply_highlights_glob()
  if (rs.current_scheme == 0) then return 1 end
  vim.api.nvim_set_hl(0, "@comment",      { fg = rs.current_scheme.scheme_dark, italic = true})
  vim.api.nvim_set_hl(0, "@type.builtin", { fg = rs.current_scheme.scheme_index })
  vim.api.nvim_set_hl(0, "@type",         { fg = rs.current_scheme.scheme_index })
  return 0
end

local function ts_apply_highlights_cpp()
  if (rs.current_scheme == 0) then return 1 end
  local c = rs.current_scheme
  local groups = {
    ["@keyword.conditional.cpp"] = { fg = c.scheme_important, bold = true },
    ["@keyword.modifier.cpp"]    = { fg = c.scheme_important, bold = true },
    ["@keyword.return.cpp"]      = { fg = c.scheme_important, bold = true },
    ["@keyword.repeat.cpp"]      = { fg = c.scheme_important, bold = true },
    ["@keyword.type.cpp"]        = { fg = c.scheme_important, bold = true },
    ["@keyword.cpp"]             = { fg = c.scheme_important, bold = true },

    ["@keyword.directive.define.cpp"] = { fg = c.scheme_light },
    ["@keyword.directive.cpp"]        = { fg = c.scheme_light },
    ["@keyword.import.cpp"]           = { fg = c.scheme_light },
    ["@constant.macro.cpp"]           = { fg = c.scheme_light },
    ["@constant.cpp"]                 = { fg = c.scheme_light },

    ["@variable.parameter.cpp"] = { fg = c.scheme_var },
    ["@variable.member.cpp"]    = { fg = c.scheme_var },
    ["@variable.cpp"]           = { fg = c.scheme_var },
    ["@character.cpp"]          = { fg = c.scheme_val },
    ["@string.cpp"]             = { fg = c.scheme_val },
    ["@number.cpp"]             = { fg = c.scheme_val },
    ["@boolean.cpp"]            = { fg = c.scheme_val },

    ["@function.call.cpp"] = { fg = c.scheme_func },
    ["@function.cpp"]      = { fg = c.scheme_func },
    ["@module.cpp"]        = { fg = c.scheme_index },
  }
  for group, opts in pairs(groups) do
    vim.api.nvim_set_hl(0, group, opts)
  end
  return 0
end

function rs.set_current_scheme(tar)
  rs.current_scheme = tar
end

function rs.apply_current_scheme()
  if (!rs.is_initialized) then return 1 end
  local status = 0
  status = status + ts_apply_highlights_glob()
  status = status + ts_apply_highlights_cpp()
  return status
end

function rs.apply_scheme(tar)
  if (!rs.is_initialized) then return 1 end
  local status = 0
  rs.set_current_scheme(tar)
  status = status + ts_apply_highlights_glob()
  status = status + ts_apply_highlights_cpp()
  return status
end

function rs.init()
  ts.setup({
    ensure_installed = { "c", "cpp", "rust", "python" },
    highlight = { 
      enable = true
    },
  })
  vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function(args)
      pcall(vim.treesitter.start, args.buf)
    end,
  })
  vim.api.nvim_create_autocmd("ColorScheme", {
    pattern = "*",
    callback = function(args)
      ts_apply_highlights_glob()
      ts_apply_highlights_cpp()
    end,
  })
  rs.is_initialized = true
end

return rs
