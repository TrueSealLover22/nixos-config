return {
  -- Completion menu (blink.cmp is LazyVim's default)
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        menu = { border = "rounded" },
        documentation = { window = { border = "rounded" } },
      },
      signature = { window = { border = "rounded" } },
    },
  },

  -- which-key popup
  {
    "folke/which-key.nvim",
    opts = { win = { border = "rounded" } },
  },

  -- Mason window
  {
    "mason-org/mason.nvim",
    opts = { ui = { border = "rounded" } },
  },

  -- Snacks (notifications, floating windows, lazygit, etc.)
  {
    "folke/snacks.nvim",
    opts = {
      styles = {
        float = { border = "rounded" },
        notification = { border = "rounded" },
        notification_history = { border = "rounded" },
      },
    },
  },

  -- Noice (LSP docs and command line)
  {
    "folke/noice.nvim",
    opts = {
      presets = { lsp_doc_border = true },
    },
  },
}
