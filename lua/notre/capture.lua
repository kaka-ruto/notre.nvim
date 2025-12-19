local config = require("notre.config")
local path_utils = require("notre.utils.path")
local core = require("notre.core")

local M = {}

--- Append text to a note without opening it
---@param text string
---@param level? string "day" | "week" | etc.
function M.capture(text, level)
  level = level or "day"
  local time = os.time()
  local path = path_utils.get_path_for_level(level, time)
  
  -- Ensure note exists first
  core.ensure_note(time, level)
  
  local timestamp = os.date("%H:%M")
  local line = string.format("\n- [%s] %s\n", timestamp, text)
  
  local f = io.open(path, "a")
  if f then
    f:write(line)
    f:close()
    vim.notify("Captured to " .. level)
  else
    vim.notify("Failed to capture", vim.log.levels.ERROR)
  end
end

return M
