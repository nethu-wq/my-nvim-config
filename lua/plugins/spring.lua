-- Spring Boot keymaps (<leader>j). The logic is in lua/config/spring.lua; the language server
-- (application.yml completion, beans, endpoints) is set up in java.lua.

local function spring(fn)
  return function()
    require("config.spring")[fn]()
  end
end

return {
  {
    -- hung on toggleterm, which runs the app
    "akinsho/toggleterm.nvim",
    lazy = false, -- keys would otherwise make it lazy and delay <C-\>
    keys = {
      { "<leader>j", "", desc = "+spring" },
      { "<leader>jn", spring("new_project"), desc = "New Project (Initializr)" },
      { "<leader>jr", spring("run"), desc = "Run App" },
      { "<leader>jp", spring("run_with_profile"), desc = "Run App with Profile" },
      { "<leader>jR", spring("run_debug_port"), desc = "Run App with Debug Port 5005" },
      { "<leader>jd", spring("debug"), desc = "Debug App" },
      { "<leader>ja", spring("attach"), desc = "Attach Debugger :5005" },
      { "<leader>js", spring("stop"), desc = "Stop App" },
      { "<leader>jo", spring("toggle_output"), desc = "Toggle App Output" },
      { "<leader>je", spring("endpoints"), desc = "Endpoints" },
      { "<leader>jb", spring("beans"), desc = "Beans" },
      { "<leader>jS", spring("annotations"), desc = "All Spring Symbols" },
      { "<leader>jA", spring("add_starters"), desc = "Add Starters" },
      { "<leader>jD", spring("dependency_tree"), desc = "Dependency Tree" },
      { "<leader>jh", spring("http_requests"), desc = "HTTP Requests File" },
    },
  },
}
