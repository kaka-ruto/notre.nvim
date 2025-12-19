local config = require("notre.config")
local path_utils = require("notre.utils.path")
local template_utils = require("notre.template")

local M = {}

---@param time integer
---@param level string
---@param force? boolean
function M.ensure_note(time, level, force)
  local path = path_utils.get_path_for_level(level, time)
  local auto_create = config.options.auto_create[level]
  
  if not force and auto_create == "disabled" then
    return
  end
  
  if not force and auto_create == "manual" then
    -- Don't create automatically
    return
  end

  if vim.fn.filereadable(path) == 1 then
    return
  end

  -- Ensure directory exists
  local dir = level == "day" and vim.fn.fnamemodify(path, ":h") or path
  if level ~= "day" then
      -- For non-day levels, the path is a directory. 
      -- But wait, if it's a directory, we don't "create" it as a file.
      -- However, the requirement says "Year/Quarter/Month/Week/Day.md"
      -- "Everything else are folders".
      -- So if I check "year", it's a folder.
  end

  vim.fn.mkdir(vim.fn.fnamemodify(path, ":p:h"), "p")

  if level == "day" or (level ~= "day" and config.options.templates[level]) then
      -- If it's a day, we definitely create the file.
      -- If it's a folder-level, do we create an index file? 
      -- The requirements say "Days are files, everything else are folders". 
      -- But templates are per level. This implies maybe an index file exists?
      -- "Index/Overview Generation: generate/update index file at each level"
      -- Let's assume for now only day is a file unless index is generated.
      if level == "day" then
          local content = template_utils.render(level, time)
          local f = io.open(path, "w")
          if f then
            f:write(content)
            f:close()
          end
      end
  end
end

--- Create all hierarchy levels if "auto"
function M.auto_create()
  local now = os.time()
  for _, level in ipairs(config.options.structure) do
      M.ensure_note(now, level)
  end
end

return M
