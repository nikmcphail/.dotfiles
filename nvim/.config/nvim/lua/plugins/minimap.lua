return {
  "Isrothy/neominimap.nvim",
  version = "v3.x.x",
  lazy = false,
  init = function()
    local min_cols = 76

    vim.opt.wrap = false
    vim.g.neominimap = {
      auto_enable = vim.o.columns >= min_cols,
      exclude_filetypes = {
        "help",
        "bigfile",
        "oil",
        "oil_preview",
      },
      buf_filter = function(bufnr)
        local name = vim.api.nvim_buf_get_name(bufnr)
        if vim.startswith(name, "oil://") then
          return false
        end
        return true
      end,
      win_filter = function(winid)
        if vim.o.columns < min_cols then
          return false
        end
        local cfg = vim.api.nvim_win_get_config(winid)
        if cfg.relative ~= "" then
          return false
        end
        return true
      end,
      layout = "float",
      float = {
        window_border = "none",
      },
    }

    vim.api.nvim_create_autocmd("VimResized", {
      group = vim.api.nvim_create_augroup("NeominimapResponsive", { clear = true }),
      callback = function()
        if vim.o.columns < min_cols then
          vim.cmd("silent! Neominimap Disable")
        else
          vim.cmd("silent! Neominimap Enable")
        end
      end,
    })
  end,
}
