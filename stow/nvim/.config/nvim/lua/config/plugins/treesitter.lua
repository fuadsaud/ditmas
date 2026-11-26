-- [nfnl] fnl/config/plugins/treesitter.fnl
local _local_1_ = require("nfnl.module")
local autoload = _local_1_.autoload
local treesitter = autoload("nvim-treesitter")
local ignored_languages = {"norg", "scfg"}
local function setup()
  treesitter.setup({})
  local function _2_(_241)
    return not vim.list_contains(ignored_languages, _241)
  end
  treesitter.install(vim.tbl_filter(_2_, treesitter.get_available()))
  local function _4_(_3_)
    local buf = _3_.buf
    if pcall(vim.treesitter.start, buf) then
      vim.bo[buf]["indentexpr"] = "v:lua.require'nvim-treesitter'.indentexpr()"
      return nil
    else
      return nil
    end
  end
  return vim.api.nvim_create_autocmd("FileType", {group = vim.api.nvim_create_augroup("treesitter-features", {clear = true}), callback = _4_})
end
return {setup = setup}
