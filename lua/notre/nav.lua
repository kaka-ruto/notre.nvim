local path_utils = require("notre.utils.path")
local date_utils = require("notre.utils.date")
local config = require("notre.config")

local M = {}

---@param level string
---@param direction 1 | -1
function M.jump(level, direction)
  local current_time = os.time()
  local offset = 0
  local max_iterations = 365 -- Safety limit

  -- This is a naive implementation that checks sequentially.
  -- For day level, it works well. For week/month it might need more logic.
  for i = 1, max_iterations do
    offset = offset + direction
    local target_time = date_utils.relative_time(offset, current_time)
    local target_path = path_utils.get_path_for_level(level, target_time)
    
    if vim.fn.filereadable(target_path) == 1 then
      vim.cmd("edit " .. target_path)
      return
    end
  end
  
  vim.notify("notre.nvim: No " .. level .. " note found in next/prev " .. max_iterations .. " units", vim.log.levels.WARN)
end

function M.next(level) M.jump(level, 1) end
function M.prev(level) M.jump(level, -1) end

return M
