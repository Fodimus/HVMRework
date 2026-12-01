local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  if A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_apply_icon
    L3_2(L4_2)
  end
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L3_2[3]
  L6_2 = L6_2[L7_2]
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = L3_2[1]
  L6_2.time = L7_2
  L7_2 = L3_2[4]
  L7_2 = -L7_2
  L6_2.MAGIC_SPEEDER = L7_2
  L7_2 = L3_2[4]
  L7_2 = -L7_2
  L6_2.HASTEV = L7_2
  L6_2.effect_name = "HeroMadam_epic_3_sp1_goal"
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.HeroMadam_epic_3_sp1_goal
  L6_2.effect = L7_2
  L6_2.name = "SkillVampireBoots_slow"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.search_camp_targets
  L7_2 = L2_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L8_2.is_summoned = true
  L8_2.is_boss = true
  L9_2 = Constants
  L9_2 = L9_2.unit_type
  L9_2 = L9_2.hero
  L8_2.unit_type = L9_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L4_2
    L13_2 = L10_2
    L14_2 = L2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L13_2 = A0_2
    L12_2 = A0_2.apply_buff
    L14_2 = L10_2
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
  end
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = assert
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L9_2 = L3_2[2]
  L8_2 = L8_2[L9_2]
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = L3_2[1]
  L8_2.time = L9_2
  L8_2.effect_name = "HeroMadam_epic_3_sp3_shield"
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.HeroMadam_epic_3_sp3_shield
  L8_2.effect = L9_2
  L8_2.name = "SkillVampireBoots_uncontrol"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.search_camp_targets
  L9_2 = L2_2.self_camp
  L10_2 = {}
  L10_2.enchanted = true
  L10_2.is_summoned = true
  L10_2.is_boss = true
  L11_2 = Constants
  L11_2 = L11_2.unit_type
  L11_2 = L11_2.hero
  L10_2.unit_type = L11_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = Buff
    L13_2 = L13_2.create
    L14_2 = L6_2
    L15_2 = L12_2
    L16_2 = L2_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L15_2 = A0_2
    L14_2 = A0_2.apply_buff
    L16_2 = L12_2
    L17_2 = L13_2
    L14_2(L15_2, L16_2, L17_2)
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = relic
      L3_2 = L3_2.trigger_counter
      L4_2 = relic
      L5_2 = L4_2
      L4_2 = L4_2.get_arg0
      L4_2 = L4_2(L5_2)
      if not (L3_2 >= L4_2) then
        goto lbl_22
      end
    end
  end
  do return end
  ::lbl_22::
  L3_2 = relic
  L3_2 = L3_2.active_in_battle
  if not L3_2 then
    L3_2 = relic
    L4_2 = L3_2
    L3_2 = L3_2.activate
    L3_2(L4_2)
    L3_2 = relic
    L3_2 = L3_2.active_in_battle
    if L3_2 then
      L3_2 = relic
      L4_2 = relic
      L4_2 = L4_2.trigger_counter
      L4_2 = L4_2 + 1
      L3_2.trigger_counter = L4_2
    end
    return
  end
  L3_2 = relic
  L4_2 = relic
  L4_2 = L4_2.trigger_counter
  L4_2 = L4_2 + 1
  L3_2.trigger_counter = L4_2
  L3_2 = L0_1
  L4_2 = relic
  L5_2 = true
  L3_2(L4_2, L5_2)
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
      L6_2 = L1_1
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.finish = L4_2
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
  L5_2 = L5_2.HeroMadam_epic_3_sp3_shield
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMadam_epic_3_sp1_goal
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L5_1.trigger_counter = 0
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
