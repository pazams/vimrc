" Go: organize imports + format on save through gopls (replaces vim-go's goimports-on-save).
" Syntax highlighting comes from Neovim's built-in Go syntax.
if has('nvim')
lua <<EOF
vim.api.nvim_create_autocmd('BufWritePre', {
  group = vim.api.nvim_create_augroup('go_format_on_save', { clear = true }),
  pattern = '*.go',
  callback = function(args)
    local client = vim.lsp.get_clients({ bufnr = args.buf, name = 'gopls' })[1]
    if client then
      local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
      params.context = { only = { 'source.organizeImports' }, diagnostics = {} }
      local res = client:request_sync('textDocument/codeAction', params, 3000, args.buf)
      for _, action in ipairs(res and res.result or {}) do
        if action.edit then vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding) end
      end
    end
    vim.lsp.buf.format({ bufnr = args.buf, async = false, timeout_ms = 3000 })
  end,
})
EOF
endif
