local config = require("notre.config")

local M = {}

local function run_git(args, silent)
  local obj = vim.system({ "git", unpack(args) }, { cwd = config.options.root }):wait()
  if obj.code ~= 0 and not silent then
    vim.notify("notre.nvim: git command failed: " .. table.concat(args, " ") .. "\n" .. obj.stderr, vim.log.levels.ERROR)
  end
  return obj
end

function M.has_changes()
  if not M.is_repo() then return false end
  local obj = run_git({ "status", "--porcelain" }, true)
  return obj.stdout ~= nil and obj.stdout ~= ""
end

function M.is_repo()
  if vim.fn.isdirectory(config.options.root) == 0 then
    return false
  end
  local obj = vim.system({ "git", "rev-parse", "--is-inside-work-tree" }, { cwd = config.options.root }):wait()
  return obj.code == 0
end

function M.init()
  if not config.options.git.enabled then return end
  
  if not M.is_repo() then
    if config.options.git.auto_init then
      vim.fn.mkdir(config.options.root, "p")
      run_git({ "init" })
      vim.notify("notre.nvim: Initialized git repository in " .. config.options.root)
    else
      return
    end
  end
  
  M.setup_autocommands()
end

function M.commit(msg)
  if not config.options.git.enabled then return end
  msg = msg or config.options.git.commit_msg:gsub("{{%s*date%s*}}", os.date("%Y-%m-%d"))
  
  run_git({ "add", "." })
  run_git({ "commit", "-m", msg })
  
  if config.options.git.auto_push then
    M.push()
  end
end

function M.push()
  vim.system({ "git", "push" }, { cwd = config.options.root }, function(obj)
    if obj.code ~= 0 then
      vim.schedule(function()
        vim.notify("notre.nvim: Git push failed", vim.log.levels.WARN)
      end)
    end
  end)
end

function M.setup_autocommands()
  local group = vim.api.nvim_create_augroup("NotreGit", { clear = true })
  
  if config.options.git.auto_commit == "on_save" then
    vim.api.nvim_create_autocmd("BufWritePost", {
      group = group,
      pattern = config.options.root .. "/**/*.md",
      callback = function()
        M.commit()
      end,
    })
  elseif config.options.git.auto_commit == "on_exit" then
    vim.api.nvim_create_autocmd("VimLeave", {
      group = group,
      callback = function()
        if M.has_changes() then
          M.commit("Final daily sync: " .. os.date("%Y-%m-%d"))
        end
      end,
    })
  elseif config.options.git.auto_commit == "interval" then
    local interval_ms = config.options.git.commit_interval * 60 * 1000
    local timer = vim.loop.new_timer()
    timer:start(interval_ms, interval_ms, vim.schedule_wrap(function()
      M.commit("Interval sync: " .. os.date("%Y-%m-%d %H:%M"))
    end))
  end
end

return M
