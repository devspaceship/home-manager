if vim.env.DEVSPACE == "work" then
  return {
    "trunk-io/neovim-trunk",
    lazy = false,
    -- neovim-trunk treats any git repo as a Trunk workspace and starts
    -- `trunk lsp-proxy`, which crashes without a trunk.yaml. It resolves the
    -- workspace from the cwd, so only load it when started inside a Trunk repo.
    cond = function()
      return vim.fs.find(".trunk/trunk.yaml", { path = vim.uv.cwd(), upward = true })[1] ~= nil
    end,
    config = {
      formatOnSave = false,
    },
    main = "trunk",
    dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
  }
else
  return {}
end
