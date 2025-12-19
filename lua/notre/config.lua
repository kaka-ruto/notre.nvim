local M = {}

M.defaults = {
  root = vim.fn.expand("~/notes"),
  structure = { "year", "quarter", "month", "week", "day" },
  formats = {
    year = "%Y",
    quarter = "Q%q", -- Custom %q for quarter
    month = "%B",
    week = "W%V",
    day = "%d-%m-%Y",
  },
  auto_create = {
    year = "auto",
    quarter = "auto",
    month = "auto",
    week = "auto",
    day = "manual",
  },
  templates = {
    year = nil,
    quarter = nil,
    month = nil,
    week = nil,
    day = nil,
  },
  git = {
    enabled = true,
    auto_init = true,
    auto_commit = "on_save", -- on_save, on_exit, interval, manual
    auto_push = true,
    commit_interval = 30, -- minutes
    commit_msg = "notes: {{date}}",
  },
  keymaps = {
    next_day = "]d",
    prev_day = "[d",
    next_week = "]w",
    prev_week = "[w",
    next_month = "]m",
    prev_month = "[m",
  },
  telescope = {
    enabled = true,
  },
}

M.options = {}

function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", M.defaults, opts or {})
  M.options.root = vim.fn.expand(M.options.root)
end

return M
