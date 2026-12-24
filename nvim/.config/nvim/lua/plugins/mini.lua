return {
  { "nvim-mini/mini.ai", version = false, opts = {} },
  { "nvim-mini/mini.move", version = false, opts = {} },
  { "nvim-mini/mini.indentscope", version = false, opts = {} },
  {
    "nvim-mini/mini.statusline",
    version = false,
    config = function()
      local statusline = require("mini.statusline")

      -- Match diagnostic text colors to the statusline background (and update on theme reloads)
      local function set_diag_hl()
        local dev_hl = vim.api.nvim_get_hl(0, { name = "MiniStatuslineDevinfo", link = false })
        local severities = {
          Error = "DiagnosticError",
          Warn = "DiagnosticWarn",
          Info = "DiagnosticInfo",
          Hint = "DiagnosticHint",
        }
        for key, group in pairs(severities) do
          local diag_hl = vim.api.nvim_get_hl(0, { name = group, link = false })
          vim.api.nvim_set_hl(0, "MiniStatuslineDiag" .. key, {
            fg = diag_hl.fg,
            bg = dev_hl.bg,
            bold = true,
          })
        end
      end

      set_diag_hl()
      vim.api.nvim_create_autocmd("ColorScheme", { callback = set_diag_hl })

      local function section_workspace_diagnostics()
        local counts = { 0, 0, 0, 0 }
        for _, d in ipairs(vim.diagnostic.get()) do
          counts[d.severity] = (counts[d.severity] or 0) + 1
        end

        local items = {
          { count = counts[1], icon = " ", hl = "MiniStatuslineDiagError" },
          { count = counts[2], icon = " ", hl = "MiniStatuslineDiagWarn" },
          { count = counts[3], icon = " ", hl = "MiniStatuslineDiagInfo" },
          { count = counts[4], icon = "   ", hl = "MiniStatuslineDiagHint" },
        }

        local parts = {}
        for _, item in ipairs(items) do
          if item.count > 0 then
            table.insert(parts, string.format("%%#%s#%s%d%%#MiniStatuslineDevinfo#", item.hl, item.icon, item.count))
          end
        end

        return table.concat(parts, " ")
      end

      statusline.setup({
        content = {
          active = function()
            local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
            local git = statusline.section_git({ trunc_width = 40 })
            local diff = statusline.section_diff({ trunc_width = 75 })
            local diag = section_workspace_diagnostics()
            local filename = statusline.section_filename({ trunc_width = 140 })
            local fileinfo = statusline.section_fileinfo({ trunc_width = 120 })
            local search = statusline.section_searchcount({ trunc_width = 75 })

            -- Cleaner LSP indicator showing attached client names or count
            local clients = vim.lsp.get_clients({ bufnr = 0 })
            local lsp = #clients > 0 and (" " .. clients[1].name) or ""

            -- Compact search and cursor position
            local search_str = search ~= "" and (" " .. search) or ""
            local location = string.format(" %%l:%%v │ %%L lines")

            return statusline.combine_groups({
              { hl = mode_hl, strings = { "  " .. mode } },
              { hl = "MiniStatuslineDevinfo", strings = { git, diff, diag, lsp } },
              "%<",
              { hl = "MiniStatuslineFilename", strings = { filename } },
              "%=",
              { hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
              { hl = mode_hl, strings = { search_str, location .. " " } },
            })
          end,
        },
      })
    end,
  },
  { "nvim-mini/mini.starter", version = false, opts = {} },
  {
    "nvim-mini/mini.clue",
    version = false,
    config = function()
      local miniclue = require("mini.clue")

      miniclue.setup({
        triggers = {
          -- Leader key
          { mode = { "n", "x" }, keys = "<Leader>" },

          -- Bracket navigation
          { mode = "n", keys = "[" },
          { mode = "n", keys = "]" },

          -- Built-in Vim mappings
          { mode = { "n", "x" }, keys = "g" },
          { mode = { "n", "x" }, keys = '"' },
          { mode = "n", keys = "f" },
        },

        clues = {
          -- Built-in Vim clues
          miniclue.gen_clues.square_brackets(),
          miniclue.gen_clues.g(),
          miniclue.gen_clues.registers(),

          -- Leader key groups
          { mode = "n", keys = "<Leader>b", desc = "+Buffer" },
          { mode = "n", keys = "<Leader>f", desc = "+Find" },
          { mode = "n", keys = "<Leader>t", desc = "+Toggle" },
        },

        window = {
          delay = 300,
          config = {
            width = "auto",
            border = "rounded",
          },
        },
      })
    end,
  },
  {
    "nvim-mini/mini.tabline",
    version = false,
    opts = {},
  },
}
