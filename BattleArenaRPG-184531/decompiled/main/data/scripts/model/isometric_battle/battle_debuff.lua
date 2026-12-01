local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.engine"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L3_1.create = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2.source = nil
  L3_2 = A2_2.def
  L3_2 = L3_2.id
  A0_2.debuff_id = L3_2
  A0_2.battle = A1_2
  L3_2 = L2_1.camp
  L3_2 = L3_2.left
  A0_2.self_camp = L3_2
  L3_2 = L2_1.camp
  L3_2 = L3_2.right
  A0_2.opp_camp = L3_2
  L3_2 = A2_2.def
  A0_2.def = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.trigger
  A0_2.trigger = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.tag
  A0_2.tag = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.init_data
  L3_2(L4_2)
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = "depths_chaos_debuffs/debuff_"
  L2_2 = A0_2.tag
  L1_2 = L1_2 .. L2_2
  L2_2 = L1_1.load_script
  L3_2 = L1_2
  L4_2 = L3_1
  L5_2 = "battle_debuff"
  L6_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.script = L2_2
  L2_2 = A0_2.script
  if L2_2 then
    L2_2 = A0_2.script
    L2_2()
  else
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = "[BattleDebuff]"
    L4_2 = "failed loading script "
    L5_2 = L1_2
    L4_2 = L4_2 .. L5_2
    L2_2(L3_2, L4_2)
  end
end

L3_1.init_data = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.tick_time = 0
  A0_2.triggered_counter = 0
  L1_2 = A0_2.battle
  L1_2 = L1_2.processed_debuffs
  L2_2 = A0_2.trigger
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.processed_debuffs
    L2_2 = A0_2.trigger
    L3_2 = {}
    L1_2[L2_2] = L3_2
  end
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = A0_2.battle
  L2_2 = L2_2.processed_debuffs
  L3_2 = A0_2.trigger
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L3_1.put_in_battle = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.tick_time
  L2_2 = L2_2 + A1_2
  A0_2.tick_time = L2_2
end

L3_1.update = L4_1

function L4_1(A0_2)
  local L1_2
  A0_2.tick_time = 0
end

L3_1.apply = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.buff_effects
    L8_2 = L8_2.untargetable
    if L8_2 then
    else
      L8_2 = L7_2.config
      L8_2 = L8_2.relic_untargetable
      if L8_2 then
      else
        L8_2 = L7_2.config
        L8_2 = L8_2.is_summoned
        if L8_2 then
          L8_2 = A2_2.summoned_check
          if L8_2 then
        end
        else
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = L3_2
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
  return L3_2
end

L3_1.get_affected_camp = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.is_invulnerable
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.take_damage
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = true
    L5_2 = L3_2
    return L4_2, L5_2
  else
    L4_2 = A1_2
    L3_2 = A1_2.add_invulnerable_popup
    L3_2(L4_2)
  end
  L3_2 = false
  return L3_2
end

L3_1.do_damage = L4_1
return L3_1
