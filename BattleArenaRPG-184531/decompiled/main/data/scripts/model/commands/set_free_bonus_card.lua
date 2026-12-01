local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_free_bonus_card"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1
L4_1 = {}
L5_1 = {}
L5_1.type = "string"
L4_1.card_name = L5_1
L5_1 = {}
L5_1.type = "number"
L4_1.duration_days = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.args
  L2_2 = L2_2.card_name
  L3_2 = A0_2.args
  L3_2 = L3_2.duration_days
  L3_2 = L3_2 * 86400
  L4_2 = A1_2.ds
  L4_2 = L4_2.bonus_cards
  L5_2 = A1_2.model
  L5_2 = L5_2.user
  L6_2 = A1_2.exec_time
  L8_2 = L4_2
  L7_2 = L4_2.get
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L4_2
  L8_2 = L4_2.is_active
  L10_2 = L2_2
  L11_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L2_1.settings
  L9_2 = L9_2.starter_bonus_card_required_vip
  L10_2 = L7_2.starter_bonus
  L11_2 = L5_2.stats
  L11_2 = L11_2.vip_points
  if L8_2 or L10_2 == 2 then
    L12_2 = A0_2.throw
    L13_2 = "[StarterBonus] Card is already active. Ignoring."
    L12_2(L13_2)
  end
  if L10_2 == 0 then
    L12_2 = L5_2.team
    L12_2 = L12_2.level
    if L12_2 == 1 then
      L12_2 = L6_2 + L3_2
      L14_2 = L4_2
      L13_2 = L4_2.activate_starter_bonus
      L15_2 = L2_2
      L16_2 = L12_2
      L17_2 = L11_2
      L13_2(L14_2, L15_2, L16_2, L17_2)
      L13_2 = log
      L13_2 = L13_2.info
      L14_2 = "[StarterBonus] ACTIVATED: "
      L15_2 = L2_2
      L16_2 = " until "
      L17_2 = L12_2
      L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2
      L13_2(L14_2)
  end
  elseif L10_2 == 1 then
    L12_2 = L7_2.start_vip_points
    L13_2 = L11_2 - L12_2
    if L9_2 <= L13_2 then
      L14_2 = L6_2 + L3_2
      L16_2 = L4_2
      L15_2 = L4_2.activate_starter_bonus
      L17_2 = L2_2
      L18_2 = L14_2
      L19_2 = L11_2
      L15_2(L16_2, L17_2, L18_2, L19_2)
      L15_2 = log
      L15_2 = L15_2.info
      L16_2 = "[StarterBonus] EXTENDED (VIP "
      L17_2 = L13_2
      L18_2 = "): "
      L19_2 = L2_2
      L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2
      L15_2(L16_2)
    else
      L15_2 = L4_2
      L14_2 = L4_2.finish_starter_bonus
      L16_2 = L2_2
      L14_2(L15_2, L16_2)
      L14_2 = log
      L14_2 = L14_2.info
      L15_2 = "[StarterBonus] FINISHED (Low VIP "
      L16_2 = L13_2
      L17_2 = "): "
      L18_2 = L2_2
      L15_2 = L15_2 .. L16_2 .. L17_2 .. L18_2
      L14_2(L15_2)
    end
  end
end

L3_1.execute_impl = L4_1
return L3_1
