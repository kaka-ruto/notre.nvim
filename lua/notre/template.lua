local config = require("notre.config")
local date_utils = require("notre.utils.date")

local M = {}

---@param level string
---@param time integer
---@return string
function M.render(level, time)
  local tpl = config.options.templates[level]
  if not tpl then
    return ""
  end

  -- If tpl looks like a path, try reading it
  if tpl:sub(1, 1) == "/" or tpl:match("^%.%/") or tpl:match("^~%/") then
      local path = vim.fn.expand(tpl)
      if vim.fn.filereadable(path) == 1 then
          local f = io.open(path, "r")
          if f then
              tpl = f:read("*a")
              f:close()
          end
      end
  end

  local components = require("notre.utils.path").get_components(time)
  
  local vars = {
    date = date_utils.format("%Y-%m-%d", time),
    day = date_utils.format("%A", time),
    week = components.week,
    month = components.month,
    quarter = components.quarter,
    year = components.year,
    title = date_utils.format("%Y-%m-%d", time), -- Simplified title for now
  }

  local result = tpl
  for k, v in pairs(vars) do
    result = result:gsub("{{%s*" .. k .. "%s*}}", v)
  end

  return result
end

return M
