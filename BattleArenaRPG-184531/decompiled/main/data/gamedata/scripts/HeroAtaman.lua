local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
L2_1.atk_bullet = "animation_HeroAtaman_atk_bullet"
L2_1.sp3_aura = "HeroAtaman_sp3_area"
L2_1.sp3_aura_effect = "HeroAtaman#animation_HeroAtaman_sp3_area"
L2_1.sp2_bullet = "animation_HeroAtaman_sp2_bullet"
L1_1.HeroAtaman = L2_1
L2_1 = {}
L2_1.atk_bullet = "animation_HeroAtaman_epic_1_atk_bullet"
L2_1.sp3_aura = "HeroAtaman_epic_1_sp3_area"
L2_1.sp3_aura_effect = "HeroAtaman_epic_1#animation_HeroAtaman_epic_1_sp3_area"
L2_1.sp2_bullet = "animation_HeroAtaman_epic_1_sp2_bullet"
L1_1.HeroAtaman_epic_1 = L2_1
L2_1 = {}
L2_1.atk_bullet = "animation_HeroAtaman_epic_2_atk_bullet"
L2_1.sp3_aura = "HeroAtaman_epic_2_sp3_area"
L2_1.sp3_aura_effect = "HeroAtaman_epic_2#animation_HeroAtaman_epic_2_sp3_area"
L2_1.sp2_bullet = "animation_HeroAtaman_epic_2_sp2_bullet"
L1_1.HeroAtaman_epic_2 = L2_1
L2_1 = {}
L2_1.atk_bullet = "animation_HeroAtaman_epic_3_atk_bullet"
L2_1.sp3_aura = "HeroAtaman_epic_3_sp3_area"
L2_1.sp3_aura_effect = "HeroAtaman_epic_3#animation_HeroAtaman_epic_3_sp3_area"
L2_1.sp2_bullet = "animation_HeroAtaman_sp2_bullet"
L1_1.HeroAtaman_epic_3 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAtaman_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroAtaman_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.sp2_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.add_hide_hp
  L3_2(L4_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAtaman_ult
  L4_2 = A1_2.current_skill
  if L4_2 then
    L4_2 = A1_2.current_skill
    if L4_2 == L3_2 then
      L4_2 = A1_2.current_skill
      L5_2 = L4_2
      L4_2 = L4_2.finish
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.skills
  L1_2 = L1_2.HeroAtaman_pasv
  if L1_2 then
    L2_2 = A0_2.unit
    L2_2 = L2_2.battle
    L2_2 = L2_2.rand
    L4_2 = L2_2
    L3_2 = L2_2.rand
    L3_2 = L3_2(L4_2)
    L4_2 = L1_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    if L3_2 < L4_2 then
      L4_2 = true
      return L4_2
    else
      return
    end
  end
  return
end

function L7_1(A0_2, A1_2)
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

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.target
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
    return
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.caster
    L5_2 = L5_2.self_camp
    if L4_2 == L5_2 then
      L5_2 = A2_2
      L4_2 = A2_2.take_heal
      L6_2 = A1_2.skill
      L6_2 = L6_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[3]
      L7_2 = "mp"
      L8_2 = A1_2.caster
      L4_2(L5_2, L6_2, L7_2, L8_2)
    else
      L4_2 = A1_2.skill
      L5_2 = L4_2
      L4_2 = L4_2.take_effect_on
      L6_2 = A2_2
      L7_2 = A1_2.caster
      L4_2(L5_2, L6_2, L7_2)
      L5_2 = A2_2
      L4_2 = A2_2.take_damage
      L6_2 = {}
      L7_2 = A1_2.skill
      L7_2 = L7_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[2]
      L6_2.amount = L7_2
      L7_2 = Constants
      L7_2 = L7_2.damage_type
      L7_2 = L7_2.holy
      L6_2.damage_type = L7_2
      L6_2.field = "mp"
      L7_2 = A1_2.caster
      L6_2.source = L7_2
      L4_2(L5_2, L6_2)
    end
  end
  return L3_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.select_target
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.camp
  L7_2 = L7_2.both
  L6_2.affected_camp = L7_2
  L7_2 = L5_2.position
  L6_2.position = L7_2
  L6_2.effect_scale = 0.1
  L7_2 = A1_2.unit
  L7_2 = L7_2.def
  L7_2 = L7_2.skelet
  L7_2 = L1_1[L7_2]
  L7_2 = L7_2.sp3_aura_effect
  L6_2.effect = L7_2
  L6_2.interval = 1
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L6_2.time = L7_2
  L6_2.z = 1
  L7_2 = {}
  L7_2.caster = L4_2
  L7_2.aoe = 100
  L7_2.skill = A1_2
  L7_2.target = L5_2
  L8_2 = L0_1.create
  L9_2 = L4_2
  L10_2 = L6_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L8_2.update
  L11_2 = L8_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.update = L9_2
  L9_2 = override_method
  L10_2 = L8_2.take_effect_on
  L11_2 = L9_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.take_effect_on = L9_2
  L9_2 = L4_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.add_area
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L6_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  A1_2.skill_pasv_trigger = L4_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = A1_2.unit
  L6_2 = A1_2.skill_pasv_trigger
  if L6_2 then
    L6_2 = L5_2.skills
    L6_2 = L6_2.HeroAtaman_pasv
    L8_2 = L6_2
    L7_2 = L6_2.take_effect_on
    L9_2 = A2_2
    L10_2 = A1_2.unit
    L7_2(L8_2, L9_2, L10_2)
    L8_2 = A2_2
    L7_2 = A2_2.is_alive
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      goto lbl_61
    end
    L7_2 = A1_2.buff_def
    if not L7_2 then
      goto lbl_61
    end
    L7_2 = Buff
    L7_2 = L7_2.check_add_buff
    L8_2 = A1_2.unit
    L8_2 = L8_2.battle
    L8_2 = L8_2.rand
    L9_2 = A1_2.buff_def
    L10_2 = A1_2.level
    L11_2 = A2_2
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    if L7_2 then
      L10_2 = A2_2
      L9_2 = A2_2.add_buff
      L12_2 = A1_2
      L11_2 = A1_2.create_buff
      L13_2 = A2_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L5_2
      L9_2(L10_2, L11_2, L12_2)
    else
      L9_2 = A2_2.delegate
      if not L9_2 then
        goto lbl_61
      end
      if L8_2 == "resist" then
        L9_2 = "resist"
        if L9_2 then
          goto lbl_46
        end
      end
      L9_2 = "miss"
      ::lbl_46::
      L11_2 = A2_2
      L10_2 = A2_2.add_info_popup
      L12_2 = {}
      L12_2.field = "damage"
      L13_2 = "battle.popup."
      L14_2 = L9_2
      L13_2 = L13_2 .. L14_2
      L12_2.key = L13_2
      L10_2(L11_2, L12_2)
    end
  else
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L4_2 = L7_2
    L3_2 = L6_2
  end
  ::lbl_61::
  L6_2 = L3_2
  L7_2 = L4_2
  return L6_2, L7_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroAtaman_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = hero
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroAtaman_pasv2
  L4_2 = A1_2.buff_def
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = L3_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L7_2.HEALTH_SUPPLY = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    A1_2.buff_def = L5_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.buff_def = L4_2
  return L5_2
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
  L6_2 = L1_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

function L16_1(A0_2, A1_2, A2_2)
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
  L6_2 = L1_1[L3_2]
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L17_1 = hero
L18_1 = override_method
L19_1 = hero
L19_1 = L19_1.reset
L20_1 = L2_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.reset = L18_1
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroAtaman_atk
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.preload_resources
  L20_1 = L15_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.preload_resources = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroAtaman_ult
if L18_1 then
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L3_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L4_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.on_end_battle
  L22_1 = L5_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.on_end_battle = L20_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroAtaman_atk2
if L19_1 then
  L20_1 = override_method
  L21_1 = L19_1.preload_resources
  L22_1 = L16_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.preload_resources = L20_1
  L20_1 = override_method
  L21_1 = L19_1.create_projectile
  L22_1 = L7_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.create_projectile = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroAtaman_atk3
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L24_1 = hero
  L24_1 = L24_1.def
  L24_1 = L24_1.skelet
  L24_1 = L1_1[L24_1]
  L24_1 = L24_1.sp3_aura
  L23_1 = L23_1[L24_1]
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L10_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.HeroAtaman_sp3_area
  L21_1(L22_1, L23_1)
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroAtaman_pasv
if L21_1 then
  if L19_1 then
    L22_1 = override_method
    L23_1 = L19_1.take_effect_on
    L24_1 = L12_1
    L22_1 = L22_1(L23_1, L24_1)
    L19_1.take_effect_on = L22_1
    L22_1 = override_method
    L23_1 = L19_1.start
    L24_1 = L11_1
    L22_1 = L22_1(L23_1, L24_1)
    L19_1.start = L22_1
  end
  if L20_1 then
    L22_1 = override_method
    L23_1 = L20_1.take_effect_on
    L24_1 = L12_1
    L22_1 = L22_1(L23_1, L24_1)
    L20_1.take_effect_on = L22_1
    L22_1 = override_method
    L23_1 = L20_1.start
    L24_1 = L11_1
    L22_1 = L22_1(L23_1, L24_1)
    L20_1.start = L22_1
  end
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroAtaman_pasv2
if L22_1 and L18_1 then
  L23_1 = override_method
  L24_1 = L18_1.power
  L25_1 = L13_1
  L23_1 = L23_1(L24_1, L25_1)
  L18_1.power = L23_1
  L23_1 = override_method
  L24_1 = L18_1.create_buff
  L25_1 = L14_1
  L23_1 = L23_1(L24_1, L25_1)
  L18_1.create_buff = L23_1
end
