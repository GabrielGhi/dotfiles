require('config.variables')
require('config.animations')
require('config.autostart')
require('config.binds')
require('config.colors')
require('config.decorations')
require('config.environment')
require('config.inputs')
require('config.misc')
require('config.monitors')
require('config.windowrules')
require('config.workspaces')



-- Cursor
hl.env("XCURSOR_THEME", "Bibata")
hl.env("XCURSOR_SIZE", "18")
hl.env("HYPRCURSOR_THEME", "Bibata")
hl.env("HYPRCURSOR_SIZE", "18")

-- /home/therainbowgoblin/.config/uwsm/env - Aqui onde fica as mudanças de variaveis de ambiente, já que eu uso o uwsm
-- For Noctalia Color templates
require("noctalia").apply_theme()
