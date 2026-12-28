-- Return cursor to last position in buffer
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      vim.cmd('normal! g`"zz')
    end
  end,
})

-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight yanked text",
  callback = function()
    vim.hl.hl_op({
      higroup = "IncSearch",
      timeout = 40,
    })
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
  callback = function(ev)
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buf = ev.buf, silent = true, desc = "Goto definition" })
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { buf = ev.buf, silent = true, desc = "Goto declaration" })
  end,
})

vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
  callback = function()
    if vim.wo.wrap then
      return
    end

    local view = vim.fn.winsaveview()
    if view.leftcol > 0 then
      local win_width = vim.api.nvim_win_get_width(0)
      local text_width = win_width - (vim.fn.getwininfo(vim.api.nvim_get_current_win())[1].textoff or 0)
      local line_len = vim.fn.virtcol("$") - 1

      if line_len < text_width then
        view.leftcol = 0
        vim.fn.winrestview(view)
      end
    end
  end,
})
