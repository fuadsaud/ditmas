-- [nfnl] fnl/config/plugins/treesitter.fnl
local _local_1_ = require("nfnl.module")
local autoload = _local_1_.autoload
local treesitter = autoload("nvim-treesitter")
local languages = {"bash", "c", "clojure", "cpp", "csv", "css", "diff", "dockerfile", "editorconfig", "fennel", "fish", "git_config", "git_rebase", "gitattributes", "gitcommit", "gitignore", "glimmer", "go", "gomod", "graphql", "hcl", "hjson", "html", "http", "ini", "java", "javascript", "jq", "jsdoc", "json", "json5", "just", "kotlin", "lua", "luadoc", "make", "markdown", "markdown_inline", "nix", "printf", "python", "query", "regex", "rust", "scss", "sql", "ssh_config", "swift", "terraform", "toml", "tsx", "typescript", "vim", "vimdoc", "vue", "xml", "yaml"}
local function setup()
  treesitter.setup({})
  treesitter.install(languages)
  local function _3_(_2_)
    local buf = _2_.buf
    if pcall(vim.treesitter.start, buf) then
      vim.bo[buf]["indentexpr"] = "v:lua.require'nvim-treesitter'.indentexpr()"
      return nil
    else
      return nil
    end
  end
  return vim.api.nvim_create_autocmd("FileType", {group = vim.api.nvim_create_augroup("treesitter-features", {clear = true}), callback = _3_})
end
return {setup = setup}
