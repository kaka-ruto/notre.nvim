local config = require("notre.config")
local template = require("notre.template")

describe("template engine", function()
  before_each(function()
    config.setup({
      formats = {
        year = "%Y",
        quarter = "Q%q",
        month = "%B",
        week = "W%V",
        day = "%d-%A",
      },
    })
  end)

  it("replaces variables correctly", function()
    local time = os.time({ year = 2024, month = 12, day = 18 })
    config.options.templates.day = "# {{ title }}\nDate: {{ date }}\nDay: {{ day }}\nWeek: {{ week }}"
    
    local rendered = template.render("day", time)
    assert.are.equal("# 2024-12-18\nDate: 2024-12-18\nDay: Wednesday\nWeek: W51", rendered)
  end)
end)
