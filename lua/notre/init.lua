local config = require("notre.config")

local M = {}

function M.setup(opts)
  config.setup(opts)
  
  require("notre.git").init()
  require("notre.commands").setup()
  
  if config.options.auto_create.day == "auto" then
    -- We use a timer or defer to avoid blocking startup
    vim.defer_fn(function()
      require("notre.core").auto_create()
    end, 100)
  end
end

function M.status()
  local components = require("notre.utils.path").get_components()
  local parts = {}
  for i = #config.options.structure, 1, -1 do
    local level = config.options.structure[i]
    if components[level] and level ~= "day" then
      table.insert(parts, components[level])
    end
  end
  return table.concat(parts, " | ")
end

return M
