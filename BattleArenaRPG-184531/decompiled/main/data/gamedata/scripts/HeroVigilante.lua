local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroVigilante_sp1_goal"
L1_1.sp2_goal = "HeroVigilante_sp2_goal"
L0_1.HeroVigilante = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroVigilante_sp1_goal"
L1_1.sp2_goal = "HeroVigilante_sp2_goal"
L0_1.HeroVigilante_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroVigilante_sp1_goal"
L1_1.sp2_goal = "HeroVigilante_sp2_goal"
L0_1.HeroVigilante_heroic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroVigilante_epic_2_sp1_goal"
L1_1.sp2_goal = "HeroVigilante_epic_2_sp2_goal"
L0_1.HeroVigilante_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroVigilante_epic_3_sp1_goal"
L1_1.sp2_goal = "HeroVigilante_sp2_goal"
L0_1.HeroVigilante_epic_3 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroVigilante_sp1_goal"
L1_1.sp2_goal = "HeroVigilante_sp2_goal"
L0_1.HeroVigilante_heroic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroVigilante_sp1_goal"
L1_1.sp2_goal = "HeroVigilante_heroic_3_sp2_goal"
L0_1.HeroVigilante_heroic_3 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroVigilante_epic_3_sp1_goal"
L1_1.sp2_goal = "HeroVigilante_sp2_goal"
L0_1.HeroVigilante_epic_4 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroVigilante_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroVigilante_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.point_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2.point_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp2_bullet
    L7_2.tile_art = L8_2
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

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = #A1_2
  L3_2 = A0_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.rand
  if 0 < L2_2 then
    L5_2 = L3_2
    L4_2 = L3_2.random
    L6_2 = 1
    L7_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = A1_2[L4_2]
    return L5_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = {}
  A1_2.killer_list = L4_2
  A1_2.ult_heal = 0
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.get_affected_camp
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.def
    L10_2 = L10_2.role
    L11_2 = Constants
    L11_2 = L11_2.unit_role
    L11_2 = L11_2.killer
    if L10_2 == L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A1_2.killer_list
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.killer_list
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = L2_1
    L4_2 = A1_2
    L5_2 = A1_2.killer_list
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.target = L3_2
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.target = L3_2
  end
  L3_2 = A1_2.target
  return L3_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and 0 < L5_2 then
    L6_2 = A1_2.ult_heal
    L6_2 = L6_2 + L5_2
    A1_2.ult_heal = L6_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A1_2
  L4_2 = A1_2.select_target
  L6_2 = nil
  L4_2(L5_2, L6_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.ult_heal
  if 0 < L4_2 then
    L4_2 = A1_2.unit
    L5_2 = A1_2.unit
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroVigilante_pasv2
    if L5_2 then
      L6_2 = L4_2.battle
      L7_2 = L6_2
      L6_2 = L6_2.foreach_alive_unit
      L8_2 = L4_2.self_camp
      L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
      for L9_2 in L6_2, L7_2, L8_2 do
        L11_2 = L9_2
        L10_2 = L9_2.take_heal
        L12_2 = A1_2.ult_heal
        L13_2 = A1_2.def
        L13_2 = L13_2.script_args
        L13_2 = L13_2[1]
        L12_2 = L12_2 * L13_2
        L13_2 = "hp"
        L14_2 = L4_2
        L10_2(L11_2, L12_2, L13_2, L14_2)
        L10_2 = common
        L10_2 = L10_2.wraptable
        L11_2 = L5_2.buff_def
        L12_2 = {}
        L13_2 = A1_2.ult_heal
        L14_2 = L5_2.def
        L14_2 = L14_2.script_args
        L14_2 = L14_2[1]
        L13_2 = L13_2 * L14_2
        L12_2.shield_value = L13_2
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = Buff
        L11_2 = L11_2.create
        L12_2 = L10_2
        L13_2 = L9_2
        L14_2 = L4_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L13_2 = L9_2
        L12_2 = L9_2.add_buff
        L14_2 = L11_2
        L15_2 = L4_2
        L12_2(L13_2, L14_2, L15_2)
      end
    else
      L6_2 = L4_2.battle
      L7_2 = L6_2
      L6_2 = L6_2.foreach_alive_unit
      L8_2 = L4_2.self_camp
      L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
      for L9_2 in L6_2, L7_2, L8_2 do
        L11_2 = L9_2
        L10_2 = L9_2.take_heal
        L12_2 = A1_2.ult_heal
        L13_2 = A1_2.def
        L13_2 = L13_2.script_args
        L13_2 = L13_2[1]
        L12_2 = L12_2 * L13_2
        L13_2 = "hp"
        L14_2 = L4_2
        L10_2(L11_2, L12_2, L13_2, L14_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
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
  L11_2 = A1_2.def
  L11_2 = L11_2.script_args
  L11_2 = L11_2[1]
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
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A3_2.hp
  L7_2 = A3_2.attribs
  L7_2 = L7_2.HP
  L6_2 = L6_2 / L7_2
  L7_2 = 2 - L6_2
  L8_2 = L7_2 * L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  L2_2.HeroVigilante_pasv_buff = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroVigilante_pasv
  L2_2.HeroVigilante_pasv_buff = A1_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.need_pasv_cast
  if L6_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.need_pasv_cast
    L4_2 = L4_2 * L6_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.HeroVigilante_pasv_buff
    if L6_2 then
      L7_2 = L6_2.rage_count
      L8_2 = A1_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[3]
      if L7_2 < L8_2 then
        L8_2 = A1_2.unit
        L8_2 = L8_2.need_pasv_cast
        if not L8_2 then
          L8_2 = 0
        end
        L9_2 = math
        L9_2 = L9_2.min
        L10_2 = L7_2 + L8_2
        L11_2 = A1_2.def
        L11_2 = L11_2.script_args
        L11_2 = L11_2[1]
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = common
        L10_2 = L10_2.wraptable
        L11_2 = Defs
        L11_2 = L11_2.buffs
        L11_2 = L11_2.by_id
        L12_2 = A1_2.def
        L12_2 = L12_2.script_args
        L12_2 = L12_2[2]
        L11_2 = L11_2[L12_2]
        L12_2 = {}
        L13_2 = A1_2.def
        L13_2 = L13_2.script_args
        L13_2 = L13_2[1]
        L13_2 = L9_2 * L13_2
        L12_2.MAGIC_STRENGTH = L13_2
        L10_2 = L10_2(L11_2, L12_2)
        L6_2.def = L10_2
        L6_2.rage_count = L9_2
        L10_2 = L6_2.unit
        L11_2 = L10_2
        L10_2 = L10_2.rebuild
        L10_2(L11_2)
      end
    else
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = Defs
      L8_2 = L8_2.buffs
      L8_2 = L8_2.by_id
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[2]
      L8_2 = L8_2[L9_2]
      L9_2 = {}
      L10_2 = A1_2.def
      L10_2 = L10_2.script_args
      L10_2 = L10_2[1]
      L9_2.MAGIC_STRENGTH = L10_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = Buff
      L8_2 = L8_2.create
      L9_2 = L7_2
      L10_2 = A2_2
      L11_2 = A1_2.unit
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L9_2 = override_method
      L10_2 = L8_2.on_added
      L11_2 = L10_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.on_added = L9_2
      L9_2 = override_method
      L10_2 = L8_2.on_removed
      L11_2 = L9_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.on_removed = L9_2
      L8_2.rage_count = 1
      L9_2 = A1_2.unit
      L10_2 = L9_2
      L9_2 = L9_2.add_buff
      L11_2 = L8_2
      L12_2 = A1_2.unit
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv_cast
  if L3_2 then
    L3_2 = A1_2.need_pasv_cast
    if 0 < L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroVigilante_pasv
      if L3_2 then
        L5_2 = L3_2
        L4_2 = L3_2.take_effect_on
        L6_2 = A1_2
        L4_2(L5_2, L6_2)
      end
      A1_2.need_pasv_cast = 0
    end
  end
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  if L3_2 and 0 < L3_2 then
    L5_2 = A1_2.need_pasv_cast
    L5_2 = L5_2 + 1
    A1_2.need_pasv_cast = L5_2
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroVigilante_pasv2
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

L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.reset
L19_1 = L1_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.reset = L17_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroVigilante_ult
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L0_1[L20_1]
  L20_1 = L20_1.sp1_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = {}
  L16_1.killer_list = L17_1
  L16_1.ult_heal = 0
  L17_1 = override_method
  L18_1 = L16_1.start
  L19_1 = L3_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.start = L17_1
  L17_1 = override_method
  L18_1 = L16_1.select_target
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.select_target = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroVigilante_atk2
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L0_1[L21_1]
  L21_1 = L21_1.sp2_goal
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L7_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroVigilante_atk3
if L18_1 then
  L19_1 = override_method
  L20_1 = L16_1.power
  L21_1 = L8_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.power = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroVigilante_pasv
if L19_1 then
  L20_1 = hero
  L20_1.need_pasv_cast = 0
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.take_damage
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_damage = L21_1
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.do_delay_damage
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.do_delay_damage = L21_1
  L20_1 = override_method
  L21_1 = L19_1.power
  L22_1 = L11_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.power = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_on
  L22_1 = L12_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_on = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroVigilante_pasv2
if L20_1 then
  L21_1 = override_method
  L22_1 = L16_1.power
  L23_1 = L15_1
  L21_1 = L21_1(L22_1, L23_1)
  L16_1.power = L21_1
end
