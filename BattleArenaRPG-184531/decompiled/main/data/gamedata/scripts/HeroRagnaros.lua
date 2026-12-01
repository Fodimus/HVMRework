local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.atk_fireball = "animation_HeroRagnaros_Attack_Fireball"
L3_1.sp2_explosion = "HeroRagnaros_Sp2_Explosion"
L3_1.sp2_hammer = "animation_HeroRagnaros_Sp2_Hammer"
L3_1.sp3_explosion = "HeroRagnaros_Sp3_Explosion"
L2_1.HeroRagnaros = L3_1
L3_1 = {}
L3_1.atk_fireball = "animation_HeroRagnaros_Attack_Fireball"
L3_1.sp2_explosion = "HeroRagnaros_Sp2_Explosion"
L3_1.sp2_hammer = "animation_HeroRagnaros_rare_1_Sp2_Hammer"
L3_1.sp3_explosion = "HeroRagnaros_Sp3_Explosion"
L2_1.HeroRagnaros_rare_1 = L3_1
L3_1 = {}
L3_1.atk_fireball = "animation_HeroRagnaros_epic_1_Attack_Fireball"
L3_1.sp2_explosion = "HeroRagnaros_epic_1_Sp2_Explosion"
L3_1.sp2_hammer = "animation_HeroRagnaros_epic_1_Sp2_Hammer"
L3_1.sp3_explosion = "HeroRagnaros_epic_1_Sp3_Explosion"
L2_1.HeroRagnaros_epic_1 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroRagnaros_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroRagnaros_atk2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroRagnaros_atk3
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.atk_fireball
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp2_hammer
    L8_2.tile_art = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L2_1[L2_2]
    L10_2 = L10_2.sp2_explosion
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp2_explosion
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L2_1[L2_2]
    L10_2 = L10_2.sp3_explosion
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp3_explosion
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2.unit
  L4_2.ult_casting = true
  L5_2 = {}
  L4_2.skillult_affected_units = L5_2
  L4_2.step = 0
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.ult_casting = nil
  L2_2 = A1_2.unit
  L3_2 = {}
  L2_2.skillult_affected_units = L3_2
  L2_2 = A1_2.unit
  L2_2.step = 0
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.shield_effect
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.add_effect
      L5_2 = {}
      L6_2 = Defs
      L6_2 = L6_2.effects
      L6_2 = L6_2.by_name
      L6_2 = L6_2.Shield_magic
      L5_2.def = L6_2
      L3_2 = L3_2(L4_2, L5_2)
      A1_2.shield_effect = L3_2
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.shield_effect
  if L4_2 then
    L4_2 = A1_2.shield_effect
    L5_2 = L4_2
    L4_2 = L4_2.destroy
    L4_2(L5_2)
    A1_2.shield_effect = nil
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.do_die
      L4_2(L5_2)
    end
  end
end

function L11_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_idle
  L3_2(L4_2)
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.mDuration
  L3_2 = L3_2 - A2_2
  A1_2.mDuration = L3_2
  L3_2 = A1_2.mDuration
  if L3_2 <= 0 then
    L3_2 = A1_2.last_cast
    if not L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.MonsFireball_atk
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

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = true
  return L2_2
end

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L2_2.id = 178
  L3_2 = A0_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = {}
  L3_2.relic_untargetable = true
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = L1_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = {}
  L4_2.passive_skill_list = L5_2
  L5_2 = {}
  L4_2.aura_skill_list = L5_2
  L5_2 = {}
  L4_2.negative_aura_skill_list = L5_2
  L5_2 = L1_2.skills
  L5_2 = L5_2.HeroRagnaros_atk3
  L5_2 = L5_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if not L5_2 then
    L5_2 = 5
  end
  L4_2.mDuration = L5_2
  L5_2 = L1_2.skills
  L5_2 = L5_2.HeroRagnaros_atk3
  L5_2 = L5_2.level
  L4_2.skill_level = L5_2
  L5_2 = 165
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L5_2]
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L1_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = override_method
  L8_2 = L4_2.get_hp_bar_visible
  L9_2 = L11_1
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.get_hp_bar_visible = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.add_hide_hp
  L7_2(L8_2)
  L7_2 = override_method
  L8_2 = L4_2.process_ai
  L9_2 = L13_1
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.process_ai = L7_2
  L7_2 = override_method
  L8_2 = L4_2.update
  L9_2 = L14_1
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.update = L7_2
  L7_2 = override_method
  L8_2 = L4_2.on_end_battle
  L9_2 = L12_1
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.on_end_battle = L7_2
  L7_2 = override_method
  L8_2 = L4_2.handle_unit_die_event
  L9_2 = L10_1
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.handle_unit_die_event = L7_2
  L7_2 = override_method
  L8_2 = L4_2.is_invulnerable
  L9_2 = L15_1
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.is_invulnerable = L7_2
  L7_2 = L1_2.def
  L7_2 = L7_2.skelet
  L8_2 = L4_2.skills
  L8_2 = L8_2.MonsFireball_atk
  if L8_2 then
    L9_2 = common
    L9_2 = L9_2.wraptable
    L10_2 = L8_2.def
    L11_2 = {}
    L12_2 = Defs
    L12_2 = L12_2.effects
    L12_2 = L12_2.by_name
    L13_2 = L2_1[L7_2]
    L13_2 = L13_2.sp3_explosion
    L12_2 = L12_2[L13_2]
    L11_2.impact_effect = L12_2
    L12_2 = L2_1[L7_2]
    L12_2 = L12_2.sp3_explosion
    L11_2.impact_effect_name = L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.def = L9_2
  end
  return L4_2
