local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.hero"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp1_field = "HeroMooseRider#animation_HeroMooseRider_sp1_field"
L3_1.sp1_field_effect = "HeroMooseRider_sp1_field"
L3_1.sp2_goal = "HeroMooseRider_sp2_goal"
L3_1.sp2_bullet = "animation_HeroMooseRider_sp2_bullet"
L3_1.sp3_appear = "HeroMooseRider_sp3_appear"
L3_1.shader = "shader_light_blue"
L2_1.HeroMooseRider = L3_1
L3_1 = {}
L3_1.sp1_field = "HeroMooseRider_epic_1#animation_HeroMooseRider_epic_1_sp1_field"
L3_1.sp1_field_effect = "HeroMooseRider_epic_1_sp1_field"
L3_1.sp2_goal = "HeroMooseRider_epic_1_sp2_goal"
L3_1.sp2_bullet = "animation_HeroMooseRider_epic_1_sp2_bullet"
L3_1.sp3_appear = "HeroMooseRider_epic_1_sp3_appear"
L3_1.shader = "shader_gold"
L2_1.HeroMooseRider_epic_1 = L3_1
L3_1 = {}
L3_1.sp1_field = "HeroMooseRider#animation_HeroMooseRider_sp1_field"
L3_1.sp1_field_effect = "HeroMooseRider_sp1_field"
L3_1.sp2_goal = "HeroMooseRider_epic_2_sp2_goal"
L3_1.sp2_bullet = "animation_HeroMooseRider_epic_2_sp2_bullet"
L3_1.sp3_appear = "HeroMooseRider_sp3_appear"
L3_1.shader = "shader_light_blue"
L2_1.HeroMooseRider_epic_2 = L3_1
L3_1 = {}
L3_1.sp1_field = "HeroMooseRider_epic_1#animation_HeroMooseRider_epic_1_sp1_field"
L3_1.sp1_field_effect = "HeroMooseRider_epic_1_sp1_field"
L3_1.sp2_goal = "HeroMooseRider_epic_1_sp2_goal"
L3_1.sp2_bullet = "animation_HeroMooseRider_epic_1_sp2_bullet"
L3_1.sp3_appear = "HeroMooseRider_epic_1_sp3_appear"
L3_1.shader = "shader_gold"
L2_1.HeroMooseRider_epic_3 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroMooseRider_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.sp2_bullet
    L6_2.tile_art = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.sp2_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroMooseRider_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L2_2 = L2_2._show_end
    if L2_2 then
      return
    else
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.show_end_anim
      L2_2(L3_2)
      return
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L0_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if not (L3_2 <= 0) then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_17
    end
  end
  L4_2 = A1_2
  L3_2 = A1_2.terminate
  L3_2(L4_2)
  do return end
  ::lbl_17::
  L3_2 = A1_2.time
  L3_2 = L3_2 - A2_2
  A1_2.time = L3_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affect_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = A1_2.skillult_affected_units
    L8_2 = L7_2[L6_2]
    if not L8_2 then
      L8_2 = Engine
      L8_2 = L8_2.calc_distance_sq
      L9_2 = L6_2.position
      L10_2 = A1_2.position
      L8_2 = L8_2(L9_2, L10_2)
      L8_2 = L8_2 ^ 0.5
      L9_2 = A1_2.aoe
      if L8_2 < L9_2 then
        L7_2[L6_2] = true
        L9_2 = L6_2.self_camp
        L10_2 = A1_2.opp_camp
        if L9_2 == L10_2 then
          L9_2 = A1_2.caster
          L9_2 = L9_2.skills
          L9_2 = L9_2.HeroMooseRider_ult
          L11_2 = L9_2
          L10_2 = L9_2.take_effect_on
          L12_2 = L6_2
          L10_2(L11_2, L12_2)
        else
          L9_2 = A1_2.caster
          L9_2 = L9_2.skills
          L9_2 = L9_2.HeroMooseRider_pasv2
          if L9_2 then
            L11_2 = L9_2
            L10_2 = L9_2.take_effect_on
            L12_2 = L6_2
            L10_2(L11_2, L12_2)
          end
        end
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.target
  if not L4_2 then
    L4_2 = A1_2.manual_position
    if not L4_2 then
      return
    end
  end
  L4_2 = A1_2.unit
  L5_2 = nil
  L6_2 = A1_2.manual_position
  if L6_2 then
    L5_2 = A1_2.manual_position
  else
    L6_2 = common
    L6_2 = L6_2.copy
    L7_2 = A1_2.target
    L7_2 = L7_2.position
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2
  end
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = L4_2.skills
  L7_2 = L7_2.HeroMooseRider_pasv2
  L8_2 = {}
  L8_2.position = L5_2
  L9_2 = L4_2.opp_camp
  L8_2.affected_camp = L9_2
  L8_2.effect_scale = 0.1
  L9_2 = L4_2.def
  L9_2 = L9_2.skelet
  L9_2 = L2_1[L9_2]
  L9_2 = L9_2.sp1_field
  L8_2.effect = L9_2
  L8_2.time = L6_2
  L8_2.z = 1
  if L7_2 then
    L9_2 = A1_2.def
    L9_2 = L9_2.affected_camp
    L8_2.affected_camp = L9_2
  end
  L9_2 = {}
  L9_2.caster = L4_2
  L10_2 = L4_2.direction
  L9_2.direction = L10_2
  L10_2 = {}
  L9_2.skillult_affected_units = L10_2
  L10_2 = A1_2.def
  L10_2 = L10_2.aoe_radius
  L9_2.aoe = L10_2
  L10_2 = L4_2.opp_camp
  L9_2.opp_camp = L10_2
  L10_2 = L0_1.create
  L11_2 = L4_2
  L12_2 = L8_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.update
  L13_2 = L6_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.update = L11_2
  L11_2 = override_method
  L12_2 = L10_2.terminate
  L13_2 = L5_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.terminate = L11_2
  L11_2 = L4_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.rand
  L5_2 = L3_2
  L4_2 = L3_2.random
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2.buff_def
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L5_2
  L8_2 = {}
  L8_2.time = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L6_2
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L5_2
  return L6_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.summon_mobs
  L4_2 = #L4_2
  L5_2 = L4_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2.summon_mobs
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.do_die
      L10_2(L11_2)
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = L1_1.get_ideal_bot
  L3_2 = L1_2.proto
  L3_2 = L3_2.id
  L4_2 = L1_2.level
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = L1_2.proto
  L4_2 = L4_2.id
  L3_2.id = L4_2
  L4_2 = L1_2.level
  L3_2.level = L4_2
  L4_2 = L1_2.stars
  L3_2.stars = L4_2
  L4_2 = L1_2.rank
  L3_2.rank = L4_2
  L4_2 = L1_2.active_skin
  L3_2.active_skin = L4_2
  L4_2 = L2_2.equip
  L3_2.equip = L4_2
  L4_2 = {}
  L5_2 = L2_2.skills
  L5_2 = L5_2.HeroMooseRider_atk
  L4_2[1] = L5_2
  L3_2.skills = L4_2
  L4_2 = L1_2.proto
  L4_2 = L4_2.selected_at
  L3_2.selected_at = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L5_2 = L1_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L6_2 = A0_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L5_2 = L5_2 * L6_2
  L5_2 = L5_2 * 0.01
  L4_2.hp_mod = L5_2
  L5_2 = L1_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L5_2 = Unit
  L5_2 = L5_2.create
  L6_2 = L3_2
  L7_2 = L1_2.self_camp
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.on_end_battle
  L8_2 = L10_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_end_battle = L6_2
  L6_2 = L1_2.direction
  L5_2.direction = L6_2
  L5_2.manual_skill = nil
  L6_2 = ipairs
  L7_2 = L5_2.skill_list
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.name
    if L11_2 ~= "HeroMooseRider_atk" then
      L10_2.cd_remaining = 999
    end
  end
  L6_2 = L5_2.skills
  L6_2 = L6_2.HeroMooseRider_atk
  if L6_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2.def
    L9_2 = {}
    L10_2 = A0_2.def
    L10_2 = L10_2.base_value
    L9_2.base_value = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.def = L7_2
  end
  return L5_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.summon_mobs
  if L4_2 then
    L4_2 = L3_2.summon_mobs
    L4_2 = #L4_2
    if 0 < L4_2 then
      L4_2 = ipairs
      L5_2 = L3_2.summon_mobs
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L10_2 = L8_2
        L9_2 = L8_2.do_die
        L9_2(L10_2)
      end
      L4_2 = {}
      L3_2.summon_mobs = L4_2
    end
  end
  L4_2 = 1
  L5_2 = 2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L3_2.def
    L10_2 = L10_2.skelet
    L10_2 = L2_1[L10_2]
    L10_2 = L10_2.shader
    L9_2 = L9_2[L10_2]
    L8_2.def = L9_2
    L8_2.unremovable_effect = true
    L8_2.external = true
    L9_2 = L11_1
    L10_2 = A1_2
    L9_2 = L9_2(L10_2)
    if L7_2 == 1 then
      L10_2 = 1
      if L10_2 then
        goto lbl_44
      end
    end
    L10_2 = -1
    ::lbl_44::
    L11_2 = {}
    L12_2 = L3_2.position
    L12_2 = L12_2[1]
    L12_2 = L12_2 + 50
    L13_2 = L3_2.position
    L13_2 = L13_2[2]
    L14_2 = L9_2.direction
    L14_2 = L10_2 * L14_2
    L14_2 = L14_2 * 30
    L13_2 = L13_2 + L14_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L12_2 = L3_2.battle
    L13_2 = L12_2
    L12_2 = L12_2.summon_unit
    L14_2 = L9_2
    L15_2 = L11_2
    L16_2 = L3_2
    L17_2 = "Idle"
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
    L13_2 = L9_2
    L12_2 = L9_2.add_effect
    L14_2 = L8_2
    L12_2(L13_2, L14_2)
    L13_2 = L9_2
    L12_2 = L9_2.add_effect
    L14_2 = {}
    L15_2 = Defs
    L15_2 = L15_2.effects
    L15_2 = L15_2.by_name
    L16_2 = L3_2.def
    L16_2 = L16_2.skelet
    L16_2 = L2_1[L16_2]
    L16_2 = L16_2.sp3_appear
    L15_2 = L15_2[L16_2]
    L14_2.def = L15_2
    L12_2(L13_2, L14_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L3_2.summon_mobs
    L14_2 = L9_2
    L12_2(L13_2, L14_2)
  end
end

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L2_1[L3_2]
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.reset
L18_1 = L3_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.reset = L16_1
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroMooseRider_ult
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L2_1[L19_1]
  L19_1 = L19_1.sp1_field_effect
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.take_effect_at
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroMooseRider_atk2
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L2_1[L20_1]
  L20_1 = L20_1.sp2_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.preload_resources
  L19_1 = L14_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.preload_resources = L17_1
  L17_1 = override_method
  L18_1 = L16_1.create_buff
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.create_buff = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroMooseRider_atk3
if L17_1 then
  L18_1 = hero
  L19_1 = {}
  L18_1.summon_mobs = L19_1
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.do_die
  L21_1 = L9_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.do_die = L19_1
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L2_1[L21_1]
  L21_1 = L21_1.sp3_appear
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L17_1.calc_gs
  L20_1 = L13_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_gs = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroMooseRider_pasv2
if L18_1 then
  L19_1 = override_method
  L20_1 = L15_1.power
  L21_1 = L4_1
  L19_1 = L19_1(L20_1, L21_1)
  L15_1.power = L19_1
end
