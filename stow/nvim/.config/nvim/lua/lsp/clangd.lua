
return {
  cmd = { "clangd" },
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto" },
  root_markers = { ".clang-format", ".clang-tidy", "compile_commands.json", "build", ".git" },
  settings = {
    clangd = {
      -- Standard settings for better performance and behavior
      fallbackFlags = { "-std=c23" },
      clangdFileStatus = true,
      completion = {
        allScopes = true,
        completionBudget = 5,
        detailedPreprocessorMacros = true,
      },
      -- headerInsertion = "iwyu", -- Include What You Use
    },
  },
}
