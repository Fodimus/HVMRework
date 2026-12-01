local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.self_camp
  L4_2 = -L4_2
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_boss = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L1_2.self_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = assert
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L7_2.name = "SkillBattleFamiliar_stun"
  L8_2 = A0_2.def
  L8_2 = L8_2.skill
  L8_2 = L8_2.script_args
  L8_2 = L8_2[3]
  L7_2.time = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 1
  L7_2 = L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_random_target
    L12_2 = L2_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      break
    end
    L12_2 = table
    L12_2 = L12_2.remove
    L13_2 = L2_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = Buff
    L12_2 = L12_2.create
    L13_2 = L5_2
    L14_2 = L10_2
    L15_2 = L1_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L14_2 = A0_2
    L13_2 = A0_2.apply_buff
    L15_2 = L10_2
    L16_2 = L12_2
    L13_2(L14_2, L15_2, L16_2)
    L14_2 = L10_2
    L13_2 = L10_2.add_effect
    L15_2 = {}
    L16_2 = Defs
    L16_2 = L16_2.effects
    L16_2 = L16_2.by_name
    L16_2 = L16_2.HeroMadam_epic_7_sp3_shield
    L15_2.def = L16_2
    L15_2.external = true
    L15_2.loop_off = true
    L13_2(L14_2, L15_2)
  end
  L6_2 = 1
  L7_2 = L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_random_target
    L12_2 = L3_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      break
    end
    L12_2 = table
    L12_2 = L12_2.remove
    L13_2 = L3_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L13_2 = A0_2
    L12_2 = A0_2.do_heal
    L14_2 = L10_2
    L15_2 = L1_2.attribs
    L15_2 = L15_2.MP
    L17_2 = A0_2
    L16_2 = A0_2.get_arg0
    L16_2 = L16_2(L17_2)
    L15_2 = L15_2 * L16_2
    L15_2 = L15_2 / 100
    L16_2 = "mp"
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L13_2 = A0_2
    L12_2 = A0_2.do_heal
    L14_2 = L10_2
    L15_2 = L1_2.attribs
    L15_2 = L15_2.HP
    L17_2 = A0_2
    L16_2 = A0_2.get_arg0
    L16_2 = L16_2(L17_2)
    L15_2 = L15_2 * L16_2
    L15_2 = L15_2 / 100
    L16_2 = "hp"
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L13_2 = L10_2
    L12_2 = L10_2.add_effect
    L14_2 = {}
    L15_2 = Defs
    L15_2 = L15_2.effects
    L15_2 = L15_2.by_name
    L15_2 = L15_2.HeroMadam_epic_7_sp3_shield
    L14_2.def = L15_2
    L14_2.external = true
    L14_2.loop_off = true
    L12_2(L13_2, L14_2)
  end
end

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
  L5_2 = A1_2.tick_time
  if L5_2 then
    L5_2 = A1_2.tick_time
    L5_2 = L5_2 + A2_2
    A1_2.tick_time = L5_2
    L5_2 = A1_2.tick_time
    L6_2 = A1_2.def
    L6_2 = L6_2.skill
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    if L5_2 >= L6_2 then
      L5_2 = A1_2.unit
      L6_2 = L5_2
      L5_2 = L5_2.is_alive
      L5_2 = L5_2(L6_2)
      if not L5_2 then
        A1_2.update_all_time = false
        return
      else
        L5_2 = L0_1
        L6_2 = A1_2
        L5_2(L6_2)
      end
      L5_2 = A1_2.tick_time
      L6_2 = A1_2.def
      L6_2 = L6_2.skill
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L5_2 = L5_2 - L6_2
      A1_2.tick_time = L5_2
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.tick_time = 0
  L2_2 = L0_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroMadam_epic_7_sp3_shield
  L3_2(L4_2, L5_2)
end

L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.update
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
L4_1 = relic
L4_1.update_all_time = true
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "apply"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
