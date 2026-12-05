return {
  "whonore/Coqtail",
  ft = "coq",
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
