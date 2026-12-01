local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.set_battle_result_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_battle.monster_unit"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands.depths_chaos_complete_room"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.point_id = L8_1
L8_1 = {}
L8_1.type = "number"
L8_1.is_enum = "battle_result_code"
L7_1.result_code = L8_1
L8_1 = {}
L8_1.type = "table"
L7_1.log = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_depths_chaos_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_map
  L3_2 = A0_2.args
  L3_2 = L3_2.point_id
  L4_2 = L2_2[L3_2]
  L6_2 = L4_2
  L5_2 = L4_2.dump
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.args
  L6_2 = L6_2.log
  L7_2 = L4_2.start_id
  L9_2 = A0_2
  L8_2 = A0_2.check_battle
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    return
  end
  L8_2 = L6_2.seed
  if L8_2 then
    L8_2 = L6_2.seed
    if L8_2 == L7_2 then
      goto lbl_30
    end
  end
  L8_2 = A0_2.throw
  L9_2 = "invalid seed"
  L10_2 = {}
  L10_2.expected = L7_2
  L11_2 = L6_2.seed
  L10_2.actual = L11_2
  L8_2(L9_2, L10_2)
  ::lbl_30::
  L8_2 = A0_2.args
  L8_2 = L8_2.result_code
  L9_2 = L3_1.battle_result_code
  L9_2 = L9_2.win
  if L8_2 == L9_2 then
    L8_2 = L5_2.is_completed
    if not L8_2 then
      L8_2 = A0_2.throw
      L9_2 = "wrong room"
      L8_2(L9_2)
    end
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.depths_chaos_squad
  L10_2 = L8_2
  L9_2 = L8_2.save_units_state
  L11_2 = A1_2
  L12_2 = A0_2.args
  L12_2 = L12_2.log
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = {}
  A0_2.rewards = L9_2
  L9_2 = L5_1.verify_log
  L10_2 = A0_2
  L11_2 = A1_2
  L12_2 = L3_2
  L13_2 = A1_2.exec_time
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = L5_1.add_exp_for_monsters
  L10_2 = A0_2
  L11_2 = A1_2
  L12_2 = L4_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L5_1.add_crystals
  L10_2 = A0_2
  L11_2 = A1_2
  L9_2(L10_2, L11_2)
  L9_2 = ipairs
  L10_2 = A0_2.rewards
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = A0_2
    L14_2 = A0_2.add_item
    L16_2 = A1_2
    L17_2 = L13_2
    L18_2 = nil
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
  L9_2 = L5_2.goblin
  if L9_2 then
    L9_2 = L5_2.goblin_state
    if not L9_2 then
      L9_2 = A0_2.args
      L9_2 = L9_2.log
      L9_2 = L9_2.goblin
      if not L9_2 then
        L9_2 = {}
      end
      L10_2 = L9_2.type
      L11_2 = L5_2.goblin
      if L10_2 == L11_2 then
        L10_2 = L9_2.win
        if L10_2 then
          L4_2.goblin_state = "win"
      end
      else
        L4_2.goblin_state = "lose"
      end
    end
  end
  L9_2 = L5_1.get_point_battle_data
  L10_2 = A1_2.ds
  L11_2 = L3_2
  L12_2 = A1_2.exec_time
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L2_2
  L10_2 = L2_2.get_battle_mult
  L10_2 = L10_2(L11_2)
  L11_2 = L9_2.team_exp
  if L11_2 then
    L11_2 = A1_2.ds
    L11_2 = L11_2.user
    L12_2 = L11_2
    L11_2 = L11_2.add_team_exp
    L13_2 = L9_2.team_exp
    L13_2 = L13_2 * L10_2
    L14_2 = A0_2
    L11_2(L12_2, L13_2, L14_2)
  end
  L4_2.start_id = 0
end

L6_1.execute_impl = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  return L3_2(L4_2, L5_2)
end

L6_1.check_battle = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L3_2 = {}
  L4_2 = A1_2.is_boss
  if L4_2 then
    L4_2 = L0_1.merge
    L5_2 = L2_2.boss_create_config
    if not L5_2 then
      L5_2 = {}
    end
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  else
    L4_2 = L0_1.merge
    L5_2 = L2_2.unit_create_config
    if not L5_2 then
      L5_2 = {}
    end
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  end
  L4_2 = L2_1.units
  L4_2 = L4_2.by_id
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_1
  L6_2 = A1_2
  L7_2 = L3_2
  return L5_2(L6_2, L7_2)
end

L6_1.get_battle_enemy = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = nil
  L4_2 = A2_2.type
  L5_2 = L3_1.unit_type
  L5_2 = L5_2.mercenary
  if L4_2 == L5_2 then
    L4_2 = A1_2.ds
    L4_2 = L4_2.depths_chaos_mercenary
    L5_2 = A2_2.id
    L3_2 = L4_2[L5_2]
    L5_2 = A0_2.assert
    L6_2 = L3_2.level
    L6_2 = 0 < L6_2
    L7_2 = "locked mercenary"
    L8_2 = {}
    L9_2 = A2_2.id
    L8_2.unit_id = L9_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L4_2 = A1_2.ds
    L4_2 = L4_2.depths_chaos_squad
    L5_2 = A2_2.id
    L3_2 = L4_2[L5_2]
  end
  return L3_2
end

L6_1.get_hero_model = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.is_dead
  if L2_2 ~= 0 then
    L2_2 = A0_2.throw
    L3_2 = "try use dead hero"
    L2_2(L3_2)
  end
end

L6_1.verify_sp_fields = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = require
  L3_2 = "model.depths_chaos_battle.battle"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.unit_type
  L5_2 = L3_1.unit_type
  L5_2 = L5_2.pet
  if L4_2 == L5_2 then
    L4_2 = L2_2.create_pet
    L5_2 = {}
    L6_2 = A1_2
    return L4_2(L5_2, L6_2)
  end
  L4_2 = L2_2.create_left_unit
  L5_2 = {}
  L6_2 = A1_2
  return L4_2(L5_2, L6_2)
end

L6_1.get_battle_hero = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = ipairs
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L3_2 = L3_2.waves
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.enemies
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = A0_2.assert
      L13_2 = L11_2.unit_id
      L14_2 = "unit id not defined"
      L12_2(L13_2, L14_2)
      L12_2 = A0_2.assert
      L13_2 = L2_1.units
      L13_2 = L13_2.by_id
      L14_2 = L11_2.id
      L13_2 = L13_2[L14_2]
      L14_2 = "unknown enemy"
      L15_2 = {}
      L16_2 = L11_2.id
      L15_2.hero_id = L16_2
      L12_2(L13_2, L14_2, L15_2)
      L12_2 = L11_2.gs
      if L12_2 then
        L13_2 = A0_2
        L12_2 = A0_2.get_battle_enemy
        L14_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = math
        L13_2 = L13_2.ceil
        L14_2 = L12_2.gs
        L13_2 = L13_2(L14_2)
        L14_2 = math
        L14_2 = L14_2.abs
        L15_2 = L11_2.gs
        L15_2 = L13_2 - L15_2
        L14_2 = L14_2(L15_2)
        L15_2 = A0_2.assert
        L16_2 = L13_2 * 0.05
        L16_2 = L14_2 <= L16_2
        L17_2 = "enemy power invalid"
        L18_2 = {}
        L18_2.expected = L13_2
        L19_2 = L11_2.gs
        L18_2.log = L19_2
        L15_2(L16_2, L17_2, L18_2)
      end
    end
  end
end

L6_1.verify_log_enemies = L7_1
return L6_1
