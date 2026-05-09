return {
  'MeanderingProgrammer/render-markdown.nvim',
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim'},
  cmd =  { 'RenderMarkdown'},
  config = function ()
    require("render-markdown").setup({
        file_types = { 'markdown'},
      })
  end
}
