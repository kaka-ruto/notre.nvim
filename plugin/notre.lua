if vim.g.loaded_notre == 1 then
  return
end
vim.g.loaded_notre = 1

-- Minimal setup if user hasn't called it yet
-- Usually users call require('notre').setup() in their init.lua
