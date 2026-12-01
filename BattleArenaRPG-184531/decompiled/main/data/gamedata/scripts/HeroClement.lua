local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroClement_sp1_goal"
L1_1.sp2_goal = "HeroClement_sp2_goal"
L1_1.atk_goal = "HeroClement_atk_goal"
L0_1.HeroClement = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroClement_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroClement_epic_1_sp2_goal"
L1_1.atk_goal = "HeroClement_epic_1_atk_goal"
L0_1.HeroClement_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroClement_epic_2_sp1_goal"
L1_1.sp2_goal = "HeroClement_epic_1_sp2_goal"
L1_1.atk_goal = "HeroClement_epic_2_atk_goal"
L0_1.HeroClement_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroClement_epic_3_sp1_goal"
L1_1.sp2_goal = "HeroClement_epic_3_sp2_goal"
L1_1.atk_goal = "HeroClement_epic_2_atk_goal"
L0_1.HeroClement_epic_3 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroClement_epic_4_sp1_goal"
L1_1.sp2_goal = "HeroClement_sp2_goal"
L1_1.atk_goal = "HeroClement_epic_2_atk_goal"
L0_1.HeroClement_epic_4 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroClement_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroClement_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = {}
  A1_2.thrown_units = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.delegate
  if L5_2 then
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L7_2 = A1_2.unit
    L7_2 = L7_2.def
    L7_2 = L7_2.skelet
    L7_2 = L0_1[L7_2]
    L7_2 = L7_2.sp1_goal
    L6_2 = L6_2[L7_2]
    L5_2.def = L6_2
    L6_2 = A2_2.position
    L5_2.origin = L6_2
    L6_2 = A1_2.unit
    L6_2 = L6_2.battle
    L6_2 = L6_2.delegate
    L7_2 = L6_2
    L6_2 = L6_2.add_effect
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = A1_2.thrown_units
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.thrown_units
  if L4_2 then
    L4_2 = A1_2.thrown_units
    L4_2 = L4_2[1]
    if L4_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L4_2 = A1_2.thrown_units
  L4_2 = #L4_2
  L5_2 = L4_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2.thrown_units
    L9_2 = L9_2[L8_2]
    L10_2 = L9_2.knock_up_time
    if L10_2 <= 0 then
      L10_2 = Defs
      L10_2 = L10_2.buffs
      L10_2 = L10_2.by_id
      L11_2 = A1_2.def
      L11_2 = L11_2.script_args
      L11_2 = L11_2[1]
      L10_2 = L10_2[L11_2]
      if L10_2 then
        L12_2 = L9_2
        L11_2 = L9_2.is_alive
        L11_2 = L11_2(L12_2)
        if L11_2 then
          L11_2 = Buff
          L11_2 = L11_2.create
          L12_2 = L10_2
          L13_2 = L9_2
          L14_2 = A1_2.unit
          L11_2 = L11_2(L12_2, L13_2, L14_2)
          L13_2 = L9_2
          L12_2 = L9_2.add_buff
          L14_2 = L11_2
          L15_2 = A1_2.unit
          L12_2(L13_2, L14_2, L15_2)
        end
      end
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = A1_2.thrown_units
      L13_2 = L8_2
      L11_2(L12_2, L13_2)
      L11_2 = A1_2.unit
      L11_2 = L11_2.skills
      L11_2 = L11_2.HeroClement_pasv2
      if L11_2 then
        L12_2 = common
        L12_2 = L12_2.wraptable
        L13_2 = L11_2.buff_def
        L14_2 = {}
        L15_2 = L11_2.def
        L15_2 = L15_2.script_args
        L15_2 = L15_2[1]
        L14_2.time = L15_2
        L14_2.effect_name = "HeroExorcist_smoke"
        L15_2 = Defs
        L15_2 = L15_2.effects
        L15_2 = L15_2.by_name
        L15_2 = L15_2.HeroExorcist_smoke
        L14_2.effect = L15_2
        L12_2 = L12_2(L13_2, L14_2)
        L10_2 = L12_2
        L12_2 = Buff
        L12_2 = L12_2.create
        L13_2 = L10_2
        L14_2 = L9_2
        L15_2 = A1_2.unit
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L14_2 = L9_2
        L13_2 = L9_2.add_buff
        L15_2 = L12_2
        L16_2 = A1_2.unit
        L13_2(L14_2, L15_2, L16_2)
      end
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L7_2 = A1_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L7_2 = L7_2 * 0.01
      L8_2 = math
      L8_2 = L8_2.abs
      L9_2 = A2_2.orig_attribs
      L9_2 = L9_2.MAGIC_RESISTANCE
      L8_2 = L8_2(L9_2)
      L8_2 = L8_2 * L7_2
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L10_2 = A1_2.def
      L10_2 = L10_2.script_args
      L10_2 = L10_2[2]
      L9_2 = L9_2[L10_2]
      L10_2 = common
      L10_2 = L10_2.wraptable
      L11_2 = L9_2
      L12_2 = {}
      L13_2 = -L8_2
      L12_2.MAGIC_RESISTANCE = L13_2
      L12_2.time = 999
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L10_2
      L13_2 = A2_2
      L14_2 = L6_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = A2_2
      L12_2 = A2_2.add_buff
      L14_2 = L11_2
      L15_2 = L6_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      if L12_2 then
        L12_2 = common
        L12_2 = L12_2.wraptable
        L13_2 = L9_2
        L14_2 = {}
        L14_2.MAGIC_RESISTANCE = L8_2
        L14_2.time = 999
        L12_2 = L12_2(L13_2, L14_2)
        L10_2 = L12_2
        L12_2 = Buff
        L12_2 = L12_2.create
        L13_2 = L10_2
        L14_2 = L6_2
        L15_2 = L6_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L11_2 = L12_2
        L13_2 = L6_2
        L12_2 = L6_2.add_buff
        L14_2 = L11_2
        L15_2 = L6_2
        L12_2(L13_2, L14_2, L15_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L7_2 = L4_2
  L6_2 = L4_2.get_affected_camp
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L7_2 = common
  L7_2 = L7_2.filter
  L8_2 = L6_2
  
  function L9_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L4_2
    if A0_3 ~= L1_3 then
      L1_3 = A0_3.buff_effects
      L1_3 = L1_3.untargetable
      if not L1_3 then
        goto lbl_10
      end
    end
    L1_3 = false
    do return L1_3 end
    ::lbl_10::
    L1_3 = Engine
    L1_3 = L1_3.calc_distance_linear
    L2_3 = A0_3.position
    L3_3 = L4_2.position
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = A1_2.def
    L2_3 = L2_3.aoe_radius
    L2_3 = L1_3 <= L2_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L4_2.battle
  L7_2 = L7_2.rand
  L8_2 = #L6_2
  L8_2 = L8_2 - L5_2
  L9_2 = 1
  L10_2 = L8_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L7_2
    L13_2 = L7_2.random
    L15_2 = 1
    L16_2 = #L6_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.remove
    L15_2 = L6_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = ipairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = A1_2
    L14_2 = A1_2.take_effect_on
    L16_2 = L13_2
    L17_2 = L4_2
    L14_2(L15_2, L16_2, L17_2)
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[2]
      L6_2 = L6_2 * 0.01
      L8_2 = A2_2
      L7_2 = A2_2.add_max_hp_change
      L9_2 = -L6_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroClement_pasv
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroClement_pasv2
  L7_2 = L6_2.def
  L7_2 = L7_2.base_value
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.reset
L16_1 = L1_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroClement_atk
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L0_1[L17_1]
  L17_1 = L17_1.atk_goal
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroClement_ult
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L0_1[L18_1]
  L18_1 = L18_1.sp1_goal
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.start
  L17_1 = L2_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.start = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_on
  L17_1 = L3_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_on = L15_1
  L15_1 = override_method
  L16_1 = L14_1.finish
  L17_1 = L4_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.finish = L15_1
  L15_1 = override_method
  L16_1 = L14_1.update
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.update = L15_1
  L15_1 = override_method
  L16_1 = L14_1.calc_events_multiplier
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_events_multiplier = L15_1
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = L14_1.def
  L17_1 = L17_1.script_args
  L17_1 = L17_1[1]
  L15_1(L16_1, L17_1)
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroClement_atk2
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L0_1[L19_1]
  L19_1 = L19_1.sp2_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = L15_1.def
  L18_1 = L18_1.script_args
  L18_1 = L18_1[2]
  L16_1(L17_1, L18_1)
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroClement_atk3
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroClement_pasv
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroClement_atk
if L17_1 and L18_1 then
  L19_1 = override_method
  L20_1 = L17_1.calc_events_multiplier
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L17_1.calc_events_multiplier = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroClement_pasv2
if L19_1 then
  L20_1 = override_method
  L21_1 = L14_1.power
  L22_1 = L12_1
  L20_1 = L20_1(L21_1, L22_1)
  L14_1.power = L20_1
  L21_1 = L14_1
  L20_1 = L14_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L22_1 = L22_1.HeroExorcist_smoke
  L20_1(L21_1, L22_1)
end
