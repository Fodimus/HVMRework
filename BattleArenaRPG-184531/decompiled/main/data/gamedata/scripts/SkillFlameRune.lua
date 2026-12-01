local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 5
L1_1 = 291

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.target_affected
  if L1_2 then
    L2_2 = ipairs
    L3_2 = L1_2
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = ipairs
      L8_2 = L6_2.SkillFlameRune_valid
      if not L8_2 then
        L8_2 = {}
      end
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        if L11_2 == A0_2 then
          L12_2 = table
          L12_2 = L12_2.remove
          L13_2 = L6_2.SkillFlameRune_valid
          L14_2 = L10_2
          L12_2(L13_2, L14_2)
        end
      end
      L7_2 = L6_2.SkillFlameRune_valid
      L7_2 = #L7_2
      if L7_2 == 0 then
        L6_2.SkillFlameRune_valid = nil
      end
    end
    A0_2.target_affected = nil
  end
  A0_2.disabled = true
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.SkillFlameRune_valid
  if L3_2 then
    L3_2 = A1_2.SkillFlameRune_valid
    L4_2 = A1_2.SkillFlameRune_valid
    L4_2 = #L4_2
    L3_2 = L3_2[L4_2]
    L4_2 = L3_2.active_in_battle
    if not L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.activate
      L4_2(L5_2)
    end
    L4_2 = L3_2.trigger_counter
    L4_2 = L4_2 + 1
    L3_2.trigger_counter = L4_2
    L4_2 = L3_2.trigger_counter
    L5_2 = L0_1
    if L4_2 >= L5_2 then
      L4_2 = L2_1
      L5_2 = L3_2
      L4_2(L5_2)
    end
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L3_2.triggered_units_list
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    L4_2 = A1_2.buff_effects
    L4_2 = L4_2.uncontrollable
    if L4_2 then
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      return L4_2(L5_2, L6_2)
    else
      L4_2 = true
      return L4_2
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.triggered_units_list
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.triggered_units_list
    L3_2 = L3_2[1]
    if L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = ipairs
        L4_2 = relic
        L4_2 = L4_2.triggered_units_list
        if not L4_2 then
          L4_2 = {}
        end
        L3_2, L4_2, L5_2 = L3_2(L4_2)
        for L6_2, L7_2 in L3_2, L4_2, L5_2 do
          L8_2 = {}
          L9_2 = Constants
          L9_2 = L9_2.damage_type
          L9_2 = L9_2.holy
          L8_2.damage_type = L9_2
          L8_2.field = "hp"
          L8_2.source = A1_2
          L9_2 = relic
          L10_2 = L9_2
          L9_2 = L9_2.get_arg0
          L9_2 = L9_2(L10_2)
          L8_2.amount = L9_2
          L9_2 = relic
          L10_2 = L9_2
          L9_2 = L9_2.do_damage
          L11_2 = L7_2
          L12_2 = L8_2
          L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
          if L9_2 then
            L11_2 = Defs
            L11_2 = L11_2.buffs
            L11_2 = L11_2.by_id
            L12_2 = L1_1
            L11_2 = L11_2[L12_2]
            L12_2 = Buff
            L12_2 = L12_2.create
            L13_2 = L11_2
            L14_2 = L7_2
            L15_2 = A1_2
            L12_2 = L12_2(L13_2, L14_2, L15_2)
            L14_2 = L7_2
            L13_2 = L7_2.add_buff
            L15_2 = L12_2
            L16_2 = A1_2
            L13_2(L14_2, L15_2, L16_2)
            L14_2 = L7_2
            L13_2 = L7_2.add_effect
            L15_2 = {}
            L16_2 = Defs
            L16_2 = L16_2.effects
            L16_2 = L16_2.by_name
            L16_2 = L16_2.AccFang_fire_explosion
            L15_2.def = L16_2
            L15_2.external = true
            L13_2(L14_2, L15_2)
          end
        end
        L3_2 = relic
        L4_2 = {}
        L3_2.triggered_units_list = L4_2
      end
    end
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L2_1
  L5_2 = relic
  L4_2(L5_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  if A2_2 then
    L3_2 = L2_1
    L4_2 = A1_2
    L3_2(L4_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.disabled
  if L2_2 then
    return
  end
  L2_2 = A1_2.unit
  L3_2 = A1_2.relic_setup
  if not L3_2 then
    L3_2 = {}
    A1_2.target_affected = L3_2
    L3_2 = override_method
    L4_2 = L2_2.do_die
    L5_2 = L5_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_die = L3_2
    A1_2.relic_setup = true
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L9_2 = L9_2.unit_type
    L10_2 = Constants
    L10_2 = L10_2.unit_type
    L10_2 = L10_2.hero
    if L9_2 == L10_2 then
      L9_2 = L8_2.config
      L9_2 = L9_2.is_summoned
      if not L9_2 then
        L9_2 = override_method
        L10_2 = L8_2.is_ult_interrupted
        L11_2 = L3_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.is_ult_interrupted = L9_2
        L9_2 = L8_2.SkillFlameRune_valid
        if not L9_2 then
          L9_2 = {}
          L8_2.SkillFlameRune_valid = L9_2
        end
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L8_2.SkillFlameRune_valid
        L11_2 = A1_2
        L9_2(L10_2, L11_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A1_2.target_affected
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = {}
  A1_2.triggered_units_list = L2_2
  A1_2.trigger_counter = 0
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
end

function L9_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.AccFang_fire_explosion
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.apply_start_change
L13_1 = L8_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.deactivate
L13_1 = L6_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.deactivate = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.reset
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.reset = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