end

function L17_1(A0_2, A1_2)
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

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L2_2.id = 177
  L3_2 = A0_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = 0.84
    L3_3 = A1_3.direction
    L3_3 = L3_3 * L2_3
    L4_3 = L2_3
    return L3_3, L4_3
  end
  
  L5_2 = Unit
  L5_2 = L5_2.create
  L6_2 = L2_2
  L7_2 = L1_2.self_camp
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.get_runtime_scale
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.get_runtime_scale = L6_2
  L6_2 = override_method
  L7_2 = L5_2.on_end_battle
  L8_2 = L8_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_end_battle = L6_2
  L6_2 = override_method
  L7_2 = L5_2.handle_unit_die_event
  L8_2 = L10_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.handle_unit_die_event = L6_2
  L6_2 = override_method
  L7_2 = L5_2.update
  L8_2 = L7_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.update = L6_2
  L6_2 = override_method
  L7_2 = L5_2.do_die
  L8_2 = L9_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.do_die = L6_2
  L6_2 = L5_2.skills
  L6_2 = L6_2.MonsFireElemental_HeroRagnaros_atk
  if L6_2 then
    L7_2 = override_method
    L8_2 = L6_2.power
    L9_2 = L17_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.power = L7_2
  end
  return L5_2
end

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L16_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = Unit
  L5_2 = L4_2
  L4_2 = L4_2.get_position_near_target
  L6_2 = A2_2.position
  L7_2 = 1
  L8_2 = -70
  L9_2 = 0
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.summon_unit
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A1_2.unit
  L10_2 = "Birth"
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = L3_2
  L5_2 = L3_2.hide_hp_at_start
  L5_2(L6_2)
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0.2
  L3_2 = A1_2.unit
  L3_2 = L3_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs
  L4_2 = L4_2.PHYSICAL_DAMAGE
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2 * L2_2
  L6_2 = L6_2 * L4_2
  L5_2 = L5_2 + L6_2
  return L5_2
