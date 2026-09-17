return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" },
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  opts = {
    preset = "obsidian",
    heading = {
      sign = false,
    },
    checkbox = {
      enabled = true,
    },
  },
  keys = {
    {
      "<leader>mr",
      "<cmd>RenderMarkdown toggle<cr>",
      desc = "Toggle Markdown rendering",
    },
  },
}
