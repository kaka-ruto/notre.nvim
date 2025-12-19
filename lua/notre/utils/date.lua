local M = {}

---@param format string
---@param time? integer
---@return string
function M.format(format, time)
  time = time or os.time()
  
  -- Logic for custom %q (Quarter) if present
  if format:find("%%q") then
    local month = tonumber(os.date("%m", time))
    local quarter = math.ceil(month / 3)
    format = format:gsub("%%q", tostring(quarter))
  end
  
  return os.date(format, time)
end

--- Get days relative to a time
---@param days integer
---@param time? integer
---@return integer
function M.relative_time(days, time)
  time = time or os.time()
  return time + (days * 24 * 60 * 60)
end

--- Parse natural language offsets or specific dates
---@param input string
---@return integer|nil
function M.parse(input)
  input = input:lower()
  if input == "today" or input == "" then
    return os.time()
  elseif input == "yesterday" then
    return M.relative_time(-1)
  elseif input == "tomorrow" then
    return M.relative_time(1)
  end

  -- Handle YYYY-MM-DD
  local y, m, d = input:match("^(%d%d%d%d)-(%d%d)-(%d%d)$")
  if y and m and d then
    return os.time({ year = tonumber(y), month = tonumber(m), day = tonumber(d) })
  end

  -- Handle "next/last week/month/year"
  -- This is a bit more complex, for now let's just handle simple offsets
  -- if we had a library like chronic it would be easier.
  -- For now, let's keep it simple.
  
  return nil
end

return M
