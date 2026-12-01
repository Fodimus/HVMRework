local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.buffs.retract"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_debuff
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.need_debuff
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        if L7_2 then
          L9_2 = L7_2
          L8_2 = L7_2.is_alive
          L8_2 = L8_2(L9_2)
          if L8_2 then
            L8_2 = common
            L8_2 = L8_2.wraptable
            L9_2 = assert
            L10_2 = relic
            L10_2 = L10_2.def
            L10_2 = L10_2.skill
            L10_2 = L10_2.buff
            L9_2 = L9_2(L10_2)
            L10_2 = {}
            L10_2.name = "SkillBlackwoodHeart_debuff"
            L11_2 = relic
            L12_2 = L11_2
            L11_2 = L11_2.get_arg0
            L11_2 = L11_2(L12_2)
            L10_2.time = L11_2
            L8_2 = L8_2(L9_2, L10_2)
            L9_2 = Buff
            L9_2 = L9_2.create
            L10_2 = L8_2
            L11_2 = L7_2
            L12_2 = relic
            L12_2 = L12_2.unit
            L9_2 = L9_2(L10_2, L11_2, L12_2)
            L11_2 = L7_2
            L10_2 = L7_2.add_buff
            L12_2 = L9_2
            L13_2 = A1_2
            L10_2(L11_2, L12_2, L13_2)
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.need_debuff = L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.need_debuff
  L4_2 = A1_2.unit
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A2_2.def
  L3_2 = L3_2.no_retraction
  L5_2 = A2_2
  L4_2 = A2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if not L3_2 and not L4_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = A0_2.def
    L6_2 = L6_2.skill
    L6_2 = L6_2.script_args
    L6_2 = L6_2[3]
    L5_2 = L5_2[L6_2]
    L6_2 = L0_1.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = A1_2
    L10_2 = 70
    L11_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    L7_2 = override_method
    L8_2 = L6_2.on_removed
    L9_2 = L3_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.on_removed = L7_2
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_boss = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Engine
    L9_2 = L9_2.calc_distance_sq
    L10_2 = L8_2.position
    L11_2 = L2_2.position
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2 ^ 0.5
    L10_2 = A0_2.def
    L10_2 = L10_2.skill
    L10_2 = L10_2.script_args
    L10_2 = L10_2[2]
    if L9_2 < L10_2 then
      L10_2 = L4_1
      L11_2 = A0_2
      L12_2 = L2_2
      L13_2 = L8_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = {}
    L2_2.need_debuff = L3_2
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Fairy_root
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L6_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.update
L11_1 = L1_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L5_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
