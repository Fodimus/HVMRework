local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)
L1_1 = 0.5
L2_1 = 200

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L1_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.check_alive_ally
      L5_2 = L5_2(L6_2)
      if L5_2 or 0 < L4_2 then
        L6_2 = relic
        L7_2 = L6_2
        L6_2 = L6_2.activate
        L6_2(L7_2)
      end
    end
  end
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2.def
  L2_2 = L2_2.tags
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 == "unholy" then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = L5_1
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = A3_2
    L7_2 = {}
    L9_2 = A1_2
    L8_2 = A1_2.get_arg0
    L8_2 = L8_2(L9_2)
    L8_2 = L8_2 * 2
    L7_2.amount = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L7_2 = L0_1.create
      L8_2 = A1_2.def
      L8_2 = L8_2.skill
      L8_2 = L8_2.buff
      L9_2 = A2_2
      L10_2 = A1_2.unit
      L11_2 = A2_2.direction
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
    end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = A0_2.unit
  L4_2 = common
  L4_2 = L4_2.copy
  L5_2 = L3_2.position
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HolyCross
  L5_2.def = L6_2
  L5_2.origin = L4_2
  L6_2 = L2_2.delegate
  if L6_2 then
    L6_2 = L2_2.delegate
    L7_2 = L6_2
    L6_2 = L6_2.add_effect
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L6_2.source = L3_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.amount = L7_2
  L8_2 = L3_2
  L7_2 = L3_2.get_affected_camp
  L9_2 = L3_2.opp_camp
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = Engine
    L13_2 = L13_2.calc_distance_sq
    L14_2 = L12_2.position
    L15_2 = L4_2
    L13_2 = L13_2(L14_2, L15_2)
    L13_2 = L13_2 ^ 0.5
    L14_2 = L2_1
    if L13_2 < L14_2 then
      L15_2 = A0_2
      L14_2 = A0_2.do_damage
      L16_2 = L12_2
      L17_2 = L6_2
      L14_2(L15_2, L16_2, L17_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroJackVlad_sp3
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HolyCross
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.apply_start_change
L12_1 = L4_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.to_damage
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.to_damage = L10_1
L9_1 = relic
L9_1.cast_after_death = true
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "activate"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
