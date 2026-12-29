
return {
  cmd = { "python", "-m", "debugpy", "--listen", "127.0.0.1:5678" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", "Pipfile", ".git" },
  settings = {
    python = {
      path = "python",
    },
  },
}
