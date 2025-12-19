local config = require("notre.config")
local capture = require("notre.capture")
local path_utils = require("notre.utils.path")

describe("capture module", function()
  local test_root = "/tmp/notre_test_capture"
  
  before_each(function()
    vim.fn.mkdir(test_root, "p")
    config.setup({
      root = test_root,
      auto_create = { day = "auto" },
    })
  end)

  after_each(function()
    vim.fn.delete(test_root, "rf")
  end)

  it("captures text to today's note", function()
    local path = path_utils.get_path()
    capture.capture("Hello test", "day")
    
    local f = io.open(path, "r")
    assert.is_not_nil(f, "File should exist")
    local content = f:read("*a")
    f:close()
    
    assert.truthy(content:find("Hello test"))
    assert.truthy(content:find("%d%d:%d%d")) -- timestamp
  end)
end)
