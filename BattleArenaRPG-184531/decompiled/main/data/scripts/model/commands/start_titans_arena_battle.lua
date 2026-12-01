local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.titan"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "table"
L5_1.heroes = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.opponent_rating = L6_1
L6_1 = {}
L6_1.type = "string"
L5_1.opponent_uid = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_titans_arena_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.titans_arena
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "event not active"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_titans_arena_attack
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 < 1 then
    L5_2 = A0_2.throw
    L6_2 = "zero attacks"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.divide_units
  L7_2 = A0_2.args
  L7_2 = L7_2.heroes
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L8_2 = #L7_2
  if L8_2 < 1 then
    L9_2 = A0_2.throw
    L10_2 = "need more titans"
    L9_2(L10_2)
  end
  if 5 < L8_2 then
    L9_2 = A0_2.throw
    L10_2 = "too many titans"
    L9_2(L10_2)
  end
  L9_2 = L6_2[1]
  if L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "too many pets"
    L9_2(L10_2)
  end
  L9_2 = L5_2[1]
  if L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "too many heroes"
    L9_2(L10_2)
  end
  L10_2 = A0_2
  L9_2 = A0_2.verify_start_units
  L11_2 = A1_2
  L12_2 = L7_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.spend_titans_arena_attack
  L11_2 = 1
  L12_2 = A1_2.exec_time
  L13_2 = A0_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = A0_2
  L9_2 = A0_2.emmit_quest_event
  L11_2 = "spend_titans_arena_attack"
  L12_2 = {}
  L12_2.count = 1
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A1_2.rand
  L10_2 = L9_2
  L9_2 = L9_2.rand32
  L9_2 = L9_2(L10_2)
  L10_2 = A1_2.ds
  L10_2 = L10_2.titans_arena
  L11_2 = L10_2
  L10_2 = L10_2.on_battle_start
  L12_2 = L9_2
  L13_2 = A1_2.exec_time
  L14_2 = A0_2.args
  L14_2 = L14_2.opponent_rating
  L15_2 = A0_2.args
  L15_2 = L15_2.opponent_uid
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = A1_2.exec_time
  A0_2.battle_start_at = L10_2
  A0_2.battle_id = L9_2
  L10_2 = {}
  A0_2.dnt_show_spent = L10_2
  L10_2 = A0_2.dnt_show_spent
  L10_2.titans_arena_attack = true
end

L4_1.execute_impl = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = ipairs
  L4_2 = A2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L2_1.check_exist
    L9_2 = A1_2
    L10_2 = L7_2.id
    L8_2(L9_2, L10_2)
  end
end

L4_1.verify_start_units = L5_1
return L4_1
