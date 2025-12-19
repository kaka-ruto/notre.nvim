local pickers = require("telescope.pickers")
local finders = require("telescope.finders")
local conf = require("telescope.config").values
local make_entry = require("telescope.make_entry")
local config = require("notre.config")

local M = {}

function M.notes(opts)
  opts = opts or {}
  local root = config.options.root
  
  pickers.new(opts, {
    prompt_title = "Notre Notes",
    finder = finders.new_oneshot_job({ "find", root, "-type", "f", "-name", "*.md" }, opts),
    previewer = conf.file_previewer(opts),
    sorter = conf.generic_sorter(opts),
  }):find()
end

return M
