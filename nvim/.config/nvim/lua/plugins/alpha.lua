local dashboard = require("alpha.themes.dashboard")
local art = require("ascii").art.text.neovim.sharp

dashboard.section.header.val = art

require("alpha").setup(dashboard.config)

