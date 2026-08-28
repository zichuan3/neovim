return {
  {
    "CRAG666/code_runner.nvim",
    cmd = { "RunCode", "RunFile", "RunProject", "RunClose" },
    keys = {
      { "<leader>rr", "<Cmd>RunCode<CR>", desc = "Run Code" },
      { "<leader>rp", "<Cmd>RunProject<CR>", desc = "Run Project" },
    },
    config = function()
      require("code_runner").setup({
        filetype = {
          python = "uv run $fileName",
          java = {
            "cd $dir &&",
            "javac $fileName &&",
            "java $fileNameWithoutExt",
          },
          cs = "dotnet run",
        },
      })
    end,
  },
}
