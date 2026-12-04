"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => mini.pick + mini.extra (files, grep, buffers, MRU)
"    replaces ctrlp.vim + ack.vim. Uses rg (incl. hidden files, minus .git/);
"    respects .gitignore. rg flags live in ~/.vim_runtime3/ripgreprc.
"    In a picker: <Tab> preview, <C-x>/<C-v>/<C-t> split/vsplit/tab,
"    <C-q> results -> quickfix.
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
lua <<EOF
require('mini.pick').setup()
require('mini.extra').setup()
-- Only the mappings below are exposed. :Pick would reach pickers that can show
-- terminal contents (builtin buffers preview, buf_lines in a terminal, registers).
pcall(vim.api.nvim_del_user_command, 'Pick')
local P, X = MiniPick.builtin, MiniExtra.pickers

-- like ctrlp's 'ra': search from the git root, else cwd
local function root() return vim.fs.root(0, '.git') or vim.fn.getcwd() end

-- run a picker with rg reading ~/.vim_runtime3/ripgreprc (--hidden, minus .git/).
-- mini.pick has no option for extra rg flags, but rg honours RIPGREP_CONFIG_PATH.
-- MiniPick.start blocks until the picker closes and every rg spawn happens inside
-- it, so the env var is set only for that window and never leaks into :terminal/:!.
local rgrc = vim.fn.expand('~/.vim_runtime3/ripgreprc')
local function hidden(fn)
  return function(...)
    local prev = vim.env.RIPGREP_CONFIG_PATH
    vim.env.RIPGREP_CONFIG_PATH = rgrc
    local ok, err = pcall(fn, ...)
    vim.env.RIPGREP_CONFIG_PATH = prev
    if not ok then error(err, 0) end
  end
end

-- buffers, excluding :terminal buffers
local function buffers()
  local items = {}
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[b].buflisted and vim.bo[b].buftype ~= 'terminal' then
      local name = vim.api.nvim_buf_get_name(b)
      table.insert(items, {
        bufnr = b,
        text = name ~= '' and vim.fn.fnamemodify(name, ':~:.') or ('[No Name ' .. b .. ']'),
      })
    end
  end
  MiniPick.start({ source = { name = 'Buffers', items = items } })
end

local function map(mode, lhs, fn) vim.keymap.set(mode, lhs, fn, { silent = true }) end
map('n', '<leader>j', hidden(function() P.files(nil, { source = { cwd = root() } }) end))
map('n', '<c-b>', buffers)
map('n', '<leader>o', buffers)
-- <leader>f in normal mode only: visual <leader>f is a local find (basic.vim)
map('n', '<leader>f', function() X.oldfiles() end)
map('n', '<c-f>', hidden(function() P.grep_live(nil, { source = { cwd = root() } }) end))
map('n', '<leader>m', P.resume)
-- visual gv: grep the project for the selected text (literal)
map('x', 'gv', function()
  local text = vim.fn.getregion(vim.fn.getpos('v'), vim.fn.getpos('.'), { type = vim.fn.mode() })[1]
  vim.api.nvim_feedkeys(vim.keycode('<Esc>'), 'nx', false)
  hidden(P.grep)({ pattern = text, method = 'plain' }, { source = { cwd = root() } })
end)
EOF

""""""""""""""""""""""""""""""
" => Vim grep
""""""""""""""""""""""""""""""
set grepprg=/bin/grep\ -nH

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Nerd Tree
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
let g:NERDTreeWinPos = "right"
let NERDTreeShowHidden=0
let NERDTreeIgnore = ['\.pyc$', '__pycache__']
let g:NERDTreeWinSize=35
map <leader>nn :NERDTreeTabsToggle<cr>
map <leader>nf :NERDTreeTabsFind<cr>

" equivalent to <ALT-SHIFT-L> in macs
nmap Ò :NERDTreeFind<CR>
nmap <A-L> :NERDTreeFind<CR>

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => vim-airline config (force color)
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" Enable the list of buffers
" let g:airline#extensions#tabline#enabled = 1
" let g:airline_powerline_fonts=1

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => render-markdown.nvim (in-buffer markdown rendering)
" https://github.com/MeanderingProgrammer/render-markdown.nvim
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
lua <<EOF
  require('render-markdown').setup({
    -- no external latex converter, no extra parsers needed
    html = { enabled = false },
    latex = { enabled = false },
    yaml = { enabled = false },
    file_types = { 'markdown' },
  })
EOF
nnoremap <silent> <leader>mr :RenderMarkdown toggle<cr>
