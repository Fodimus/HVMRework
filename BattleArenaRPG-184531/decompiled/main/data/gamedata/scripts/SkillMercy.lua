local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.walk_velocity = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_hp
  L4_2 = A0_2.attribs
  L4_2 = L4_2.HP
  L2_2(L3_2, L4_2)
  A0_2.mp = 0
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L3_2 = A0_2
  L2_2 = A0_2.remove_all_buffs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_revival_defend_buff
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.birth
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_summon
  L4_2 = "Idle"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_info_popup
  L4_2 = {}
  L4_2.field = "cure"
  L4_2.key = "battle.popup.resurrection"
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = Defs
  L3_2 = L3_2.effects
  L3_2 = L3_2.by_name
  L3_2 = L3_2.HeroBrat_sp1_area
  L2_2.def = L3_2
  L2_2.external = true
  L4_2 = A0_2
  L3_2 = A0_2.add_effect
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = A1_2.SkillMercy_valid
  if L4_2 then
    L4_2 = A1_2.SkillMercy_valid
    L5_2 = A1_2.SkillMercy_valid
    L5_2 = #L5_2
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2.unit
    L6_2 = L4_2.active_in_battle
    if not L6_2 then
      L7_2 = L4_2
      L6_2 = L4_2.activate
      L6_2(L7_2)
    end
    L6_2 = L4_2.active_in_battle
    if not L6_2 then
      L6_2 = A0_2
      L7_2 = A1_2
      L8_2 = A2_2
      L9_2 = A3_2
      L6_2(L7_2, L8_2, L9_2)
      return
    end
    L6_2 = L0_1
    L7_2 = A1_2
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
    L6_2 = L5_2.relic_activation
    L6_2 = L6_2[L4_2]
    if not L6_2 then
      L6_2 = 0
    end
    L6_2 = L6_2 - 1
    L7_2 = L5_2.relic_activation
    L7_2[L4_2] = L6_2
    if L6_2 <= 0 then
      L7_2 = L4_2.ally_affected
      L8_2 = ipairs
      L9_2 = L7_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        if L12_2 ~= L5_2 then
          L13_2 = L12_2.SkillMercy_valid
          if L13_2 then
            L13_2 = ipairs
            L14_2 = L12_2.SkillMercy_valid
            L13_2, L14_2, L15_2 = L13_2(L14_2)
            for L16_2, L17_2 in L13_2, L14_2, L15_2 do
              if L17_2 == L4_2 then
                L18_2 = table
                L18_2 = L18_2.remove
                L19_2 = L12_2.SkillMercy_valid
                L20_2 = L16_2
                L18_2(L19_2, L20_2)
                L18_2 = L12_2.SkillMercy_valid
                L18_2 = #L18_2
                if L18_2 == 0 then
                  L12_2.SkillMercy_valid = nil
                end
              end
            end
          end
        end
      end
    end
    L7_2 = {}
    L8_2 = Constants
    L8_2 = L8_2.damage_type
    L8_2 = L8_2.holy
    L7_2.damage_type = L8_2
    L7_2.field = "hp"
    L7_2.source = L5_2
    L8_2 = L5_2.attribs
    L8_2 = L8_2.HP
    L10_2 = L4_2
    L9_2 = L4_2.get_arg0
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2 * L9_2
    L8_2 = L8_2 * 0.01
    L7_2.amount = L8_2
    L9_2 = L4_2
    L8_2 = L4_2.do_damage
    L10_2 = L5_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
    return
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = relic
  L4_2 = L4_2.ally_affected
  if L4_2 then
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      if L9_2 ~= A1_2 then
        L10_2 = L9_2.SkillMercy_valid
        if L10_2 then
          L10_2 = ipairs
          L11_2 = L9_2.SkillMercy_valid
          L10_2, L11_2, L12_2 = L10_2(L11_2)
          for L13_2, L14_2 in L10_2, L11_2, L12_2 do
            L15_2 = L14_2.unit
            if L15_2 == A1_2 then
              L15_2 = table
              L15_2 = L15_2.remove
              L16_2 = L9_2.SkillMercy_valid
              L17_2 = L13_2
              L15_2(L16_2, L17_2)
            end
          end
          L10_2 = L9_2.SkillMercy_valid
          L10_2 = #L10_2
          if L10_2 == 0 then
            L9_2.SkillMercy_valid = nil
          end
        end
      end
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.relic_setup
  if L2_2 then
    return
  end
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.self_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.relic_activation
  if not L4_2 then
    L4_2 = {}
    L2_2.relic_activation = L4_2
  end
  L4_2 = L2_2.relic_activation
  L4_2[A1_2] = 3
  L4_2 = {}
  A1_2.ally_affected = L4_2
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if L8_2 ~= L2_2 then
      L9_2 = override_method
      L10_2 = L8_2.do_die
      L11_2 = L1_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.do_die = L9_2
      L9_2 = L8_2.SkillMercy_valid
      if not L9_2 then
        L9_2 = {}
        L8_2.SkillMercy_valid = L9_2
      end
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L8_2.SkillMercy_valid
      L11_2 = A1_2
      L9_2(L10_2, L11_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A1_2.ally_affected
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = override_method
  L5_2 = L2_2.do_die
  L6_2 = L2_1
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.do_die = L4_2
  A1_2.relic_setup = true
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBrat_sp1_area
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
L7_1 = L7_1.reset
L8_1 = L3_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.reset = L6_1
L5_1 = relic
L5_1.update_all_time = true
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L6_1[1] = L7_1
L5_1.stages = L6_1
