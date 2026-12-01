local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = {}
L1_1 = {}
L1_1.sp3_goal = "HeroGideon_sp3_goal"
L0_1.HeroGideon = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroGideon_epic_1_sp3_goal"
L0_1.HeroGideon_epic_1 = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroGideon_epic_1_sp3_goal"
L0_1.HeroGideon_epic_2 = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroGideon_epic_3_sp3_goal"
L0_1.HeroGideon_epic_3 = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroGideon_heroic_1_sp3_goal"
L0_1.HeroGideon_heroic_1 = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroGideon_epic_1_sp3_goal"
L0_1.HeroGideon_epic_4 = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroGideon_sp3_goal"
L0_1.HeroGideon_heroic_2 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGideon_atk3
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.sp3_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGideon_pasv
  if L3_2 then
    L4_2 = A1_2.need_pasv_cast
    if L4_2 then
      L4_2 = A1_2.attribs
      L5_2 = L3_2.def
      L5_2 = L5_2.plus_attr
      L4_2 = L4_2[L5_2]
      if not L4_2 then
        L4_2 = 0
      end
      L5_2 = L3_2.def
      L5_2 = L5_2.plus_mul
      L5_2 = L5_2 * L4_2
      L6_2 = L3_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L5_2 = L5_2 + L6_2
      L6_2 = ipairs
      L7_2 = A1_2.need_pasv_cast
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L12_2 = L10_2
        L11_2 = L10_2.is_alive
        L11_2 = L11_2(L12_2)
        if L11_2 then
          L12_2 = L10_2
          L11_2 = L10_2.take_damage
          L13_2 = {}
          L13_2.amount = L5_2
          L14_2 = Constants
          L14_2 = L14_2.damage_type
          L14_2 = L14_2.magic
          L13_2.damage_type = L14_2
          L13_2.field = "hp"
          L13_2.source = A1_2
          L11_2(L12_2, L13_2)
          L12_2 = L10_2
          L11_2 = L10_2.add_effect
          L13_2 = {}
          L14_2 = Defs
          L14_2 = L14_2.effects
          L14_2 = L14_2.by_name
          L14_2 = L14_2.hit_snd_magic_dmg_3
          L13_2.def = L14_2
          L11_2(L12_2, L13_2)
        end
      end
      A1_2.need_pasv_cast = nil
    end
    L4_2 = A1_2.need_pasv_big_cast
    if L4_2 then
      L4_2 = ipairs
      L5_2 = A1_2.need_pasv_big_cast
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L10_2 = L8_2
        L9_2 = L8_2.is_alive
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L10_2 = L3_2
          L9_2 = L3_2.take_effect_at
          L11_2 = L8_2.position
          L9_2(L10_2, L11_2)
          L9_2 = pairs
          L10_2 = L8_2.HeroGideon_marks
          L9_2, L10_2, L11_2 = L9_2(L10_2)
          for L12_2, L13_2 in L9_2, L10_2, L11_2 do
            L15_2 = L8_2
            L14_2 = L8_2.remove_buff
            L16_2 = L13_2
            L14_2(L15_2, L16_2)
          end
        end
      end
      A1_2.need_pasv_big_cast = nil
    end
  end
  L4_2 = A1_2.need_pasv2_cast
  if L4_2 then
    L4_2 = ipairs
    L5_2 = A1_2.need_pasv2_cast
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A1_2.skills
      L9_2 = L9_2.HeroGideon_pasv2
      if L9_2 then
        L11_2 = L8_2
        L10_2 = L8_2.is_alive
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L11_2 = L9_2
          L10_2 = L9_2.create_buff
          L12_2 = L8_2
          L10_2 = L10_2(L11_2, L12_2)
          L12_2 = L8_2
          L11_2 = L8_2.add_buff
          L13_2 = L10_2
          L14_2 = A1_2
          L11_2(L12_2, L13_2, L14_2)
        end
      end
    end
    A1_2.need_pasv2_cast = nil
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.HeroGideon_marks
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.HeroGideon_marks
    L3_2 = A1_2.name
    L2_2[L3_2] = nil
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L1_2 = L1_2 + 1
  end
  return L1_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.caster
  L4_2 = L2_2.HeroGideon_marks
  if not L4_2 then
    L4_2 = {}
    L2_2.HeroGideon_marks = L4_2
  end
  L4_2 = L2_2.HeroGideon_marks
  L5_2 = A1_2.name
  L4_2[L5_2] = A1_2
  L4_2 = L4_1
  L5_2 = L2_2.HeroGideon_marks
  L4_2 = L4_2(L5_2)
  if L4_2 == 2 then
    L5_2 = L3_2.need_pasv_cast
    if not L5_2 then
      L5_2 = {}
      L3_2.need_pasv_cast = L5_2
    end
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = L3_2.need_pasv_cast
    L7_2 = L2_2
    L5_2(L6_2, L7_2)
  elseif L4_2 == 3 then
    L5_2 = L3_2.need_pasv_big_cast
    if not L5_2 then
      L5_2 = {}
      L3_2.need_pasv_big_cast = L5_2
    end
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = L3_2.need_pasv_big_cast
    L7_2 = L2_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.HeroGideon_marks
  if L3_2 then
    L3_2 = A2_2.HeroGideon_marks
    L4_2 = A1_2.buff_def
    L4_2 = L4_2.name
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L3_2 = A2_2.HeroGideon_marks
      L4_2 = A1_2.buff_def
      L4_2 = L4_2.name
      L3_2 = L3_2[L4_2]
      L4_2 = A1_2.buff_def
      L4_2 = L4_2.time
      L3_2.timer = L4_2
  end
  else
    L4_2 = A2_2
    L3_2 = A2_2.add_buff
    L6_2 = A1_2
    L5_2 = A1_2.create_buff
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A1_2.unit
    L3_2(L4_2, L5_2, L6_2)
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2.dmg_mod
  A2_2 = A2_2 * L4_2
  L4_2 = A2_2
  L5_2 = A3_2
  return L4_2, L5_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroGideon_pasv
  if L4_2 then
    L5_2 = override_method
    L6_2 = L3_2.on_added
    L7_2 = L5_1
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.on_added = L5_2
    L5_2 = override_method
    L6_2 = L3_2.on_removed
    L7_2 = L3_1
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.on_removed = L5_2
  end
  L5_2 = override_method
  L6_2 = L3_2.on_damaged
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.on_damaged = L5_2
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L3_2.dmg_mod = L5_2
  return L3_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = L4_2.battle
  L7_2 = L7_2.rand
  L9_2 = L7_2
  L8_2 = L7_2.random
  L10_2 = 1
  L11_2 = #L5_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = 1
  L10_2 = L8_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L7_2
    L13_2 = L7_2.random
    L15_2 = 1
    L16_2 = #L5_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L5_2[L13_2]
    L16_2 = A1_2
    L15_2 = A1_2.take_effect_on
    L17_2 = L14_2
    L18_2 = L4_2
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L5_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroGideon_pasv
  if L4_2 then
    L5_2 = override_method
    L6_2 = L3_2.on_added
    L7_2 = L5_1
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.on_added = L5_2
    L5_2 = override_method
    L6_2 = L3_2.on_removed
    L7_2 = L3_1
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.on_removed = L5_2
  end
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroGideon_pasv2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.HeroGideon_marks
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.HeroGideon_marks
    L3_2 = A1_2.name
    L2_2[L3_2] = nil
  end
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroGideon_pasv2
  if L2_2 then
    L3_2 = A1_2.caster
    L3_2 = L3_2.need_pasv2_cast
    if not L3_2 then
      L3_2 = A1_2.caster
      L4_2 = {}
      L3_2.need_pasv2_cast = L4_2
    end
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A1_2.caster
    L4_2 = L4_2.need_pasv2_cast
    L5_2 = A1_2.unit
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroGideon_pasv
  if L4_2 then
    L5_2 = override_method
    L6_2 = L3_2.on_added
    L7_2 = L5_1
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.on_added = L5_2
  end
  L5_2 = override_method
  L6_2 = L3_2.on_removed
  L7_2 = L12_1
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.on_removed = L5_2
  return L3_2
