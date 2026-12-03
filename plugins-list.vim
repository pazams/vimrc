" Supply-chain policy:
" - Every plugin is pinned to a full 40-char commit SHA (tags and branches are mutable
"   upstream; SHAs are not). The trailing comment records the tag the SHA corresponds to.
" - Do NOT run a bare :PlugUpdate or :PlugUpgrade. To bump a plugin:
"     git -C ~/.vim/plugged/<name> fetch --tags
"     git -C ~/.vim/plugged/<name> log -p <old-sha>..<new-sha>   " review the diff
"     edit the SHA below, then  :PlugUpdate <name>
" - Avoid plugins with build hooks ('do': npm/go/pip installs) - they pull in unpinned deps.
" - Prefer nvim built-ins where they exist: commenting (gc), editorconfig, LSP
"   (vim.lsp.config/enable), completion (vim.lsp.completion), snippets (vim.snippet).

call plug#begin('~/.vim/plugged')

Plug 'nvim-mini/mini.pick', { 'commit': '8c1f75f8ddd8c9f75d07ed2ab5718d2c3cb65a66' } " v0.18.0
Plug 'nvim-mini/mini.extra', { 'commit': 'e5ecf197f8954d002cb9e85b3715851e2c8d3cd5' } " v0.18.0
Plug 'preservim/nerdtree', { 'commit': '9b465acb2745beb988eff3c1e4aa75f349738230' } " 7.1.3
Plug 'jistr/vim-nerdtree-tabs', { 'commit': '0decec122e9bb3e9328b01fa20a9650e79cc6ca7' } " v1.4.6 (archived)
Plug 'vim-airline/vim-airline', { 'commit': '1586662296c9dc946083e17cb6a4ef0b3e7c0d68' } " v0.12
Plug 'vim-airline/vim-airline-themes', { 'commit': '77aab8c6cf7179ddb8a05741da7e358a86b2c3ab' } " no tags upstream
Plug 'tpope/vim-fugitive', { 'commit': '96c1009fcf8ce60161cc938d149dd5a66d570756' } " v3.7
Plug 'MeanderingProgrammer/render-markdown.nvim', { 'commit': '640a3ec6d538bad17c328be373c7cad0293d9589' } " v8.14.0
Plug 'nvim-tree/nvim-web-devicons', { 'commit': '5b9067899ee6a2538891573500e8fd6ff008440f' } " v0.100

" color scheme
Plug 'chriskempson/vim-tomorrow-theme', { 'commit': 'f45a2ca260d825b6aee72621f8f6158d815ac472' }

call plug#end()
