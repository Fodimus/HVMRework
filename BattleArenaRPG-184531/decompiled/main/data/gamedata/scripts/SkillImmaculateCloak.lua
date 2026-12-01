local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  L5_2 = relic
  L5_2 = L5_2.active_in_battle
  if not L5_2 then
    L5_2 = relic
    L5_2 = L5_2.activation_ready
    if L5_2 then
      L5_2 = A2_2.field
      if L5_2 == "hp" then
        L5_2 = A2_2.damage_type
        L6_2 = Constants
        L6_2 = L6_2.damage_type
        L6_2 = L6_2.magic
        if L5_2 == L6_2 and 0 < L3_2 then
          L5_2 = relic
          L6_2 = L5_2
          L5_2 = L5_2.activate
          L5_2(L6_2)
        end
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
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
    L5_2 = A1_2.activation_ready
    if not L5_2 then
      A1_2.activation_ready = true
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.take_damage
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.take_damage = L3_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroGeneral_epic_5_sp2_area
  L5_2.def = L6_2
  L5_2.external = true
  L5_2.loop_off = true
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.remove_negative_buffs
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_2.attribs
    L3_2 = L3_2.HP
    L5_2 = A0_2
    L4_2 = A0_2.get_arg0
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 * L4_2
    L3_2 = L3_2 * 0.01
    L5_2 = A0_2
    L4_2 = A0_2.do_heal
    L6_2 = L2_2
    L7_2 = L3_2
    L8_2 = "hp"
    L9_2 = L2_2
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    L5_2 = L2_2
    L4_2 = L2_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.heal_plus
    L6_2.def = L7_2
    L4_2(L5_2, L6_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroGeneral_epic_5_sp2_area
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.apply_start_change
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.update
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
