local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  if A2_2 then
    L5_2 = L4_2.opp_camp
    L6_2 = A2_2.self_camp
    if L5_2 ~= L6_2 then
      L5_2 = A1_2.def
      L5_2 = L5_2.script_args
      L5_2 = L5_2[1]
      L6_2 = Defs
      L6_2 = L6_2.effects
      L6_2 = L6_2.by_name
      L6_2 = L6_2.heal_plus
      L8_2 = A2_2
      L7_2 = A2_2.take_heal
      L9_2 = L5_2
      L10_2 = "hp"
      L11_2 = A1_2.unit
      L7_2(L8_2, L9_2, L10_2, L11_2)
      L8_2 = A2_2
      L7_2 = A2_2.add_effect
      L9_2 = {}
      L9_2.def = L6_2
      L7_2(L8_2, L9_2)
  end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  return L2_2
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 1
  L2_2 = A0_2[1]
  L2_2 = L2_2.hp
  L3_2 = A0_2[1]
  L3_2 = L3_2.attribs
  L3_2 = L3_2.HP
  L2_2 = L2_2 / L3_2
  L3_2 = 2
  L4_2 = #A0_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L7_2 = L7_2.hp
    L8_2 = A0_2[L6_2]
    L8_2 = L8_2.attribs
    L8_2 = L8_2.HP
    L7_2 = L7_2 / L8_2
    if L2_2 > L7_2 then
      L2_2 = L7_2
      L1_2 = L6_2
    end
  end
  return L1_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.get_manual_skill_select_type
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_manual_range
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2.position
  L7_2 = math
  L7_2 = L7_2.huge
  L8_2 = {}
  L9_2 = A1_2.def
  L9_2 = L9_2.target_type
  L10_2 = {}
  L11_2 = L3_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.get_heroes_list
  L11_2 = L11_2(L12_2)
  L12_2 = ipairs
  L13_2 = L11_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    if L16_2 ~= L3_2 then
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L10_2
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
    end
  end
  L12_2 = L3_2.buff_effects
  L12_2 = L12_2.enchanted
  L13_2 = L3_2.direction
  L14_2 = ipairs
  L15_2 = L10_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L18_2.buff_effects
    L19_2 = L19_2.untargetable
    if L19_2 then
    else
      L20_2 = L18_2
      L19_2 = L18_2.is_alive
      L19_2 = L19_2(L20_2)
      if not L19_2 then
      else
        L19_2 = Engine
        L19_2 = L19_2.calc_distance_linear
        L20_2 = L18_2.position
        L21_2 = L6_2
        L19_2 = L19_2(L20_2, L21_2)
        L20_2 = A1_2.min_range
        if L19_2 >= L20_2 and L5_2 >= L19_2 then
          L20_2 = Engine
          L20_2 = L20_2.calc_distance_linear
          L21_2 = L18_2.position
          L22_2 = A2_2
          L20_2 = L20_2(L21_2, L22_2)
          if L7_2 > L20_2 then
            L7_2 = L20_2
            L8_2[1] = L18_2
          end
        end
      end
    end
  end
  return L8_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.manual_target
  L3_2 = L4_2 or L3_2
  if not L4_2 then
  end
  L4_2 = A1_2.unit
  if L3_2 == L4_2 then
    L4_2 = {}
    L5_2 = A1_2.unit
    L5_2 = L5_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.get_heroes_list
    L5_2 = L5_2(L6_2)
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = A1_2.unit
      if L10_2 ~= L11_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L4_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
    L6_2 = #L4_2
    if L6_2 == 0 then
      L6_2 = nil
      return L6_2
    end
    L6_2 = L2_1
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L3_2 = L4_2[L6_2]
    A1_2.target = L3_2
  end
  return L3_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroArthas_atk4
  if L2_2 then
    L3_2 = A1_2.timer
    if L3_2 < 0 then
      L3_2 = L2_2.count
      if not L3_2 then
        L3_2 = 0
      end
      L3_2 = L3_2 + 1
      L2_2.count = L3_2
      L3_2 = L2_2.count
      L4_2 = L2_2.max_count
      L4_2 = L4_2 + 1
      if L3_2 < L4_2 then
        L4_2 = L2_2
        L3_2 = L2_2.take_effect_on
        L5_2 = A1_2.unit
        L6_2 = A1_2.unit
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A2_2 - L5_2
  if 0 < L6_2 then
    L8_2 = L4_2
    L7_2 = L4_2.take_heal
    L9_2 = L6_2
    L10_2 = "hp"
    L11_2 = L4_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = L4_2
    L7_2 = L4_2.add_effect
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.heal_plus
    L9_2.def = L10_2
    L7_2(L8_2, L9_2)
  end
  return L5_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = 358
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L6_2]
    L10_2 = {}
    L10_2.shield_value = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = L4_2
    L12_2 = L4_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = L4_2
    L10_2 = L4_2.add_buff
    L12_2 = L9_2
    L13_2 = L4_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = override_method
    L11_2 = L9_2.on_removed
    L12_2 = L5_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_removed = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_damaged
    L12_2 = L6_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_damaged = L10_2
  else
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.attack_counter
  L4_2 = L4_2 + 1
  A1_2.attack_counter = L4_2
  L4_2 = {}
  L6_2 = A1_2
  L5_2 = A1_2.select_force_target
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = A1_2
    L6_2 = A1_2.take_effect_on
    L8_2 = L5_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L4_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.attribs
    L2_3 = L2_3.INTELLIGENCE
    L3_3 = A1_3.attribs
    L3_3 = L3_3.INTELLIGENCE
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = #L4_2
  if L6_2 == 0 then
    return
  end
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = #L4_2
  if L6_2 > L7_2 then
    L6_2 = #L4_2
  end
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = A1_2
    L11_2 = A1_2.take_effect_on
    L13_2 = L4_2[L10_2]
    L14_2 = A1_2.unit
    L11_2(L12_2, L13_2, L14_2)
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroArthas_atk5
    L8_2 = L6_2
    L7_2 = L6_2.take_effect_on
    L9_2 = A2_2
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroArthas_ult
L13_1 = L11_1
L12_1 = L11_1.register_additional_effect
L14_1 = Defs
L14_1 = L14_1.effects
L14_1 = L14_1.by_name
L14_1 = L14_1.heal_plus
L12_1(L13_1, L14_1)
L12_1 = override_method
L13_1 = L11_1.create_projectile
L14_1 = L1_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.create_projectile = L12_1
L12_1 = override_method
L13_1 = L11_1.take_effect_on
L14_1 = L0_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.take_effect_on = L12_1
L12_1 = override_method
L13_1 = L11_1.select_target
L14_1 = L4_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.select_target = L12_1
L12_1 = override_method
L13_1 = L11_1.select_manual_target
L14_1 = L3_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.select_manual_target = L12_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroArthas_atk2
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_buff
  L15_1 = 358
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
  L13_1 = override_method
  L14_1 = L12_1.calc_events_multiplier
  L15_1 = L8_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_events_multiplier = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroArthas_atk3
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroArthas_atk4
if L14_1 then
  L15_1 = L14_1.def
  L15_1 = L15_1.script_args
  L15_1 = L15_1[1]
  if not L15_1 then
    L15_1 = 1
  end
  L14_1.max_count = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroArthas_atk5
if L15_1 then
  L16_1 = hero
  L16_1 = L16_1.skills
  L16_1 = L16_1.HeroArthas_atk
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
end
