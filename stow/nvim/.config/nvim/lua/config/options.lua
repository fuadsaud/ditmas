-- [nfnl] fnl/config/options.fnl
local options
local function _1_(_241)
  return _241:append({c = true})
end
options = {shell = os.getenv("SHELL"), encoding = "utf-8", visualbell = true, showmatch = true, title = true, number = true, cursorline = true, colorcolumn = {80, 100, 120}, fillchars = {vert = "\226\148\130"}, list = true, listchars = {tab = "\226\150\182-", trail = "\226\128\162", extends = "\194\187", precedes = "\194\171"}, splitbelow = true, splitright = true, clipboard = "unnamedplus", wildmode = {"longest", "full"}, mouse = "a", undofile = true, autoindent = true, copyindent = true, expandtab = true, tabstop = 2, softtabstop = 2, shiftwidth = 2, shiftround = true, ignorecase = true, smartcase = true, gdefault = true, inccommand = "split", foldlevelstart = 10, foldnestmax = 10, foldmethod = "syntax", completeopt = {"menu", "menuone", "noselect"}, shortmess = _1_, relativenumber = false, showmode = false, swapfile = false, wrap = false}
local disabled_providers = {"node", "perl", "python3", "ruby"}
local function init()
  for _, provider in ipairs(disabled_providers) do
    vim.g[("loaded_" .. provider .. "_provider")] = 0
  end
  for option, value in pairs(options) do
    if ("function" == type(value)) then
      value(vim.opt[option])
    else
      vim.opt[option] = value
    end
  end
  return nil
end
return {init = init}
