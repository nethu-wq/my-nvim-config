-- Shared helpers for the build and Spring keymaps (plugins/maven.lua, plugins/spring.lua)
-- and the Spring Boot language server (plugins/java.lua).

local M = {}

-- Windows (cmd.exe, backslashes, mvnw.cmd) vs Linux/WSL/macOS (sh, slashes, ./mvnw)
M.is_win = vim.fn.has("win32") == 1
M.sep = M.is_win and "\\" or "/"

--- Join path parts with the OS separator (no doubled separator after a root like "/" or "C:\")
function M.join(...)
  local path = ""
  for i, part in ipairs({ ... }) do
    if i == 1 or path:sub(-1) == M.sep then
      path = path .. part
    else
      path = path .. M.sep .. part
    end
  end
  return path
end

--- Path with the OS separator
function M.native(path)
  return M.is_win and path:gsub("/", "\\") or path:gsub("\\", "/")
end

--- Quote a path for the shell run_in_term uses (cmd.exe on Windows, sh elsewhere)
function M.quote(path)
  if M.is_win then
    return '"' .. path .. '"'
  end
  return "'" .. path:gsub("'", [['\'']]) .. "'"
end

--- Shell command line that runs `cmd` inside `dir`
function M.cd_and(dir, cmd)
  return (M.is_win and "cd /d " or "cd ") .. M.quote(dir) .. " && " .. cmd
end

M.build_files = { "pom.xml", "build.gradle", "build.gradle.kts" }

-- Same markers jdtls uses to pick a workspace root, so other Java tools agree with it
M.root_markers = {
  { "mvnw", "gradlew", "settings.gradle", "settings.gradle.kts", ".git" },
  { "build.xml", "pom.xml", "build.gradle", "build.gradle.kts" },
}

-- Walk up from `path` to the drive root and return the first folder holding one of `names`,
-- plus the name that matched
local function search_up(path, names)
  path = M.native(path)
  while true do
    for _, name in ipairs(names) do
      if vim.fn.filereadable(M.join(path, name)) == 1 then
        return path, name
      end
    end
    local parent = vim.fn.fnamemodify(path, ":h")
    if parent == path then
      break
    end
    path = parent
  end
end

local function current_file()
  return vim.bo.buftype == "" and vim.api.nvim_buf_get_name(0) or ""
end

--- Nearest Maven/Gradle project, searching up from the current file's folder, then from the cwd.
---@return string? root, "maven"|"gradle"|nil tool
function M.find_root()
  local file = current_file()
  local root, name
  if file ~= "" then
    root, name = search_up(vim.fn.fnamemodify(file, ":p:h"), M.build_files)
  end
  if not root then
    root, name = search_up(vim.fn.getcwd(), M.build_files)
  end
  if not root then
    return nil
  end
  return root, name == "pom.xml" and "maven" or "gradle"
end

--- find_root, or an error notification when there is no project
function M.require_root()
  local root, tool = M.find_root()
  if not root then
    vim.notify("No pom.xml or build.gradle found.", vim.log.levels.ERROR)
    return nil
  end
  return root, tool
end

--- Build command for a project: the wrapper (mvnw.cmd / gradlew.bat on Windows, mvnw / gradlew
--- elsewhere) when the project or a parent (multi-module) has one, otherwise mvn / gradle from PATH
function M.build_cmd(root, tool)
  local wrapper
  if M.is_win then
    wrapper = tool == "maven" and "mvnw.cmd" or "gradlew.bat"
  else
    wrapper = tool == "maven" and "mvnw" or "gradlew"
  end
  local dir = search_up(root, { wrapper })
  if dir then
    -- through sh: a wrapper checked out on Windows or unzipped from Initializr may not be executable
    return (M.is_win and "" or "sh ") .. M.quote(M.join(dir, wrapper))
  end
  return tool == "maven" and "mvn" or "gradle"
end

local spring_cache = {}

--- True when the build file nearest to `dir`, or one of its parents (multi-module), uses Spring Boot
function M.is_spring(dir)
  if not dir or dir == "" then
    return false
  end
  dir = M.native(dir)
  if spring_cache[dir] ~= nil then
    return spring_cache[dir]
  end
  local result, path = false, dir
  while true do
    local root = search_up(path, M.build_files)
    if not root then
      break
    end
    for _, name in ipairs(M.build_files) do
      local ok, lines = pcall(vim.fn.readfile, M.join(root, name))
      if ok and table.concat(lines, "\n"):find("org%.springframework%.boot") then
        result = true
      end
    end
    local parent = vim.fn.fnamemodify(root, ":h")
    if result or parent == root then
      break
    end
    path = parent
  end
  spring_cache[dir] = result
  return result
end

--- Run a command in a floating terminal that stays open after it exits (q closes it).
--- Returns the toggleterm Terminal so callers can stop it later.
---@param cmd string cmd.exe command line on Windows, sh command line elsewhere
---@param opts? {env?: table<string, string>}
function M.run_in_term(cmd, opts)
  opts = opts or {}
  local Terminal = require("toggleterm.terminal").Terminal
  local t = Terminal:new({
    -- cmd /k keeps cmd.exe open after the command. Elsewhere the line runs in 'shell' and
    -- close_on_exit = false keeps its output on screen.
    cmd = M.is_win and string.format('cmd /k "%s"', cmd) or cmd,
    env = opts.env,
    direction = "float",
    float_opts = {
      border = "rounded",
      width = math.floor(vim.o.columns * 0.85),
      height = math.floor(vim.o.lines * 0.80),
    },
    close_on_exit = false,
    on_open = function(term)
      vim.cmd("startinsert!")
      -- normal mode only: a terminal-mode q would swallow q typed into the program
      local map_opts = { buffer = term.bufnr, silent = true }
      vim.keymap.set("n", "q", function()
        term:close()
      end, map_opts)
    end,
  })
  t:toggle()
  return t
end

return M
