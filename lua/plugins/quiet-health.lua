-- Turn off optional integrations this config doesn't use, so `:checkhealth`
-- only reports things worth reading.

---@type LazySpec
return {
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      options = {
        g = {
          -- No plugin here needs these remote plugin hosts.
          loaded_node_provider = 0,
          loaded_perl_provider = 0,
          loaded_python3_provider = 0,
          loaded_ruby_provider = 0,
        },
      },
      -- Used by render-markdown for frontmatter.
      treesitter = { ensure_installed = { "yaml" } },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = { latex = { enabled = false } },
  },
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = { config = { marksman = { filetypes = { "markdown" } } } },
  },
}
