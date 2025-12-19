local core = require("notre.core")
local date_utils = require("notre.utils.date")
local path_utils = require("notre.utils.path")
local config = require("notre.config")

local M = {}

function M.setup()
  vim.api.nvim_create_user_command("Notre", function(opts)
    local arg = opts.args
    local time = date_utils.parse(arg)
    
    if not time then
      -- Check if it's a period like "week", "month"
      if arg == "week" or arg == "month" or arg == "quarter" or arg == "year" then
        local path = path_utils.get_path_for_level(arg, os.time())
        if vim.fn.filereadable(path) == 1 or vim.fn.isdirectory(path) == 1 then
          vim.cmd("edit " .. path)
        else
          vim.notify("notre.nvim: " .. arg .. " note not found. Use :NotreCreate " .. arg, vim.log.levels.WARN)
        end
        return
      end
      
      -- Default to today if empty or invalid
      time = os.time()
    end
    
    local path = path_utils.get_path(time)
    core.ensure_note(time, "day")
    vim.cmd("edit " .. path)
  end, {
    nargs = "?",
    complete = function()
      return { "today", "yesterday", "tomorrow", "week", "month", "quarter", "year" }
    end,
  })

  vim.api.nvim_create_user_command("NotreCreate", function(opts)
    local level = opts.args ~= "" and opts.args or "day"
    core.ensure_note(os.time(), level, true)
    local path = path_utils.get_path_for_level(level, os.time())
    vim.cmd("edit " .. path)
  end, {
    nargs = "?",
    complete = function()
      return { "day", "week", "month", "quarter", "year" }
    end,
  })

  vim.api.nvim_create_user_command("NotreGitInit", function()
    require("notre.git").init()
  end, {})

  vim.api.nvim_create_user_command("NotreCapture", function(opts)
    local args = vim.split(opts.args, " ")
    local level = "day"
    local text = opts.args
    
    if args[1] == "week" or args[1] == "month" or args[1] == "quarter" or args[1] == "year" then
      level = args[1]
      text = table.concat(args, " ", 2)
    end
    
    if text == "" then
      vim.ui.input({ prompt = "Capture: " }, function(input)
        if input then
          require("notre.capture").capture(input, level)
        end
      end)
    else
      require("notre.capture").capture(text, level)
    end
  end, {
    nargs = "*",
    complete = function()
      return { "week", "month", "quarter", "year" }
    end,
  })

  vim.api.nvim_create_user_command("NotrePick", function()
    require("notre.telescope").notes()
  end, {})

  vim.api.nvim_create_user_command("NotreIndex", function(opts)
    if opts.args == "" then
      require("notre.index").generate_all()
    else
      require("notre.index").generate(opts.args, os.time())
    end
  end, {
    nargs = "?",
    complete = function()
      local levels = {}
      for _, l in ipairs(config.options.structure) do
        if l ~= "day" then table.insert(levels, l) end
      end
      return levels
    end,
  })
  
  -- Navigation keymaps
  local maps = config.options.keymaps
  if maps.next_day then
    vim.keymap.set("n", maps.next_day, function() require("notre.nav").next("day") end, { desc = "Next day note" })
  end
  if maps.prev_day then
    vim.keymap.set("n", maps.prev_day, function() require("notre.nav").prev("day") end, { desc = "Previous day note" })
  end
  if maps.next_week then
    vim.keymap.set("n", maps.next_week, function() require("notre.nav").next("week") end, { desc = "Next week note" })
  end
  if maps.prev_week then
    vim.keymap.set("n", maps.prev_week, function() require("notre.nav").prev("week") end, { desc = "Previous week note" })
  end
  if maps.next_month then
    vim.keymap.set("n", maps.next_month, function() require("notre.nav").next("month") end, { desc = "Next month note" })
  end
  if maps.prev_month then
    vim.keymap.set("n", maps.prev_month, function() require("notre.nav").prev("month") end, { desc = "Previous month note" })
  end
end

return M
