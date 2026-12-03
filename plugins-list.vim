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

Plug 'mileszs/ack.vim', { 'commit': 'b9ceb0f9eec504e18b67f43ab9c6ba2bd5b80c2d' } " 1.0.9
Plug 'kien/ctrlp.vim', { 'commit': 'c1646e3c28d75bcc834af4836f4c6e12296ba891' } " 1.79
Plug 'scrooloose/nerdtree', { 'commit': '4dada8c04fba25e788ea1836c82f9c18c1166b44' } " 5.0.0
Plug 'jistr/vim-nerdtree-tabs', { 'commit': '0decec122e9bb3e9328b01fa20a9650e79cc6ca7' } " v1.4.6
Plug 'vim-airline/vim-airline', { 'commit': '410429a95c67eed8eeb26681838d3766a2437806' } " v0.8
Plug 'vim-airline/vim-airline-themes', { 'commit': '020b843077f6b2b3b85070b08203babbffbfeaca' }
Plug 'tpope/vim-fugitive', { 'commit': '34719016ec934609387e90804ad49b3d221f0b19' } " v2.2
Plug 'MeanderingProgrammer/render-markdown.nvim', { 'commit': '640a3ec6d538bad17c328be373c7cad0293d9589' } " v8.14.0
Plug 'nvim-tree/nvim-web-devicons', { 'commit': '5b9067899ee6a2538891573500e8fd6ff008440f' } " v0.100

" color scheme
Plug 'chriskempson/vim-tomorrow-theme', { 'commit': 'f45a2ca260d825b6aee72621f8f6158d815ac472' }

call plug#end()
