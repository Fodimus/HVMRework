local L0_77617 = require, "utils.common"
local L0_77617, L1_77618 = L0_77617("utils.common"), "utils.common"
L1_77618 = require
local L1_77618, L2_77619 = L1_77618("battle.battle"), "battle.battle"
L2_77619 = require
L2_77619 = L2_77619("battle.guild_boss")
local L3_77620 = L0_77617.class, L1_77618
local L3_77620, L4_77621 = L3_77620(L1_77618), L1_77618

function L4_77621(A0_77622, A1_77623, A2_77624, A3_77625)
  A0_77622.bg = A3_77625
  local L4_77626 = L3_77620.baseclass._init, A0_77622
  local L5_77627 = A0_77622, A1_77623
  local L6_77628 = A1_77623, A2_77624
  L4_77626(L5_77627, L6_77628, A2_77624)
  local L7_77629 = A2_77624
end

L3_77620._init = L4_77621

function L4_77621(A0_77630)
  assert(A0_77630.bg)
  local L1_77631 = application.background_file, "gamedata/art/backgrounds/"
  local L3_77633 = "gamedata/art/backgrounds/" .. A0_77630.bg
  return L1_77631(L3_77633)
end

L3_77620.get_background_file = L4_77621

function L4_77621(A0_77634, A1_77635)
  if A0_77634.ui and A0_77634.ui.on_unit_dead then
    local L2_77636, L3_77637 = A1_77635.delegate.add_popup, A1_77635.delegate, {
      str = TRSTR.icon_boss_soul
    }
    local L5_77639 = {
      str = TRSTR.icon_boss_soul
    }
    L5_77639.pause = 0.5
    
    function L5_77639.on_end(A0_77640)
      local L2_77641 = A0_77634.ui.on_unit_dead, A0_77634.ui, A0_77640
      local L3_77642 = A0_77634.ui, A0_77640, A1_77635.delegate
      L2_77641(L3_77642, A0_77640, A1_77635.delegate)
    end
    
    L2_77636(L3_77637, L5_77639)
  end
end

L3_77620.show_soul = L4_77621

function L4_77621(A0_77643, A1_77644)
  if A1_77644.is_guild_boss and A1_77644:is_guild_boss() then
    return L2_77619(A1_77644, A0_77643.inverted)
  end
  local L2_77645 = L3_77620.baseclass.create_unit_object, A0_77643
  local L3_77646 = A0_77643, A1_77644
  do return L2_77645(L3_77646, A1_77644) end
  local L4_77647 = A1_77644
end

L3_77620.create_unit_object = L4_77621
return L3_77620
