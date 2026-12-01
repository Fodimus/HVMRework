local L0_75705 = require, "utils.common"
local L0_75705, L1_75706 = L0_75705("utils.common"), "utils.common"
L1_75706 = require
local L1_75706, L2_75707 = L1_75706("battle.battle"), "battle.battle"
L2_75707 = require
L2_75707 = L2_75707("battle.pvp_battle")
local L3_75708 = L0_75705.class, L1_75706
local L3_75708, L4_75709 = L3_75708(L1_75706), L1_75706
L4_75709 = L2_75707.setup_background_scale
L3_75708.setup_background_scale = L4_75709
L4_75709 = L2_75707.center_background
L3_75708.center_background = L4_75709
L4_75709 = L2_75707.create_background
L3_75708.create_background = L4_75709

function L4_75709(A0_75710, A1_75711)
  local L3_75712 = L3_75708.baseclass._init, A0_75710, A1_75711
  local L4_75713 = A0_75710, A1_75711, false
  L3_75712(L4_75713, A1_75711, false)
  local L5_75714 = A1_75711
end

L3_75708._init = L4_75709

function L4_75709(A0_75715)
  do return application.background_file("gamedata/art/backgrounds/bg_arena_0") end
  local L2_75716 = application.background_file
end

L3_75708.get_background_file = L4_75709

function L4_75709(A0_75717, A1_75718)
  if A0_75717.ui and A0_75717.ui.on_my_emoji then
    local L2_75719, L3_75720 = A0_75717.ui.on_my_emoji, A0_75717.ui, {
      type = A1_75718.type,
      variant = A1_75718.variant
    }
    local L5_75722 = {
      type = A1_75718.type,
      variant = A1_75718.variant
    }
    L2_75719(L3_75720, L5_75722)
  end
end

L3_75708.send_emoji = L4_75709

function L4_75709(A0_75723, A1_75724)
  if A0_75723.ui and A0_75723.ui.on_unit_dead then
    local L2_75725, L3_75726 = A1_75724.delegate.add_popup, A1_75724.delegate, {
      str = TRSTR.icon_soul
    }
    local L5_75728 = {
      str = TRSTR.icon_soul
    }
    L5_75728.pause = 0.5
    
    function L5_75728.on_end(A0_75729)
      local L2_75730 = A0_75723.ui.on_unit_dead, A0_75723.ui, A0_75729
      local L3_75731 = A0_75723.ui, A0_75729, A1_75724.delegate
      L2_75730(L3_75731, A0_75729, A1_75724.delegate)
    end
    
    L2_75725(L3_75726, L5_75728)
  end
end

L3_75708.show_soul = L4_75709
return L3_75708
