local L0_76554 = require, "utils.common"
local L0_76554, L1_76555 = L0_76554("utils.common"), "utils.common"
L1_76555 = require
local L1_76555, L2_76556 = L1_76555("battle.battle"), "battle.battle"
L2_76556 = require
L2_76556 = L2_76556("battle.guild_boss")
local L3_76557 = L0_76554.class, L1_76555
local L3_76557, L4_76558 = L3_76557(L1_76555), L1_76555
L4_76558 = require
local L4_76558, L5_76559 = L4_76558("battle.pvp_battle"), "battle.pvp_battle"
L5_76559 = L4_76558.center_background
L3_76557.center_background = L5_76559

function L5_76559(A0_76560, A1_76561, A2_76562)
  A0_76560.bg = A2_76562
  local L3_76563 = L3_76557.baseclass._init, A0_76560
  local L4_76564 = A0_76560, A1_76561
  local L5_76565 = A1_76561, false
  L3_76563(L4_76564, L5_76565, false)
  local L6_76566 = false
end

L3_76557._init = L5_76559

function L5_76559(A0_76567)
  assert(A0_76567.bg)
  local L1_76568 = application.background_file, "gamedata/art/backgrounds/"
  local L3_76570 = "gamedata/art/backgrounds/" .. A0_76567.bg
  return L1_76568(L3_76570)
end

L3_76557.get_background_file = L5_76559

function L5_76559(A0_76571, A1_76572)
  if A0_76571.ui and A0_76571.ui.on_unit_dead then
    local L2_76573, L3_76574 = A1_76572.delegate.add_popup, A1_76572.delegate, {
      str = TRSTR.icon_boss_soul
    }
    local L5_76576 = {
      str = TRSTR.icon_boss_soul
    }
    L5_76576.pause = 0.5
    
    function L5_76576.on_end(A0_76577)
      local L2_76578 = A0_76571.ui.on_unit_dead, A0_76571.ui, A0_76577
      local L3_76579 = A0_76571.ui, A0_76577, A1_76572.delegate
      L2_76578(L3_76579, A0_76577, A1_76572.delegate)
    end
    
    L2_76573(L3_76574, L5_76576)
  end
end

L3_76557.show_soul = L5_76559

function L5_76559(A0_76580, A1_76581)
  if A1_76581.is_guild_boss and A1_76581:is_guild_boss() then
    return L2_76556(A1_76581, false)
  end
  local L2_76582 = L3_76557.baseclass.create_unit_object, A0_76580
  local L3_76583 = A0_76580, A1_76581
  do return L2_76582(L3_76583, A1_76581) end
  local L4_76584 = A1_76581
end

L3_76557.create_unit_object = L5_76559

function L5_76559(A0_76585)
  L3_76557.baseclass.load_background(A0_76585)
  A0_76585:center_background()
  local L2_76586 = A0_76585.center_background
end

L3_76557.load_background = L5_76559
return L3_76557