end

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroRagnaros_atk5
  L5_2 = A1_2.config
  L5_2 = L5_2.is_summoned
  if not L5_2 and L4_2 then
    L6_2 = A1_2
    L5_2 = A1_2.check_alive_ally
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = {}
      L6_2 = L18_1
      L7_2 = L4_2
      L6_2 = L6_2(L7_2)
      L5_2[1] = L6_2
      L6_2 = L18_1
      L7_2 = L4_2
      L6_2 = L6_2(L7_2)
      L5_2[2] = L6_2
      L6_2 = A1_2.battle
      L6_2 = L6_2.rand
      L7_2 = {}
      L8_2 = A1_2.battle
      L9_2 = L8_2
      L8_2 = L8_2.foreach_alive_unit
      L11_2 = L4_2
      L10_2 = L4_2.affected_camp
      L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L10_2(L11_2)
      L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      for L11_2 in L8_2, L9_2, L10_2 do
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L7_2
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
      L8_2 = #L7_2
      if 0 < L8_2 then
        L8_2 = 1
        L9_2 = 2
        L10_2 = 1
        for L11_2 = L8_2, L9_2, L10_2 do
          L13_2 = L6_2
          L12_2 = L6_2.random
          L14_2 = 1
          L15_2 = #L7_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L13_2 = L5_2[L11_2]
          L14_2 = L13_2
          L13_2 = L13_2.get_position_near_target
          L15_2 = L7_2[L12_2]
          L15_2 = L15_2.position
          L16_2 = 1
          L17_2 = -70
          L18_2 = 0
          L13_2, L14_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
          L15_2 = L5_2[L11_2]
          L15_2.direction = L14_2
          L15_2 = A1_2.battle
          L16_2 = L15_2
          L15_2 = L15_2.summon_unit
          L17_2 = L5_2[L11_2]
          L18_2 = L13_2
          L19_2 = A1_2
          L20_2 = "Birth"
          L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
          L15_2 = #L7_2
          if 1 < L15_2 then
            L15_2 = table
            L15_2 = L15_2.remove
            L16_2 = L7_2
            L17_2 = L12_2
            L15_2(L16_2, L17_2)
          end
        end
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_affected_camp
  L4_2 = A0_2.opp_camp
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = Engine
    L8_2 = L8_2.calc_distance_linear
    L9_2 = L7_2.position
    L10_2 = A0_2.position
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.damage_dist
    if L8_2 <= L9_2 then
      L9_2 = {}
      L10_2 = Constants
      L10_2 = L10_2.damage_type
      L10_2 = L10_2.phisical
      L9_2.damage_type = L10_2
      L9_2.field = "hp"
      L9_2.source = A0_2
      L9_2.amount = A1_2
      L11_2 = L7_2
      L10_2 = L7_2.take_damage
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.attack_max_time
  if L3_2 >= L4_2 then
    L3_2 = L22_1
    L4_2 = A1_2.caster
    L5_2 = A1_2.power
    L3_2(L4_2, L5_2)
    A1_2.attack_timer = 0
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L24_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.ult_casting
  if L4_2 then
    L4_2 = A1_2.def
    L5_2 = A1_2.unit
    L5_2 = L5_2.direction
    L6_2 = A1_2.unit
    L6_2 = L6_2.position
    L7_2 = A1_2.unit
    L8_2 = A1_2.unit
    L8_2 = L8_2.step
    L8_2 = L8_2 + 50
    L7_2.step = L8_2
    L7_2 = {}
    L8_2 = L6_2[1]
    L9_2 = A1_2.unit
    L9_2 = L9_2.step
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L4_2.x_shift
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L6_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = A1_2.unit
    L8_2 = L8_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = A1_2
    L10_2 = A1_2.affected_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = A1_2.unit
      L12_2 = L12_2.skillult_affected_units
      L13_2 = L12_2[L11_2]
      if not L13_2 then
        L13_2 = Engine
        L13_2 = L13_2.vec_sub
        L14_2 = L11_2.position
        L15_2 = L7_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = L13_2[1]
        L14_2 = L14_2 * L5_2
        L13_2[1] = L14_2
        L14_2 = A1_2.test_point_in_shape
        L15_2 = L13_2
        L14_2 = L14_2(L15_2)
        if L14_2 then
          L12_2[L11_2] = true
          L15_2 = A1_2
          L14_2 = A1_2.take_effect_on
          L16_2 = L11_2
          L17_2 = A1_2.unit
          L14_2(L15_2, L16_2, L17_2)
        end
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroRagnaros_atk4
  if L3_2 then
    L4_2 = L3_2.first
    if not L4_2 then
      L3_2.first = true
      L5_2 = L3_2
      L4_2 = L3_2.take_effect_on
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.attack_timer = 0
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2.attack_max_time = L4_2
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L3_2.power = L4_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L4_2.damage_dist = L5_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L23_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  return L3_2
end

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0.4
  L3_2 = A1_2.unit
  L3_2 = L3_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs
  L4_2 = L4_2.PHYSICAL_DAMAGE
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2 * L2_2
  L6_2 = L6_2 * L4_2
  L5_2 = L5_2 + L6_2
  return L5_2
end

function L28_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.atk_fireball
  L4_2(L5_2, L6_2)
end

function L29_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.sp2_hammer
  L4_2(L5_2, L6_2)
end

