local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 3

function L1_1(A0_2, A1_2)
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

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L1_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroLordDemon_epic_3_Sp3_Ring
  L5_2.def = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.triggered_effect_134 = L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.triggered_effect_134
  if L2_2 then
    L2_2 = A1_2.triggered_effect_134
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    A1_2.triggered_effect_134 = nil
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = #L3_2
  if L4_2 == 0 then
    return
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.def
    L10_2 = L10_2.role
    L11_2 = Constants
    L11_2 = L11_2.unit_role
    L11_2 = L11_2.killer
    if L10_2 == L11_2 then
      L10_2 = #L4_2
      L11_2 = L0_1
      if L10_2 == L11_2 then
        break
      end
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = #L4_2
  L6_2 = L0_1
  if L5_2 < L6_2 then
    L5_2 = ipairs
    L6_2 = L3_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = #L4_2
      L11_2 = L0_1
      if L10_2 == L11_2 then
        break
      end
      L10_2 = L9_2.def
      L10_2 = L10_2.role
      L11_2 = Constants
      L11_2 = L11_2.unit_role
      L11_2 = L11_2.killer
      if L10_2 ~= L11_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = assert
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L7_2.not_need_mod = true
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L5_2
    L13_2 = L10_2
    L14_2 = L2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L5_2.time
    L11_2.timer = L12_2
    L12_2 = override_method
    L13_2 = L11_2.on_added
    L14_2 = L3_1
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.on_added = L12_2
    L12_2 = override_method
    L13_2 = L11_2.on_removed
    L14_2 = L4_1
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.on_removed = L12_2
    L13_2 = L10_2
    L12_2 = L10_2.add_buff
    L14_2 = L11_2
    L15_2 = L2_2
    L12_2(L13_2, L14_2, L15_2)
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
    L15_2 = L10_2
    L16_2 = L12_2
    L13_2(L14_2, L15_2, L16_2)
  end
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroExorcist_smoke
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroLordDemon_epic_3_Sp3_Ring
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
L10_1 = L2_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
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
