local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "model.battle.relic_chain"
L0_1 = L0_1(L1_1)
L1_1 = "animation_HeroElf_epic_5_sp3_lightning"
L2_1 = 0.75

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
  L5_2 = L2_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.check_alive_ally
      L5_2 = L5_2(L6_2)
      if 0 < L4_2 or L5_2 then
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.unit
  L4_2 = A0_2
  L3_2 = A0_2.search_all_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = 1
  L5_2 = 3
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_random_target
    L10_2 = L3_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      return
    end
    L10_2 = nil
    L11_2 = L2_2.delegate
    if L11_2 then
      L11_2 = L2_2.delegate
      L12_2 = L11_2
      L11_2 = L11_2.get_slot_pos
      L13_2 = "effects_centre"
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = L2_2
      L12_2 = L2_2.get_unit_scale
      L12_2 = L12_2(L13_2)
      L11_2 = L11_2 * L12_2
      L12_2 = L11_2.y
      L10_2 = -L12_2
    else
      L10_2 = 45
    end
    L11_2 = L0_1
    L12_2 = A0_2
    L13_2 = L8_2
    L14_2 = L8_2
    L15_2 = {}
    L15_2.time = 2
    L15_2.chain_gap = 0.7
    L15_2.chain_jumps = 1
    L15_2.jump_gap = 50
    L16_2 = L1_1
    L15_2.chain_effect = L16_2
    L16_2 = Defs
    L16_2 = L16_2.effects
    L16_2 = L16_2.by_name
    L16_2 = L16_2.HeroElf_sp3_explosion
    L15_2.impact_effect = L16_2
    L16_2 = {}
    L17_2 = {}
    L18_2 = 0
    L19_2 = 0
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L18_2 = L10_2
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L15_2.start_position = L16_2
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L12_2 = L2_2.battle
    L13_2 = L12_2
    L12_2 = L12_2.add_chain
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L13_2 = L11_2
    L12_2 = L11_2.start
    L12_2(L13_2)
    L12_2 = {}
    L13_2 = Constants
    L13_2 = L13_2.damage_type
    L13_2 = L13_2.holy
    L12_2.damage_type = L13_2
    L12_2.field = "hp"
    L12_2.source = L2_2
    L14_2 = A0_2
    L13_2 = A0_2.get_arg0
    L13_2 = L13_2(L14_2)
    L12_2.amount = L13_2
    L14_2 = A0_2
    L13_2 = A0_2.do_damage
    L15_2 = L8_2
    L16_2 = L12_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = {}
    L14_2 = Constants
    L14_2 = L14_2.damage_type
    L14_2 = L14_2.holy
    L13_2.damage_type = L14_2
    L13_2.field = "mp"
    L13_2.source = L2_2
    L14_2 = L8_2.mp
    L13_2.amount = L14_2
    L12_2 = L13_2
    L14_2 = A0_2
    L13_2 = A0_2.do_damage
    L15_2 = L8_2
    L16_2 = L12_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L3_2
    L15_2 = L9_2
    L13_2(L14_2, L15_2)
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = L1_1
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroElf_sp3_explosion
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.apply_start_change
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
L7_1 = relic
L7_1.cast_after_death = true
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
