local config = require("notre.config")
local date_utils = require("notre.utils.date")

local M = {}

---@param time? integer
---@return table<string, string>
function M.get_components(time)
  local formats = config.options.formats
  return {
    year = date_utils.format(formats.year, time),
    quarter = date_utils.format(formats.quarter, time),
    month = date_utils.format(formats.month, time),
    week = date_utils.format(formats.week, time),
    day = date_utils.format(formats.day, time),
  }
end

---@param time? integer
---@return string Path to the day note
function M.get_path(time)
  local components = M.get_components(time)
  local parts = { config.options.root }
  
  for _, level in ipairs(config.options.structure) do
    if level == "day" then
      table.insert(parts, components[level] .. ".md")
    else
      table.insert(parts, components[level])
    end
  end
  
  return table.concat(parts, "/")
end

---@param level string "year" | "quarter" | "month" | "week" | "day"
---@param time? integer
---@return string Path to the specific level (directory or file)
function M.get_path_for_level(level, time)
  local components = M.get_components(time)
  local parts = { config.options.root }
  
  for _, l in ipairs(config.options.structure) do
    if l == level then
      if l == "day" then
        table.insert(parts, components[l] .. ".md")
      else
        table.insert(parts, components[l])
      end
      break
    else
      table.insert(parts, components[l])
    end
  end
  
  return table.concat(parts, "/")
end

return M
