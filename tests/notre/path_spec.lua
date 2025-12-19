local config = require("notre.config")
local path_utils = require("notre.utils.path")

describe("path utility", function()
  before_each(function()
    config.setup({
      root = "/tmp/notes",
      structure = { "year", "quarter", "month", "week", "day" },
      formats = {
        year = "%Y",
        quarter = "Q%q",
        month = "%B",
        week = "W%V",
        day = "%d-%m-%Y",
      },
    })
  end)

  it("generates full path for a date", function()
    -- 2024-12-18 is Wednesday, W51
    local time = os.time({ year = 2024, month = 12, day = 18 })
    local expected = "/tmp/notes/2024/Q4/December/W51/18-12-2024.md"
    assert.are.equal(expected, path_utils.get_path(time))
  end)

  it("generates path for specific levels", function()
    local time = os.time({ year = 2024, month = 12, day = 18 })
    
    assert.are.equal("/tmp/notes/2024", path_utils.get_path_for_level("year", time))
    assert.are.equal("/tmp/notes/2024/Q4", path_utils.get_path_for_level("quarter", time))
    assert.are.equal("/tmp/notes/2024/Q4/December", path_utils.get_path_for_level("month", time))
  end)
end)
