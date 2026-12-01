local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L3_1
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L3_1.create = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.battle = A1_2
  A0_2.self_camp = A3_2
  L4_2 = L1_1.clanwar_buffs
  L4_2 = L4_2.by_id
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.arg
  L6_2 = L0_1.wraptable
  L7_2 = L4_2
  L8_2 = {}
  L9_2 = A2_2.arg
  L8_2.arg = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.perk_def = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.init_data
  L6_2(L7_2)
  L6_2 = A2_2.arg
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = L5_2 or L7_2
  if not L5_2 then
    L7_2 = 1
  end
  L6_2 = L6_2 / L7_2
  A0_2.multiply = L6_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.perk_def
  L1_2 = L1_2.skill
  L2_2 = L2_1.load_script
  L3_2 = L1_2
  L4_2 = L3_1
  L5_2 = "clanwar_buff"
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
    L3_2 = "[ClanwarBuff]"
    L4_2 = "failed loading Buff script "
    L5_2 = L1_2
    L4_2 = L4_2 .. L5_2
    L2_2(L3_2, L4_2)
  end
end

L3_1.init_data = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.perk_def
  L1_2 = L1_2.arg
  L1_2 = L1_2 * 0.01
  return L1_2
end

L3_1.get_arg = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.self_camp
  L2_2 = A0_2.perk_def
  L2_2 = L2_2.affected_camp
  L1_2 = L1_2 * L2_2
  return L1_2
end

L3_1.get_target_camp = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L5_2 = A0_2
  L4_2 = A0_2.get_target_camp
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_alive
    L6_2 = L6_2(L7_2)
    if not L6_2 then
    else
      L6_2 = L5_2.config
      L6_2 = L6_2.relic_untargetable
      if L6_2 then
      else
        L7_2 = L5_2
        L6_2 = L5_2.is_invulnerable
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L7_2 = L5_2
          L6_2 = L5_2.add_invulnerable_popup
          L6_2(L7_2)
        else
          L7_2 = A0_2
          L6_2 = A0_2.apply
          L8_2 = L5_2
          L6_2(L7_2, L8_2)
        end
      end
    end
  end
end

L3_1.on_unit_die = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.apply = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.perk_def
  L2_2 = L2_2.buff_def
  if L2_2 then
    L2_2 = A0_2.perk_def
    L2_2 = L2_2.buff_def
    L2_2 = L2_2.effect
    if L2_2 then
      L3_2 = A1_2
      L2_2 = A1_2.load_effect
      L4_2 = A0_2.perk_def
      L4_2 = L4_2.buff_def
      L4_2 = L4_2.effect
      L2_2(L3_2, L4_2)
    end
  end
end

L3_1.preload_resources = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.on_battle_start = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.do_update_in_battle = L4_1
return L3_1
