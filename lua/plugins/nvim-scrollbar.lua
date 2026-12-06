return {
  "petertriho/nvim-scrollbar",
  event = "BufReadPost",
  opts = {
    exclude = {
      filetypes = {
        notify = true, -- Append to default excluded filetypes (prompt, TelescopePrompt, noice, etc. are built-in)
      },
    },
    providers = {
      gitsigns = true,
      search = { incsearch = true }, -- Show search matches on the scrollbar while typing / or ?
    },
    scrollbar = {
      preset = "intellij", -- 2-column layout: inner Git lane + outer track/thumb/marks column
      unit = "screenline", -- Account for closed folds and wrapped lines
      floats = true, -- Enable scrollbar in snacks.picker and Telescope floating windows
    },
    minimap = {
      enabled = false,
    },
  },
}