L30_1 = hero
L31_1 = override_method
L32_1 = hero
L32_1 = L32_1.update
L33_1 = L25_1
L31_1 = L31_1(L32_1, L33_1)
L30_1.update = L31_1
L30_1 = hero
L31_1 = override_method
L32_1 = hero
L32_1 = L32_1.reset
L33_1 = L3_1
L31_1 = L31_1(L32_1, L33_1)
L30_1.reset = L31_1
L30_1 = hero
L30_1 = L30_1.skills
L30_1 = L30_1.HeroRagnaros_ult
L32_1 = L30_1
L31_1 = L30_1.register_additional_buff
L33_1 = L0_1
L31_1(L32_1, L33_1)
L31_1 = override_method
L32_1 = L30_1.start
L33_1 = L4_1
L31_1 = L31_1(L32_1, L33_1)
L30_1.start = L31_1
L31_1 = override_method
L32_1 = L30_1.take_effect_at
L33_1 = L5_1
L31_1 = L31_1(L32_1, L33_1)
L30_1.take_effect_at = L31_1
L31_1 = override_method
L32_1 = L30_1.update
L33_1 = L24_1
L31_1 = L31_1(L32_1, L33_1)
L30_1.update = L31_1
L31_1 = override_method
L32_1 = L30_1.finish
L33_1 = L6_1
L31_1 = L31_1(L32_1, L33_1)
L30_1.finish = L31_1
L31_1 = hero
L31_1 = L31_1.skills
L31_1 = L31_1.HeroRagnaros_atk
if L31_1 then
  L32_1 = override_method
  L33_1 = L31_1.preload_resources
  L34_1 = L28_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.preload_resources = L32_1
end
L32_1 = hero
L32_1 = L32_1.skills
L32_1 = L32_1.HeroRagnaros_atk2
if L32_1 then
  L34_1 = L32_1
  L33_1 = L32_1.register_additional_effect
  L35_1 = Defs
  L35_1 = L35_1.effects
  L35_1 = L35_1.by_name
  L36_1 = hero
  L36_1 = L36_1.def
  L36_1 = L36_1.skelet
  L36_1 = L2_1[L36_1]
  L36_1 = L36_1.sp2_explosion
  L35_1 = L35_1[L36_1]
  L33_1(L34_1, L35_1)
  L33_1 = override_method
  L34_1 = L32_1.preload_resources
  L35_1 = L29_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.preload_resources = L33_1
end
L33_1 = hero
L33_1 = L33_1.skills
L33_1 = L33_1.HeroRagnaros_atk3
if L33_1 then
  L35_1 = L33_1
  L34_1 = L33_1.register_additional_effect
  L36_1 = Defs
  L36_1 = L36_1.effects
  L36_1 = L36_1.by_name
  L37_1 = hero
  L37_1 = L37_1.def
  L37_1 = L37_1.skelet
  L37_1 = L2_1[L37_1]
  L37_1 = L37_1.sp3_explosion
  L36_1 = L36_1[L37_1]
  L34_1(L35_1, L36_1)
  L34_1 = hero
  L35_1 = L34_1
  L34_1 = L34_1.register_additional_unit
  L36_1 = 178
  L37_1 = {}
  L38_1 = "Birth"
  L39_1 = "Death"
  L40_1 = "Damaged"
  L41_1 = "Idle"
  L42_1 = "atk"
  L37_1[1] = L38_1
  L37_1[2] = L39_1
  L37_1[3] = L40_1
  L37_1[4] = L41_1
  L37_1[5] = L42_1
  L34_1(L35_1, L36_1, L37_1)
  L34_1 = override_method
  L35_1 = L33_1.take_effect_on
  L36_1 = L19_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.take_effect_on = L34_1
  L34_1 = override_method
  L35_1 = L33_1.calc_gs
  L36_1 = L20_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.calc_gs = L34_1
end
L34_1 = hero
L34_1 = L34_1.skills
L34_1 = L34_1.HeroRagnaros_atk4
if L34_1 then
  L35_1 = override_method
  L36_1 = L34_1.create_buff
  L37_1 = L26_1
  L35_1 = L35_1(L36_1, L37_1)
  L34_1.create_buff = L35_1
end
L35_1 = hero
L35_1 = L35_1.skills
L35_1 = L35_1.HeroRagnaros_atk5
if L35_1 then
  L36_1 = hero
  L37_1 = L36_1
  L36_1 = L36_1.register_additional_unit
  L38_1 = 177
  L39_1 = {}
  L40_1 = "Birth"
  L41_1 = "Death"
  L42_1 = "Damaged"
  L43_1 = "Idle"
  L44_1 = "atk"
  L39_1[1] = L40_1
  L39_1[2] = L41_1
  L39_1[3] = L42_1
  L39_1[4] = L43_1
  L39_1[5] = L44_1
  L36_1(L37_1, L38_1, L39_1)
  L36_1 = hero
  L37_1 = override_method
  L38_1 = hero
  L38_1 = L38_1.do_die
  L39_1 = L21_1
  L37_1 = L37_1(L38_1, L39_1)
  L36_1.do_die = L37_1
  L36_1 = override_method
  L37_1 = L35_1.calc_gs
  L38_1 = L27_1
  L36_1 = L36_1(L37_1, L38_1)
  L35_1.calc_gs = L36_1
end