end

L14_1 = hero
L15_1 = override_method
L16_1 = hero
L16_1 = L16_1.reset
L17_1 = L1_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.reset = L15_1
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroGideon_atk2
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.create_buff
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.create_buff = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroGideon_atk3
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
  L19_1 = L19_1.sp3_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.take_effect_at
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroGideon_ult
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroGideon_pasv
if L17_1 then
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.do_delay_damage
  L21_1 = L2_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.do_delay_damage = L19_1
  if L16_1 then
    L18_1 = override_method
    L19_1 = L16_1.try_apply_buff
    L20_1 = L6_1
    L18_1 = L18_1(L19_1, L20_1)
    L16_1.try_apply_buff = L18_1
    L18_1 = override_method
    L19_1 = L16_1.create_buff
    L20_1 = L13_1
    L18_1 = L18_1(L19_1, L20_1)
    L16_1.create_buff = L18_1
  end
  if L14_1 then
    L18_1 = override_method
    L19_1 = L14_1.try_apply_buff
    L20_1 = L6_1
    L18_1 = L18_1(L19_1, L20_1)
    L14_1.try_apply_buff = L18_1
  end
  if L15_1 then
    L18_1 = override_method
    L19_1 = L15_1.try_apply_buff
    L20_1 = L6_1
    L18_1 = L18_1(L19_1, L20_1)
    L15_1.try_apply_buff = L18_1
    L18_1 = override_method
    L19_1 = L15_1.create_buff
    L20_1 = L10_1
    L18_1 = L18_1(L19_1, L20_1)
    L15_1.create_buff = L18_1
  end
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroGideon_pasv2
if L16_1 and L18_1 then
  L19_1 = override_method
  L20_1 = L16_1.power
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L16_1.power = L19_1
  if not L17_1 then
    L19_1 = override_method
    L20_1 = L16_1.create_buff
    L21_1 = L13_1
    L19_1 = L19_1(L20_1, L21_1)
    L16_1.create_buff = L19_1
    L19_1 = hero
    L20_1 = override_method
    L21_1 = hero
    L21_1 = L21_1.do_delay_damage
    L22_1 = L2_1
    L20_1 = L20_1(L21_1, L22_1)
    L19_1.do_delay_damage = L20_1
  end
end
