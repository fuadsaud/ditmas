(local {: autoload} (require :nfnl.module))
(local treesitter (autoload :nvim-treesitter))

(local ignored-languages [:norg :scfg])

(fn setup []
  (treesitter.setup {})

  (treesitter.install
    (vim.tbl_filter #(not (vim.list_contains ignored-languages $1))
                    (treesitter.get_available)))

  (vim.api.nvim_create_autocmd
    :FileType
    {:group (vim.api.nvim_create_augroup :treesitter-features {:clear true})
     :callback
     (fn [{: buf}]
       (when (pcall vim.treesitter.start buf)
         (tset (. vim.bo buf) :indentexpr "v:lua.require'nvim-treesitter'.indentexpr()")))}))

{: setup}
