local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L3_2 = {}
  L4_2 = Defs
  L4_2 = L4_2.effects
  L4_2 = L4_2.by_name
  L4_2 = L4_2.HeroFrozenHeart_epic_5_Sp1_Field
  L3_2.def = L4_2
  L4_2 = {}
  L5_2 = L2_2.stage_rect
  L5_2 = L5_2.maxX
  L5_2 = L5_2 * 0.5
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.origin = L4_2
  L4_2 = {}
  L5_2 = 2
  L6_2 = 2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.scale = L4_2
  L3_2.z = -1
  L4_2 = L2_2.delegate
  if L4_2 then
    L4_2 = L2_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L1_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.damage_type
  L6_2 = L6_2.holy
  L5_2.damage_type = L6_2
  L5_2.field = "hp"
  L5_2.source = L1_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.amount = L6_2
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.do_damage
    L13_2 = L10_2
    L14_2 = L5_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L11_2 = common
      L11_2 = L11_2.wraptable
      L12_2 = assert
      L13_2 = Defs
      L13_2 = L13_2.buffs
      L13_2 = L13_2.by_id
      L14_2 = A0_2.def
      L14_2 = L14_2.skill
      L14_2 = L14_2.script_args
      L14_2 = L14_2[1]
      L13_2 = L13_2[L14_2]
      L12_2 = L12_2(L13_2)
      L13_2 = {}
      L14_2 = A0_2.def
      L14_2 = L14_2.skill
      L14_2 = L14_2.script_args
      L14_2 = L14_2[2]
      L13_2.time = L14_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = Buff
      L12_2 = L12_2.create
      L13_2 = L11_2
      L14_2 = L10_2
      L15_2 = L1_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L14_2 = L10_2
      L13_2 = L10_2.add_buff
      L15_2 = L12_2
      L16_2 = L1_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L8_2 = {}
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.shield_value = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L1_2
  L10_2 = L1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L1_2
  L8_2 = L1_2.add_buff
  L10_2 = L7_2
  L11_2 = L1_2
  L8_2(L9_2, L10_2, L11_2)
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_cast
  if L3_2 then
    L3_2 = A1_2.need_cast
    if 0 < L3_2 then
      L3_2 = L0_1
      L4_2 = A1_2
      L3_2(L4_2)
      L3_2 = A1_2.need_cast
      L3_2 = L3_2 - 1
      A1_2.need_cast = L3_2
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.self_camp
  L4_2 = A2_2.def
  L4_2 = L4_2.unit_type
  L5_2 = Constants
  L5_2 = L5_2.unit_type
  L5_2 = L5_2.hero
  L4_2 = A2_2.config
  L4_2 = L4_2.is_summoned
  L4_2 = L4_2 == L5_2 and L4_2
  if L4_2 then
    L5_2 = A1_2.active_in_battle
    if L5_2 then
      L5_2 = A1_2.need_cast
      L5_2 = L5_2 + 1
      A1_2.need_cast = L5_2
    end
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
      L5_2 = A1_2.active_in_battle
      if L5_2 then
        A1_2.update_all_time = true
        A1_2.need_cast = 0
      end
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L0_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroFrozenHeart_epic_5_Sp1_Field
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.spin_shields_blue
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
L7_1 = L7_1.on_unit_die
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_unit_die = L6_1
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
