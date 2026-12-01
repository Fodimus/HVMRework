local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = L1_1.class
L3_1 = require
L4_1 = "client.actions.action_base"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "season_battle_offer"
  L1_2(L2_2, L3_2)
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = A0_2._name
  L1_2.name = L2_2
  L1_2.icon = "season_battle/season_battle_offer_icon.nxi"
  L2_2 = {}
  L2_2.window = "actions"
  L3_2 = L1_2.icon
  L2_2.icon = L3_2
  L3_2 = L0_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.season_battle
  L4_2 = L4_2.offer
  L6_2 = L4_2
  L5_2 = L4_2.is_active
  L5_2 = L5_2(L6_2)
  L1_2.active = L5_2
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = "season_battle"
  L9_2 = L3_2
  L8_2 = L3_2.server_time
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L7_2 = L4_2
  L6_2 = L4_2.get_start
  L6_2 = L6_2(L7_2)
  L1_2.start_at = L6_2
  L6_2 = L5_2.end_at
  L1_2.end_at = L6_2
  L1_2.def = L2_2
  L6_2 = L1_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["action.season_battle_offer_override.text"]
  L10_2 = L4_2
  L9_2 = L4_2.get_bonus
  L9_2 = L9_2(L10_2)
  L7_2.amount = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L1_2.override_text = L6_2
  return L1_2
end

L2_1.get = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L0_1.instance
    L4_2 = L2_2
    L3_2 = L2_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = L2_2.model
    L4_2 = L4_2.season_battle
    L5_2 = L4_2
    L4_2 = L4_2.is_active
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = require
      L5_2 = "window.season_battle.season_battle_modal"
      L4_2 = L4_2(L5_2)
      L5_2 = L4_2
      L5_2 = L5_2()
      L7_2 = L5_2
      L6_2 = L5_2.show
      L6_2(L7_2)
    end
  end
end

L2_1.on_click = L3_1
return L2_1
