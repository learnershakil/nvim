return {
  {
    "AstroNvim/astrocore",
    opts = function(_, opts)
      if not opts.mappings then opts.mappings = {} end
      if not opts.mappings.n then opts.mappings.n = {} end
      opts.mappings.n["<C-a>"] = { "ggVG", desc = "Select entire file" }
      opts.mappings.n["<leader>h"] = false

      -- Fix Neovim 0.13 compatibility: AstroNvim's default _astrocore_options.lua
      -- uses vim.list_extend(vim.opt.diffopt:get(), ...), which produces a mixed
      -- list+map table in Neovim 0.13 and fails vim.opt.diffopt assignment.
      if opts.options and opts.options.opt then
        opts.options.opt.diffopt = vim.tbl_extend("force", vim.opt.diffopt:get(), {
          algorithm = "histogram",
          linematch = "60",
        })
      end
    end,
  },
}
