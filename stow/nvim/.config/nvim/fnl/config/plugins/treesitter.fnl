(local {: autoload} (require :nfnl.module))
(local treesitter (autoload :nvim-treesitter))

(local languages
  [:bash :c :clojure :cpp :csv :css :diff :dockerfile :editorconfig
   :fennel :fish :git_config :git_rebase :gitattributes :gitcommit
   :gitignore :glimmer :go :gomod :graphql :hcl :hjson :html :http :ini
   :java :javascript :jq :jsdoc :json :json5 :just :kotlin :lua :luadoc
   :make :markdown :markdown_inline :nix :printf :python :query :regex
   :rust :scss :sql :ssh_config :swift :terraform :toml :tsx :typescript
   :vim :vimdoc :vue :xml :yaml])

(fn setup []
  (treesitter.setup {})

  (treesitter.install languages)

  (vim.api.nvim_create_autocmd
    :FileType
    {:group (vim.api.nvim_create_augroup :treesitter-features {:clear true})
     :callback
     (fn [{: buf}]
       (when (pcall vim.treesitter.start buf)
         (tset (. vim.bo buf) :indentexpr "v:lua.require'nvim-treesitter'.indentexpr()")))}))

{: setup}
