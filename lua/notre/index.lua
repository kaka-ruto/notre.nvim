local config = require("notre.config")
local path_utils = require("notre.utils.path")

local M = {}

--- Generate/Update index file for a specific level and time
---@param level string
---@param time integer
function M.generate(level, time)
  if level == "day" then return end -- No index for day level
  
  local dir_path = path_utils.get_path_for_level(level, time)
  local index_path = dir_path .. "/index.md"
  
  -- Find all .md files and subdirectories in this path
  -- This is a bit complex to do cross-platform without dependencies, 
  -- but we'll use vim.fn.globpath.
  
  local children = vim.fn.globpath(dir_path, "*", false, true)
  table.sort(children)
  
  local lines = { "# Index of " .. level .. " (" .. vim.fn.fnamemodify(dir_path, ":t") .. ")", "" }
  
  for _, child in ipairs(children) do
    local name = vim.fn.fnamemodify(child, ":t")
    if name ~= "index.md" then
      local link_name = name:gsub("%.md$", "")
      table.insert(lines, "- [" .. link_name .. "](" .. name .. ")")
    end
  end
  
  local content = table.concat(lines, "\n")
  local f = io.open(index_path, "w")
  if f then
    f:write(content)
    f:close()
    vim.notify("Index updated for " .. level)
  end
end

function M.generate_all()
  local now = os.time()
  for _, level in ipairs(config.options.structure) do
    if level ~= "day" then
      M.generate(level, now)
    end
  end
end

return M
