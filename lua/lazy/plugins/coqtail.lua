return {
  "whonore/Coqtail",
  ft = "coq",
  init = function()
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("CoqtailLocalSwitch", { clear = true }),
      pattern = "coq",
      callback = function(event)
        local switch = vim.fs.find("_opam", {
          path = vim.fs.dirname(vim.api.nvim_buf_get_name(event.buf)),
          upward = true,
          type = "directory",
        })[1]
        if not switch then
          return
        end

        local bin = switch .. "/bin"
        if vim.fn.executable(bin .. "/coqidetop") == 1 then
          vim.b[event.buf].coqtail_coq_path = bin
        end
      end,
    })
  end,
  config = function()
    local function set_highlights()
      vim.api.nvim_set_hl(0, "CoqtailChecked", { bg = "#272132" })
    end

    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("CoqtailHighlights", { clear = true }),
      callback = set_highlights,
    })
    set_highlights()
  end,
}
