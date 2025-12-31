-- define common attach
local function on_attach(client, bufnr)
  local opts = { buffer = bufnr, remap = false }
  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
end

-- enable virtual text and signs
vim.diagnostic.config({
    virtual_text = true, -- inline errors/warnings
    signs = true,        -- gutter signs
    underline = true,    -- underline errors
    update_in_insert = false, -- optional, don't annoy while typing
})

-- optionally fancy floating window on hover
vim.o.updatetime = 250
vim.cmd [[autocmd CursorHold,CursorHoldI * lua vim.diagnostic.open_float(nil, { focusable = false })]]

-- PYTHON
vim.lsp.config("pyright", {
  on_attach = on_attach,
})
vim.lsp.enable("pyright")

-- LUA
vim.lsp.config("lua_ls", {
  on_attach = on_attach,
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
    },
  },
})
vim.lsp.enable("lua_ls")

-- C/C++
vim.lsp.config("clangd", {
  on_attach = on_attach,
})
vim.lsp.enable("clangd")

-- GO
vim.lsp.config("gopls", {
  on_attach = function(client, bufnr)
    -- call your existing attach
    on_attach(client, bufnr)

    -- FORCE semantic tokens (neovim sometimes just shrugs otherwise)
    if client.server_capabilities.semanticTokensProvider then
      vim.lsp.semantic_tokens.start(bufnr, client.id)
    end
  end,
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
        nilness = true,
      },
      staticcheck = true,
    },
  },
})
vim.lsp.enable("gopls")
