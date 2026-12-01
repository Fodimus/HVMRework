local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  L2_2 = L2_2.active_in_battle
  if not L2_2 then
    L2_2 = relic
    L3_2 = L2_2
    L2_2 = L2_2.activate
    L2_2(L3_2)
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.relic_reflection_damage_79
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.relic_reflection_damage_79
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L7_2
        L8_2 = L7_2.apply_target
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  L3_2 = {}
  A1_2.relic_reflection_damage_79 = L3_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    if L3_2 then
      L3_2 = L2_2.manual_skill
      L4_2 = override_method
      L5_2 = L2_2.manual_skill
      L5_2 = L5_2.finish
      L6_2 = L0_1
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.finish = L4_2
      L3_2 = {}
      L2_2.relic_reflection_damage_79 = L3_2
      L3_2 = override_method
      L4_2 = L2_2.do_delay_damage
      L5_2 = L1_1
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.do_delay_damage = L3_2
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  if 1 <= L3_2 then
    A1_2.attack_timer = 0
    L3_2 = {}
    L4_2 = A1_2.power
    L3_2.amount = L4_2
    L4_2 = Constants
    L4_2 = L4_2.damage_type
    L4_2 = L4_2.magic
    L3_2.damage_type = L4_2
    L3_2.field = "hp"
    L4_2 = A1_2.caster
    L3_2.source = L4_2
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.take_damage
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.HeroNinja_atk2_explosion
    L6_2.def = L7_2
    L4_2(L5_2, L6_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.unit
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.source_relic
      L4_2 = L4_2.apply_target
      if L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.is_alive
        L4_2 = L4_2(L5_2)
        if not L4_2 then
          L4_2 = table
          L4_2 = L4_2.insert
          L5_2 = L2_2.relic_reflection_damage_79
          L6_2 = A1_2.source_relic
          L4_2(L5_2, L6_2)
        end
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.buff_target
  if L2_2 then
    L2_2 = A0_2.buff_target
    L2_2 = L2_2 == A1_2
  end
  return L2_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L5_2 = L2_2
  L4_2 = L2_2.get_affected_camp
  L6_2 = L2_2.opp_camp
  L7_2 = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.is_invulnerable
    L10_2 = L10_2(L11_2)
    if not L10_2 then
      L10_2 = L5_1
      L11_2 = A0_2
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      if not L10_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L3_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_random_target
  L7_2 = L3_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = Buff
    L7_2 = L7_2.create
    L8_2 = A0_2.def
    L8_2 = L8_2.skill
    L8_2 = L8_2.buff
    L9_2 = L5_2
    L10_2 = L2_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L7_2.attack_timer = 0
    L9_2 = A0_2
    L8_2 = A0_2.get_arg0
    L8_2 = L8_2(L9_2)
    L7_2.power = L8_2
    L7_2.source_relic = A0_2
    L8_2 = override_method
    L9_2 = L7_2.update
    L10_2 = L3_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.update = L8_2
    L8_2 = override_method
    L9_2 = L7_2.on_removed_damage
    L10_2 = L4_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.on_removed_damage = L8_2
    L9_2 = L5_2
    L8_2 = L5_2.add_buff
    L10_2 = L7_2
    L11_2 = L2_2
    L8_2(L9_2, L10_2, L11_2)
    A0_2.buff_target = L5_2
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
  L5_2 = L5_2.HeroMoonWitch_ring
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroNinja_atk2_explosion
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L8_1.apply_target = L6_1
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
L10_1 = L10_1.apply_start_change
L11_1 = L2_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
