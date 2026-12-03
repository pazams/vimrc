tnoremap <Esc> <C-\><C-n>

tnoremap <C-h> <C-\><C-n><C-w>h
tnoremap <C-j> <C-\><C-n><C-w>j
tnoremap <C-k> <C-\><C-n><C-w>k
tnoremap <C-l> <C-\><C-n><C-w>l
if has('nvim')
     nmap <BS> <C-W>h
 endif
map <leader>tt :terminal<cr>

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
" => Native LSP / completion / snippets (nvim 0.11+)
"    replaces nvim-lspconfig, nvim-cmp, cmp-nvim-lsp, vim-vsnip, supertab
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set completeopt=menu,menuone,noselect,popup
lua <<EOF
vim.lsp.config('gopls', {
  cmd = { 'gopls' },
  filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
  root_markers = { 'go.work', 'go.mod', '.git' },
})
-- for ts_ls: npm install -g typescript typescript-language-server
vim.lsp.config('ts_ls', {
  cmd = { 'typescript-language-server', '--stdio' },
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
  root_markers = { 'tsconfig.json', 'jsconfig.json', 'package.json', '.git' },
  init_options = { hostInfo = 'neovim' },
})
vim.lsp.enable('gopls')
if vim.fn.executable('typescript-language-server') == 1 then vim.lsp.enable('ts_ls') end

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('my_lsp_attach', { clear = true }),
  callback = function(args)
    local client, buf = vim.lsp.get_client_by_id(args.data.client_id), args.buf
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, buf, { autotrigger = true })
    end
    local function map(lhs, rhs) vim.keymap.set('n', lhs, rhs, { buffer = buf, silent = true }) end
    map('gD', vim.lsp.buf.declaration)
    map('gd', vim.lsp.buf.definition)
    map('K', vim.lsp.buf.hover)
    map('gi', vim.lsp.buf.implementation)
    map('<C-k>', vim.lsp.buf.signature_help)
    map('<space>wa', vim.lsp.buf.add_workspace_folder)
    map('<space>wr', vim.lsp.buf.remove_workspace_folder)
    map('<space>wl', function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end)
    map('<space>D', vim.lsp.buf.type_definition)
    map('<space>rn', vim.lsp.buf.rename)
    map('<space>ca', vim.lsp.buf.code_action)
    map('gr', vim.lsp.buf.references)
    map('<space>e', vim.diagnostic.open_float)
    map('[d', function() vim.diagnostic.jump({ count = -1, float = true }) end)
    map(']d', function() vim.diagnostic.jump({ count = 1, float = true }) end)
    map('<space>q', vim.diagnostic.setloclist)
    map('<space>f', function() vim.lsp.buf.format({ async = true }) end)
  end,
})

-- Completion menu / snippet keys
local function pum() return vim.fn.pumvisible() == 1 end
vim.keymap.set({ 'i', 's' }, '<Tab>', function()
  if pum() then return '<C-n>' end
  if vim.snippet.active({ direction = 1 }) then return '<cmd>lua vim.snippet.jump(1)<cr>' end
  return '<Tab>'
end, { expr = true })
vim.keymap.set({ 'i', 's' }, '<S-Tab>', function()
  if pum() then return '<C-p>' end
  if vim.snippet.active({ direction = -1 }) then return '<cmd>lua vim.snippet.jump(-1)<cr>' end
  return '<S-Tab>'
end, { expr = true })
-- <CR> accepts (first item if none selected). <C-y> is what makes LSP
-- snippet expansion / additionalTextEdits apply.
vim.keymap.set('i', '<CR>', function()
  if pum() then
    return vim.fn.complete_info({ 'selected' }).selected == -1 and '<C-n><C-y>' or '<C-y>'
  end
  return '<CR>'
end, { expr = true })
vim.keymap.set('i', '<C-Space>', vim.lsp.completion.get)
EOF
