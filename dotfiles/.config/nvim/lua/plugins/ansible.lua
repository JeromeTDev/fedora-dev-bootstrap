return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ansiblels = {
          settings = {
            ansible = {
              -- Fedora 44 ships Python 3.15, which ansible-core does not support yet.
              -- Use a dedicated Python 3.14 venv that contains ansible-lint/ansible-core.
              python = {
                interpreterPath = vim.fn.expand("~/.local/share/ansible-lint-venv/bin/python"),
              },
              validation = {
                lint = {
                  enabled = true,
                  path = vim.fn.expand("~/.local/share/ansible-lint-venv/bin/ansible-lint"),
                },
              },
            },
          },
        },
      },
    },
  },
}
