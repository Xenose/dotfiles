
return {
  cmd = { "ruff", "server" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
  init_options = {
    settings = {
      -- Ruff language server specific settings can go here, e.g.:
      -- lineLength = 88,
    },
  },
}
