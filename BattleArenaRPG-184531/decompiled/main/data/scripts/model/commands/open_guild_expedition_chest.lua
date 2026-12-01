local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_guild_expedition_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.mail_id = L6_1
L6_1 = {}
L6_1.type = "id"
L6_1.table = "expedition_levels"
L5_1.level_id = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.opp_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.inbox
  L3_2 = A0_2.args
  L3_2 = L3_2.mail_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.type
  if L3_2 == 0 then
    L3_2 = A0_2.throw
    L4_2 = "open chest without mail"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.add_item
    L11_2 = A1_2
    L12_2 = L8_2
    L13_2 = {}
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.rewards
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.inbox
  L5_2 = L4_2
  L4_2 = L4_2.remove_mail
  L6_2 = A0_2.args
  L6_2 = L6_2.mail_id
  L4_2(L5_2, L6_2)
  L4_2 = assert
  L5_2 = L2_1.expedition_levels
  L5_2 = L5_2.by_id
  L6_2 = A0_2.args
  L6_2 = L6_2.level_id
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = assert
  L6_2 = L4_2.opponents
  L7_2 = A0_2.args
  L7_2 = L7_2.opp_id
  L6_2 = L6_2[L7_2]
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L7_2 = L6_2
  L6_2 = L6_2.get_current_league_level
  L8_2 = A1_2.exec_time
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = {}
  L9_2 = L5_2.chest_type_name
  L8_2.type = L9_2
  L8_2.level = L7_2
  L8_2.mechanics = "guild_expedition"
  L9_2 = L3_1.generate
  L10_2 = A1_2
  L11_2 = L8_2
  L12_2 = A0_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = {}
  L11_2 = L5_2.chest_type_name
  L10_2.type = L11_2
  L10_2.level = L7_2
  A0_2.chest = L10_2
  L10_2 = ipairs
  L11_2 = L9_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L16_2 = A0_2
    L15_2 = A0_2.add_item
    L17_2 = A1_2
    L18_2 = L14_2
    L19_2 = {}
    L15_2(L16_2, L17_2, L18_2, L19_2)
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = A0_2.rewards
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
