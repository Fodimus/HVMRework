local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.chest_drop"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "model.commands.base"
L4_1, L5_1, L6_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1, L6_1)
L4_1 = require
L5_1 = "model.commands.get_mail_reward"
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.mail_id = L6_1
L3_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "accept_bonus"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.inbox
  L3_2 = A0_2.args
  L3_2 = L3_2.mail_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_text_params
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.bonus_id
  L4_2 = L1_1.mail_bonuses
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "invalid mail"
    L5_2(L6_2)
  end
  L5_2 = L4_1.execute_impl
  L6_2 = A0_2
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = L4_2.chest
  if L5_2 then
    L5_2 = L4_2.chest_amount
    if not L5_2 then
      L5_2 = 1
    end
    L6_2 = A1_2.ds
    L6_2 = L6_2.user
    L6_2 = L6_2.pvp_arena
    L7_2 = L6_2
    L6_2 = L6_2.get_current_league
    L8_2 = A1_2.exec_time
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = 1
    L8_2 = L1_1.pvp_arena_leagues
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L6_2]
    if L8_2 then
      L9_2 = L8_2.chest_level
      L7_2 = L9_2 or L7_2
      if not L9_2 then
      end
    end
    L9_2 = L4_2.chest
    L9_2 = L9_2.type
    L10_2 = {}
    A0_2.chest_rewards = L10_2
    L10_2 = {}
    L10_2.type = L9_2
    L10_2.level = L7_2
    L10_2.mechanics = "bonus"
    L11_2 = {}
    L11_2.type = L9_2
    L11_2.level = L7_2
    L11_2.count = L5_2
    A0_2.chest = L11_2
    L11_2 = 1
    L12_2 = L5_2
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L15_2 = L2_1.generate
      L16_2 = A1_2
      L17_2 = L10_2
      L18_2 = A0_2
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = A0_2.chest_rewards
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
      L16_2 = ipairs
      L17_2 = L15_2
      L16_2, L17_2, L18_2 = L16_2(L17_2)
      for L19_2, L20_2 in L16_2, L17_2, L18_2 do
        L22_2 = A0_2
        L21_2 = A0_2.add_item
        L23_2 = A1_2
        L24_2 = L20_2
        L25_2 = {}
        L21_2(L22_2, L23_2, L24_2, L25_2)
      end
    end
  else
    L5_2 = L4_2.pair_chest
    if L5_2 then
      L5_2 = A1_2.ds
      L5_2 = L5_2.pair_chests
      L6_2 = L4_2.pair_chest
      L6_2 = L6_2.id
      L5_2 = L5_2[L6_2]
      L7_2 = L5_2
      L6_2 = L5_2.on_chest_got
      L8_2 = A1_2.exec_time
      L9_2 = true
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

L3_1.execute_impl = L5_1
return L3_1
