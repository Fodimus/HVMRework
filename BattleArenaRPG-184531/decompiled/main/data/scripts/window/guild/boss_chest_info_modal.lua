local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.chest.chest_info_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.name = "guild_boss_chest_info"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L3_1.chest_types
  L3_2 = L3_2.by_type
  L3_2 = L3_2[A1_2]
  L4_2 = L5_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  A0_2.layout = "ui/guild/chest_info.layout"
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league_level
  L7_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  A0_2.level = L6_2
  A0_2.league = L5_2
  A0_2.stage = A2_2
  A0_2.chest_type_name = A1_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.guild_boss_chest_stages
  L1_2 = L1_2.by_stage_sorted
  L2_2 = #L1_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "stage"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.int_to_string
  L5_2 = A0_2.stage
  L4_2 = L4_2(L5_2)
  L5_2 = " / "
  L6_2 = L4_1.int_to_string
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.caption = L4_2
end

L5_1.on_show = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.final_generate_slots
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_1.guild_boss_chest_stages
  L4_2 = L4_2.by_stage
  L5_2 = A0_2.stage
  L4_2 = L4_2[L5_2]
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.amount
    if not L10_2 then
      L10_2 = 1
    end
    L11_2 = L9_2.type
    if L11_2 == "hero" then
      L11_2 = L4_2.rewards_mod
      if L11_2 then
        goto lbl_26
      end
    end
    L11_2 = L4_2.coins_mod
    ::lbl_26::
    L12_2 = math
    L12_2 = L12_2.ceil
    L13_2 = L10_2 * L11_2
    L12_2 = L12_2(L13_2)
    L12_2 = L10_2 + L12_2
    L9_2.amount = L12_2
  end
  return L3_2
end

L5_1.final_generate_slots = L6_1

function L6_1(A0_2)
  local L1_2
end

L5_1.setup_window = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.get_chest_pos
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = L1_2.left
  L3_2 = L3_2 + 8
  L4_2 = L1_2.top
  L2_2 = L2_2(L3_2, L4_2)
  L1_2 = L2_2
  return L1_2
end

L5_1.get_chest_pos = L6_1
return L5_1
