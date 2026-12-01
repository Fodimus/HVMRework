local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.relic"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L5_1.create = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  A0_2.source = nil
  L4_2 = A2_2.buff_id
  A0_2.buff_id = L4_2
  A0_2.team_level = A3_2
  A0_2.battle = A1_2
  L4_2 = L3_1.camp
  L4_2 = L4_2.left
  A0_2.self_camp = L4_2
  L4_2 = L3_1.camp
  L4_2 = L4_2.right
  A0_2.opp_camp = L4_2
  L4_2 = L1_1.hero_event_battle_buffs
  L4_2 = L4_2.by_id
  L5_2 = A2_2.buff_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.trigger
  A0_2.trigger = L5_2
  L5_2 = A2_2.relic_def
  A0_2.relic_def = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.init_data
  L5_2(L6_2)
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = "hero_event_relics/he_battle_relic_"
  L2_2 = A0_2.buff_id
  L1_2 = L1_2 .. L2_2
  L2_2 = L2_1.load_script
  L3_2 = L1_2
  L4_2 = L5_1
  L5_2 = "he_relic"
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
    L3_2 = "[HEBattleRelic]"
    L4_2 = "failed loading script "
    L5_2 = L1_2
    L4_2 = L4_2 .. L5_2
    L2_2(L3_2, L4_2)
  end
end

L5_1.init_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.get_arg0_value
  L2_2 = A0_2.relic_def
  L3_2 = {}
  L4_2 = A0_2.team_level
  L3_2.level = L4_2
  L1_2 = L1_2(L2_2, L3_2)
  return L1_2
end

L5_1.get_arg0 = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.relic_def
  L1_2 = L1_2.script_args
  return L1_2
end

L5_1.script_args = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._limit = 1
  A0_2.tick_time = 0
  A0_2.triggered_counter = 0
  L1_2 = A0_2.battle
  L1_2 = L1_2.processed_perks
  L2_2 = A0_2.trigger
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.processed_perks
    L2_2 = A0_2.trigger
    L3_2 = {}
    L1_2[L2_2] = L3_2
  end
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = A0_2.battle
  L2_2 = L2_2.processed_perks
  L3_2 = A0_2.trigger
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L5_1.put_in_battle = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.tick_time = 0
  L1_2 = A0_2.triggered_counter
  L1_2 = L1_2 + 1
  A0_2.triggered_counter = L1_2
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = A0_2.battle
  L2_2 = L2_2.active_perks
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._limit
  if L1_2 then
    L1_2 = A0_2.triggered_counter
    L2_2 = A0_2._limit
    if L1_2 >= L2_2 then
      L1_2 = table
      L1_2 = L1_2.insert
      L2_2 = A0_2.battle
      L2_2 = L2_2.complete_perks
      L3_2 = A0_2
      L1_2(L2_2, L3_2)
    end
  end
end

L5_1.activate = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.tick_time
  L2_2 = L2_2 + A1_2
  A0_2.tick_time = L2_2
end

L5_1.update = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  if not A1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._limit
  if L2_2 then
    L2_2 = A0_2.triggered_counter
    L3_2 = A0_2._limit
    if L2_2 >= L3_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = true
  return L2_2
end

L5_1.on_unit_die = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._limit
  if L2_2 then
    L2_2 = A0_2.triggered_counter
    L3_2 = A0_2._limit
    if L2_2 >= L3_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = true
  return L2_2
end

L5_1.on_unit_ult_casting = L6_1

function L6_1(A0_2, A1_2)
end

L5_1.preload_resources = L6_1

function L6_1(A0_2)
  local L1_2
end

L5_1.apply = L6_1

function L6_1(A0_2)
  local L1_2
end

L5_1.apply_start_changes = L6_1

function L6_1(A0_2, A1_2, A2_2)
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

L5_1.get_affected_camp = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    L2_2 = next
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = nil
  do return L2_2 end
  ::lbl_10::
  L2_2 = A0_2.battle
  L2_2 = L2_2.rand
  L4_2 = L2_2
  L3_2 = L2_2.random
  L5_2 = 1
  L6_2 = #A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2[L3_2]
  L5_2 = L4_2
  L6_2 = L3_2
  return L5_2, L6_2
end

L5_1.get_random_target = L6_1

function L6_1(A0_2, A1_2, A2_2)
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

L5_1.do_damage = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A5_2 then
    L7_2 = A1_2
    L6_2 = A1_2.is_invulnerable
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_16
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.take_heal
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2 or L10_2
  if not A4_2 then
    L10_2 = A0_2.source
  end
  L11_2 = true
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  goto lbl_18
  ::lbl_16::
  L7_2 = A1_2
  L6_2 = A1_2.add_invulnerable_popup
  L6_2(L7_2)
  ::lbl_18::
end

L5_1.do_heal = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.foreach_alive_unit
  L3_2 = A0_2.self_camp
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    A0_2.source = L4_2
    L5_2 = true
    return L5_2
  end
  L1_2 = false
  return L1_2
end

L5_1.attach_source = L6_1
return L5_1
