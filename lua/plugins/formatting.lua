vim.g.lazyvim_prettier_needs_config = true

return {
  {
    "stevearc/conform.nvim",
    opts = {
      default_format_opts = {
        stop_after_first = true,
      },
      formatters = {
        oxfmt = {
          cwd = require("conform.util").root_file({
            ".oxfmtrc.json",
            ".oxfmtrc.jsonc",
            "oxfmt.config.ts",
          }),
          require_cwd = true,
        },
      },
      formatters_by_ft = {
        css = { "oxfmt", "prettier" },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      for _, formatters in pairs(opts.formatters_by_ft or {}) do
        if type(formatters) == "table" then
          for i, name in ipairs(formatters) do
            if name == "oxfmt" and i > 1 then
              table.remove(formatters, i)
              table.insert(formatters, 1, "oxfmt")
              break
            end
          end
        end
      end
    end,
  },
}
