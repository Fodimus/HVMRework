local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = {}
L1_1 = {}
L1_1.atk_goal = "HeroGenie_explosion"
L1_1.atk_bullet = "animation_HeroGenie_bullet"
L1_1.sp3_goal = "HeroGenie_sp3_explosion"
L1_1.sp1_clone = "HeroGenieClone"
L0_1.HeroGenie = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGenie_rare_1_explosion"
L1_1.atk_bullet = "animation_HeroGenie_rare_1_bullet"
L1_1.sp3_goal = "HeroGenie_rare_1_sp3_explosion"
L1_1.sp1_clone = "HeroGenieClone_rare_1"
L0_1.HeroGenie_rare_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGenie_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroGenie_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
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
    L6_2 = L4_2.buff_def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2.effect_name = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2 = L8_2[L9_2]
    L7_2.effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.buff_def = L5_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_idle
  L3_2(L4_2)
end

function L4_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.def
  L2_2 = L2_2.role
  L3_2 = Constants
  L3_2 = L3_2.unit_role
  L3_2 = L3_2.doctor
  if L2_2 == L3_2 then
    L2_2 = A0_2.mp
    L4_2 = A0_2
    L3_2 = A0_2.set_mp
    L5_2 = A0_2.mp
    L5_2 = L5_2 - A1_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.mp
    L3_2 = L3_2 - L2_2
    if L3_2 <= -1 then
      L5_2 = A0_2
      L4_2 = A0_2.add_info_popup
      L6_2 = {}
      L6_2.field = "mp"
      L7_2 = math
      L7_2 = L7_2.modf
      L8_2 = L3_2
      L7_2 = L7_2(L8_2)
      L6_2.str = L7_2
      L4_2(L5_2, L6_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L3_2 = L3_2 == 1
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[3]
  L6_2 = A1_2.unit
  L6_2 = L6_2.level
  L5_2 = L5_2 * L6_2
  L4_2 = L4_2 + L5_2
  if not L4_2 then
    L4_2 = 20
  end
  L5_2 = A2_2.self_camp
  L6_2 = A1_2.unit
  L6_2 = L6_2.self_camp
  if L5_2 ~= L6_2 then
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
  end
  if L3_2 then
    L5_2 = L5_1
    L6_2 = A2_2
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = A2_2.self_camp
    L6_2 = A1_2.unit
    L6_2 = L6_2.self_camp
    if L5_2 ~= L6_2 then
      L5_2 = L5_1
      L6_2 = A2_2
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.def
  L3_2 = L2_2.plus_mul
  L4_2 = A1_2.unit
  L4_2 = L4_2.skill_level
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = A1_2.group_def
  L5_2 = L5_2.growths
  L5_2 = L5_2[1]
  L5_2 = L5_2.value
  L6_2 = A1_2.unit
  L6_2 = L6_2.attribs
  L7_2 = L2_2.plus_attr
  L6_2 = L6_2[L7_2]
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L4_2 - 1
  L7_2 = L5_2 * L7_2
  L7_2 = L6_2 + L7_2
  L8_2 = L3_2 * L7_2
  L9_2 = L2_2.base_value
  L8_2 = L8_2 + L9_2
  L9_2 = L8_2
  L10_2 = 1
  return L9_2, L10_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.mDuration
  L3_2 = L3_2 - A2_2
  A1_2.mDuration = L3_2
  L3_2 = A1_2.mDuration
  if L3_2 <= 0 then
    L3_2 = A1_2.last_cast
    if not L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroGenieClone_atk
      L4_2 = override_method
      L5_2 = L3_2.power
      L6_2 = L7_1
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.power = L4_2
      L4_2 = override_method
      L5_2 = L3_2.take_effect_on
      L6_2 = L6_1
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.take_effect_on = L4_2
      L5_2 = L3_2
      L4_2 = L3_2.take_effect_at
      L6_2 = A1_2.position
      L4_2(L5_2, L6_2)
      A1_2.last_cast = true
      L5_2 = A1_2
      L4_2 = A1_2.do_die
      L4_2(L5_2)
  end
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L2_2.id = 1011
  L3_2 = A0_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = A0_2.stars
  L2_2.stars = L3_2
  L3_2 = A0_2.rank
  L2_2.rank = L3_2
  L3_2 = {}
  L3_2.relic_untargetable = true
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L4_2 = A0_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = A0_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = A0_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = {}
  L4_2.passive_skill_list = L5_2
  L5_2 = {}
  L4_2.aura_skill_list = L5_2
  L5_2 = {}
  L4_2.negative_aura_skill_list = L5_2
  L5_2 = A0_2.skills
  L5_2 = L5_2.HeroGenie_ult
  L5_2 = L5_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if not L5_2 then
    L5_2 = 5
  end
  L4_2.mDuration = L5_2
  L5_2 = A0_2.skills
  L5_2 = L5_2.HeroGenie_ult
  L5_2 = L5_2.level
  L4_2.skill_level = L5_2
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = L4_2.def
  L7_2 = {}
  L8_2 = A0_2.def
  L8_2 = L8_2.skelet
  L8_2 = L0_1[L8_2]
  L8_2 = L8_2.sp1_clone
  L7_2.skelet = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.def = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.change_unit_skeleton
  L7_2 = 1
  L8_2 = A0_2.def
  L8_2 = L8_2.skelet
  L8_2 = L0_1[L8_2]
  L8_2 = L8_2.sp1_clone
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = 165
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L5_2]
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = A0_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.direction
  L4_2.direction = L7_2
  L7_2 = {}
  L8_2 = A1_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.direction
  L9_2 = 30 * L9_2
  L8_2 = L8_2 - L9_2
  L9_2 = A1_2.position
  L9_2 = L9_2[2]
  L9_2 = L9_2 + 1
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L9_2 = A1_2
  L8_2 = A1_2.is_stable
  L8_2 = L8_2(L9_2)
  if not L8_2 then
    L8_2 = L7_2[1]
    if not (799 < L8_2) then
      L8_2 = L7_2[1]
      if not (L8_2 < 1) then
        goto lbl_108
      end
    end
  end
  L8_2 = A1_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.direction
  L9_2 = 30 * L9_2
  L8_2 = L8_2 + L9_2
  L7_2[1] = L8_2
  ::lbl_108::
  L8_2 = A0_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.summon_unit
  L10_2 = L4_2
  L11_2 = L7_2
  L12_2 = A0_2
  L13_2 = "Birth"
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L8_2 = L4_2.delegate
  if L8_2 then
    L8_2 = L4_2.delegate
    L8_2 = L8_2.bars
    L8_2 = L8_2._container
    L8_2.Visible = false
  end
  L8_2 = override_method
  L9_2 = L4_2.get_hp_bar_visible
  L10_2 = L4_1
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.get_hp_bar_visible = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.add_hide_hp
  L8_2(L9_2)
  L8_2 = override_method
  L9_2 = L4_2.process_ai
  L10_2 = L3_1
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.process_ai = L8_2
  L8_2 = override_method
  L9_2 = L4_2.update
  L10_2 = L8_1
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.update = L8_2
  L8_2 = override_method
  L9_2 = L4_2.on_end_battle
  L10_2 = L2_1
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.on_end_battle = L8_2
  return L4_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.mirror
  if L4_2 then
    L4_2 = A1_2.mirror
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.mirror
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L9_1
  L5_2 = A1_2.unit
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.mirror = L4_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0.2
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[6]
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs
  L4_2 = L4_2.MAGIC_STRENGTH
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2 * L2_2
  L6_2 = L6_2 * L4_2
  L5_2 = L5_2 + L6_2
  return L5_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2.unit
  L5_2 = L5_2.skills
  L5_2 = L5_2.HeroGenie_atk5
  if L3_2 and L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_on
    L8_2 = A2_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0.4
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 * L2_2
  return L4_2
end

function L15_1(A0_2, A1_2, A2_2)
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
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

L16_1 = hero
L17_1 = L16_1
L16_1 = L16_1.register_additional_skelet
L18_1 = hero
L18_1 = L18_1.def
L18_1 = L18_1.skelet
L18_1 = L0_1[L18_1]
L18_1 = L18_1.sp1_clone
L19_1 = {}
L20_1 = "Death"
L21_1 = "Damaged"
L22_1 = "Birth"
L23_1 = "atk"
L19_1[1] = L20_1
L19_1[2] = L21_1
L19_1[3] = L22_1
L19_1[4] = L23_1
L16_1(L17_1, L18_1, L19_1)
L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.do_die
L19_1 = L10_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.do_die = L17_1
L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.reset
L19_1 = L1_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.reset = L17_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroGenie_atk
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
  L20_1 = L20_1.atk_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.preload_resources
  L19_1 = L15_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.preload_resources = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroGenie_ult
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L11_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = override_method
  L19_1 = L17_1.calc_gs
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_gs = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroGenie_atk2
if L18_1 then
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroGenie_atk3
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L0_1[L23_1]
  L23_1 = L23_1.sp3_goal
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.calc_gs
  L22_1 = L14_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.calc_gs = L20_1
end
