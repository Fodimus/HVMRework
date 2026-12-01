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
L4_1 = {}
L5_1 = {}
L5_1.type = "number"
L4_1.opponent_id = L5_1
L5_1 = {}
L5_1.type = "number"
L4_1.map_level = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_hero_event_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.hero_event
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "event not active"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.hero_event_enemy_map
  L4_2 = L3_2.state
  L4_2 = L4_2.level
  L5_2 = A0_2.args
  L5_2 = L5_2.map_level
  if L4_2 ~= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "wrong map state"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.hero_event_squad
  L5_2 = L4_2
  L4_2 = L4_2.get_used_squad
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.is_dead
    if not L11_2 then
      L11_2 = L2_1.units
      L11_2 = L11_2.by_id
      L12_2 = L10_2.id
      L11_2 = L11_2[L12_2]
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = {}
      L15_2 = L10_2.id
      L14_2.id = L15_2
      L15_2 = L11_2.unit_type
      L14_2.type = L15_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.divide_units
  L8_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L9_2 = #L6_2
  if L9_2 < 1 then
    L10_2 = A0_2.throw
    L11_2 = "need more heroes"
    L10_2(L11_2)
  end
  if 5 < L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "too many heroes"
    L10_2(L11_2)
  end
  L10_2 = #L7_2
  if 1 < L10_2 then
    L10_2 = A0_2.throw
    L11_2 = "too many pets"
    L10_2(L11_2)
  end
  L11_2 = L3_2
  L10_2 = L3_2.get_point_info
  L12_2 = A0_2.args
  L12_2 = L12_2.opponent_id
  L13_2 = A1_2.exec_time
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L10_2.dump
  L11_2 = L11_2.type
  if L11_2 ~= "common" then
    L11_2 = L10_2.dump
    L11_2 = L11_2.type
    if L11_2 ~= "boss" then
      L11_2 = L10_2.dump
      L11_2 = L11_2.type
      if L11_2 ~= "main_boss" then
        L11_2 = A0_2.throw
        L12_2 = "wrong point type"
        L11_2(L12_2)
      end
    end
  end
  L11_2 = L10_2.is_available
  if not L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "locked"
    L11_2(L12_2)
  end
  L11_2 = L10_2.price
  L12_2 = A1_2.ds
  L12_2 = L12_2.user
  L13_2 = L12_2
  L12_2 = L12_2.spend_he_attack
  L14_2 = L11_2
  L15_2 = A1_2.exec_time
  L16_2 = A0_2
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  if not L12_2 then
    L12_2 = A0_2.throw
    L13_2 = "need more attacks"
    L12_2(L13_2)
  else
    A0_2.spend_currency = "he_attack"
    A0_2.spend_price = L11_2
  end
  L13_2 = L2_2
  L12_2 = L2_2.add_scores
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
  L12_2 = A1_2.rand
  L13_2 = L12_2
  L12_2 = L12_2.rand32
  L12_2 = L12_2(L13_2)
  L14_2 = L3_2
  L13_2 = L3_2.on_battle_start
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
  L13_2 = A1_2.ds
  L13_2 = L13_2.hero_event_battle_buffs
  L14_2 = L13_2
  L13_2 = L13_2.on_battle_start
  L15_2 = A1_2
  L13_2(L14_2, L15_2)
  L13_2 = A1_2.ds
  L13_2 = L13_2.hero_event_battle_tags
  L14_2 = L13_2
  L13_2 = L13_2.on_battle_start
  L15_2 = A1_2
  L13_2(L14_2, L15_2)
  L13_2 = {}
  L14_2 = A1_2.exec_time
  L13_2.battle_start_at = L14_2
  L13_2.battle_id = L12_2
  L14_2 = A0_2.args
  L14_2 = L14_2.opponent_id
  L13_2.battle_opponent_id = L14_2
  L13_2.hero_count = L9_2
  A0_2.battle_data = L13_2
end

L3_1.execute_impl = L4_1
return L3_1
