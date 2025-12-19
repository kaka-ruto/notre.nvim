local config = require("notre.config")
local notre = require("notre")

describe("statusline integration", function()
  before_each(function()
    config.setup({
      formats = {
        year = "%Y",
        quarter = "Q%q",
        month = "%B",
        week = "W%V",
      },
      structure = { "year", "quarter", "month", "week", "day" },
    })
  end)

  it("returns status string in reverse hierarchical order", function()
    -- Mocking os.time is hard in Lua without a library, but our date util uses time or defaults to now.
    -- We can just check if it returns a string with separators.
    local status = notre.status()
    assert.truthy(status:find(" | "))
    
    -- Check components if we can verify them specifically
    local parts = vim.split(status, " | ")
    assert.are.equal(4, #parts) -- Week, Month, Quarter, Year
    
    -- Verify first part looks like a week (starts with W)
    assert.truthy(parts[1]:find("^W%d+"))
    -- Verify last part looks like a year (4 digits)
    assert.truthy(parts[4]:find("^%d%d%d%d"))
  end)
end)
