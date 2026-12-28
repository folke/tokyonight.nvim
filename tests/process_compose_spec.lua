local ProcessCompose = require("tokyonight.extra.process_compose")
local Theme = require("tokyonight.theme")

describe("process-compose themes", function()
  for _, style in ipairs({ "day", "moon", "night", "storm" }) do
    it("renders a valid tertiary text color for " .. style, function()
      local colors = Theme.setup({ style = style })
      colors._name = "tokyonight_" .. style

      local theme = ProcessCompose.generate(colors)
      local tertiary = theme:match("tertiaryTextColor: '([^']+)'")
      assert.same(colors.green, tertiary)
      assert.same(nil, theme:find("${", 1, true))
    end)
  end
end)
