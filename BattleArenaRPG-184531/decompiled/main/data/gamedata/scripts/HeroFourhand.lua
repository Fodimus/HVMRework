local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1
L0_1 = 475
L1_1 = 476
L2_1 = 477
L3_1 = require
L4_1 = "model.battle.area"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.buffs.defend"
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.crag = "HeroFourhand_Sp1_crag"
L6_1.shield_preload = "HeroFourhand_Sp2_shield"
L6_1.shield = "HeroFourhand#animation_HeroFourhand_Sp2_shield"
L5_1.HeroFourhand = L6_1
L6_1 = {}
L6_1.crag = "HeroFourhand_Sp1_crag"
L6_1.shield_preload = "HeroFourhand_Sp2_shield"
L6_1.shield = "HeroFourhand#animation_HeroFourhand_Sp2_shield"
L5_1.HeroFourhand_epic_1 = L6_1
L6_1 = {}
L6_1.crag = "HeroFourhand_epic_2_Sp1_crag"
L6_1.shield_preload = "HeroFourhand_epic_2_Sp2_shield"
L6_1.shield = "HeroFourhand_epic_2#animation_HeroFourhand_epic_2_Sp2_shield"
L5_1.HeroFourhand_epic_2 = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroFourhand_ult
  if L3_2 then
    L4_2 = nil
    L5_2 = A1_2.is_main_hero
    if L5_2 then
      L5_2 = {}
      L6_2 = 0
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2 = L5_2
    end
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L5_1[L2_2]
    L9_2 = L9_2.crag
    L8_2 = L8_2[L9_2]
    L7_2.point_effect = L8_2
    L7_2.point_effect_scale = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroFourhand_pasv
  L4_2 = L3_2.times_affected
  if L4_2 and 0 < L4_2 then
    L5_2 = L4_2 - 1
    L3_2.times_affected = L5_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroFourhand_pasv
  L4_2 = L3_2.times_affected
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L4_2 + 1
  L3_2.times_affected = L5_2
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroFourhand_pasv
  if L5_2 then
    L6_2 = L5_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[2]
    L7_2 = L5_2.times_affected
    if not L7_2 then
      L7_2 = 0
    end
    if L6_2 > L7_2 then
      L8_2 = 306
      L9_2 = common
      L9_2 = L9_2.wraptable
      L10_2 = Defs
      L10_2 = L10_2.buffs
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L8_2]
      L11_2 = {}
      L12_2 = L5_2.def
      L12_2 = L12_2.base_value
      L11_2.PHYSICAL_ARMOR = L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = Buff
      L10_2 = L10_2.create
      L11_2 = L9_2
      L12_2 = L4_2
      L13_2 = L4_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = override_method
      L12_2 = L10_2.on_removed
      L13_2 = L7_1
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.on_removed = L11_2
      L11_2 = override_method
      L12_2 = L10_2.on_added
      L13_2 = L8_1
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.on_added = L11_2
      L12_2 = L4_2
      L11_2 = L4_2.add_buff
      L13_2 = L10_2
      L14_2 = L4_2
      L11_2(L12_2, L13_2, L14_2)
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.take_effect_at
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A1_2.caster
  L6_2 = A1_2.area
  L7_2 = L6_2.position
  L7_2 = L7_2[1]
  L8_2 = false
  L9_2 = A4_2.source
  L10_2 = L6_2.reflection
  if L10_2 then
    L10_2 = L9_2.position
    L10_2 = L10_2[1]
    L8_2 = L7_2 > L10_2
  else
    L10_2 = L9_2.position
    L10_2 = L10_2[1]
    L8_2 = L7_2 < L10_2
  end
  if L8_2 then
    L10_2 = L6_2.protect_count
    if not L10_2 then
      L6_2.protect_count = 1
      L12_2 = L5_2
      L11_2 = L5_2.add_shield_stat
      L13_2 = A2_2
      L11_2(L12_2, L13_2)
      L11_2 = 0
      return L11_2
    else
      L11_2 = L6_2.protect_count
      L11_2 = L11_2 + 1
      L6_2.protect_count = L11_2
      L11_2 = L6_2.area_hp
      L12_2 = math
      L12_2 = L12_2.min
      L13_2 = L11_2
      L14_2 = A2_2
      L12_2 = L12_2(L13_2, L14_2)
      A2_2 = A2_2 - L12_2
      L13_2 = L6_2.area_hp
      L13_2 = L13_2 - L12_2
      L6_2.area_hp = L13_2
      L14_2 = L5_2
      L13_2 = L5_2.add_shield_stat
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  return A2_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.area
  L3_2 = L2_2.protected_list
  L4_2 = A1_2.unit
  L3_2[L4_2] = A1_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.area
  L3_2 = L2_2.protected_list
  L4_2 = A1_2.unit
  L3_2[L4_2] = nil
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.protected_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L2_2 = L2_2._show_end
    if L2_2 then
      return
    else
      L2_2 = A1_2.anim_time_end
      if L2_2 then
        A1_2.anim_time_end = nil
        L2_2 = A1_2.delegate
        L3_2 = L2_2
        L2_2 = L2_2.show_end_anim
        L2_2(L3_2)
        return
      end
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.summon_shield = nil
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.position
    L4_2 = L4_2[1]
    L5_2 = false
    L6_2 = A1_2.reflection
    if L6_2 then
      L6_2 = A2_2.position
      L6_2 = L6_2[1]
      L5_2 = L4_2 < L6_2
    else
      L6_2 = A2_2.position
      L6_2 = L6_2[1]
      L5_2 = L4_2 > L6_2
    end
    if not L5_2 then
      L6_2 = A1_2.protected_list
      L6_2 = L6_2[A2_2]
      if L6_2 then
        L7_2 = A2_2
        L6_2 = A2_2.remove_buff_by_id
        L8_2 = L2_1
        L6_2(L7_2, L8_2)
    end
    elseif L5_2 then
      L6_2 = A1_2.protected_list
      L6_2 = L6_2[A2_2]
      if not L6_2 then
        L6_2 = Defs
        L6_2 = L6_2.buffs
        L6_2 = L6_2.by_id
        L7_2 = L2_1
        L6_2 = L6_2[L7_2]
        L7_2 = L4_1.create
        L8_2 = L6_2
        L9_2 = A2_2
        L10_2 = A1_2.unit
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        L8_2 = override_method
        L9_2 = L7_2.on_added
        L10_2 = L12_1
        L8_2 = L8_2(L9_2, L10_2)
        L7_2.on_added = L8_2
        L8_2 = override_method
        L9_2 = L7_2.on_damaged
        L10_2 = L11_1
        L8_2 = L8_2(L9_2, L10_2)
        L7_2.on_damaged = L8_2
        L8_2 = override_method
        L9_2 = L7_2.on_removed
        L10_2 = L13_1
        L8_2 = L8_2(L9_2, L10_2)
        L7_2.on_removed = L8_2
        L7_2.area = A1_2
        L9_2 = A2_2
        L8_2 = A2_2.add_buff
        L10_2 = L7_2
        L11_2 = A1_2.unit
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.area_hp
  if L3_2 <= 0 then
    A1_2.time = 0
  end
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.get_position_near_target
  L6_2 = L3_2.position
  L7_2 = L3_2.direction
  L8_2 = 35
  L9_2 = 1
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  if not L4_2 then
    return
  end
  L5_2 = L3_2.summon_shield
  if L5_2 then
    L5_2 = L3_2.summon_shield
    L5_2.time = 0
  end
  L5_2 = L3_2.def
  L5_2 = L5_2.skelet
  L6_2 = {}
  L7_2 = L3_2.self_camp
  L6_2.affected_camp = L7_2
  L6_2.position = L4_2
  L6_2.effect_scale = 0.14
  L7_2 = L5_1[L5_2]
  L7_2 = L7_2.shield
  L6_2.effect = L7_2
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L6_2.time = L7_2
  L6_2.z = 1
  L6_2.interval = 0.5
  L7_2 = L3_2.direction
  if L7_2 == -1 then
    L6_2.reflection = true
  else
    L6_2.reflection = false
  end
  L7_2 = {}
  L7_2.aoe = 800
  L8_2 = A1_2.def
  L8_2 = L8_2.base_value
  L7_2.max_hp = L8_2
  L8_2 = A1_2.def
  L8_2 = L8_2.base_value
  L7_2.area_hp = L8_2
  L8_2 = {}
  L7_2.protected_list = L8_2
  L9_2 = L3_2
  L8_2 = L3_2.is_player
  L8_2 = L8_2(L9_2)
  L7_2.is_player = L8_2
  L7_2.anim_time_end = 0.666
  L8_2 = L3_1.create
  L9_2 = L3_2
  L10_2 = L6_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L8_2.take_effect_on
  L11_2 = L15_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.take_effect_on = L9_2
  L9_2 = override_method
  L10_2 = L8_2.on_battle_add
  L11_2 = L10_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.on_battle_add = L9_2
  L9_2 = override_method
  L10_2 = L8_2.update
  L11_2 = L16_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.update = L9_2
  L9_2 = override_method
  L10_2 = L8_2.terminate
  L11_2 = L14_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.terminate = L9_2
  L9_2 = L3_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.add_area
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  L3_2.summon_shield = L8_2
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.take_heal
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L8_2 = "hp"
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroFourhand_pasv2
  L4_2 = A1_2.skill_field
  if L4_2 then
    L5_2 = L4_2
    L6_2 = "_delay"
    L5_2 = L5_2 .. L6_2
    L6_2 = A1_2.timer
    L3_2[L5_2] = L6_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A2_2]
  L4_2 = A0_2[A1_2]
  A0_2[A2_2] = L4_2
  A0_2[A1_2] = L3_2
end

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = #A0_2
  while 0 < L2_2 do
    L4_2 = A1_2
    L3_2 = A1_2.random
    L5_2 = 1
    L6_2 = #A0_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = L20_1
    L5_2 = A0_2
    L6_2 = L3_2
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
    L2_2 = L2_2 - 1
  end
  return A0_2
end

function L22_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.need_buff_magic_delay
  if not L4_2 then
    L4_2 = A1_2.need_buff_physic_delay
    if not L4_2 then
      goto lbl_141
    end
  end
  L4_2 = A1_2.need_buff_magic_delay
  if L4_2 then
    L4_2 = A1_2.need_buff_magic_delay
    L4_2 = L4_2 - A2_2
    A1_2.need_buff_magic_delay = L4_2
    L4_2 = A1_2.need_buff_magic_delay
    L4_2 = L4_2 <= 0
    A1_2.need_buff_magic = L4_2
  end
  L4_2 = A1_2.need_buff_physic_delay
  if L4_2 then
    L4_2 = A1_2.need_buff_physic_delay
    L4_2 = L4_2 - A2_2
    A1_2.need_buff_physic_delay = L4_2
    L4_2 = A1_2.need_buff_physic_delay
    L4_2 = L4_2 <= 0
    A1_2.need_buff_physic = L4_2
  end
  L4_2 = A1_2.need_buff_magic
  if not L4_2 then
    L4_2 = A1_2.need_buff_physic
    if not L4_2 then
      goto lbl_141
    end
  end
  L4_2 = 0
  L5_2 = A1_2.unit
  L7_2 = L5_2
  L6_2 = L5_2.get_affected_camp
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2 = L8_2(L9_2)
  L9_2 = true
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L7_2 = L7_2.rand
  L9_2 = L7_2
  L8_2 = L7_2.random
  L10_2 = 1
  L11_2 = #L6_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L6_2[L8_2]
  if not L9_2 then
    return
  end
  L10_2 = A1_2.need_buff_physic
  if L10_2 then
    L10_2 = common
    L10_2 = L10_2.wraptable
    L11_2 = Defs
    L11_2 = L11_2.buffs
    L11_2 = L11_2.by_id
    L12_2 = L1_1
    L11_2 = L11_2[L12_2]
    L12_2 = {}
    L13_2 = A1_2.def
    L13_2 = L13_2.script_args
    L13_2 = L13_2[2]
    L12_2.shield_value = L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L10_2
    L13_2 = L9_2
    L14_2 = L5_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L11_2.skill_field = "need_buff_physic"
    L12_2 = override_method
    L13_2 = L11_2.on_removed
    L14_2 = L19_1
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.on_removed = L12_2
    L13_2 = L9_2
    L12_2 = L9_2.add_buff
    L14_2 = L11_2
    L15_2 = L5_2
    L12_2(L13_2, L14_2, L15_2)
    L4_2 = L4_2 + 1
    A1_2.need_buff_physic = nil
    A1_2.need_buff_physic_delay = nil
  end
  L10_2 = A1_2.need_buff_magic
  if L10_2 then
    if 0 < L4_2 then
      L10_2 = L21_1
      L11_2 = L6_2
      L12_2 = L7_2
      L10_2(L11_2, L12_2)
    end
    L11_2 = L7_2
    L10_2 = L7_2.random
    L12_2 = 1
    L13_2 = #L6_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L8_2 = L10_2
    L9_2 = L6_2[L8_2]
    L10_2 = common
    L10_2 = L10_2.wraptable
    L11_2 = Defs
    L11_2 = L11_2.buffs
    L11_2 = L11_2.by_id
    L12_2 = L0_1
    L11_2 = L11_2[L12_2]
    L12_2 = {}
    L13_2 = A1_2.def
    L13_2 = L13_2.script_args
    L13_2 = L13_2[1]
    L12_2.shield_value = L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L10_2
    L13_2 = L9_2
    L14_2 = L5_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L11_2.skill_field = "need_buff_magic"
    L12_2 = override_method
    L13_2 = L11_2.on_removed
    L14_2 = L19_1
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.on_removed = L12_2
    L13_2 = L9_2
    L12_2 = L9_2.add_buff
    L14_2 = L11_2
    L15_2 = L5_2
    L12_2(L13_2, L14_2, L15_2)
    A1_2.need_buff_magic = nil
    A1_2.need_buff_magic_delay = nil
  end
  ::lbl_141::
end

function L23_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.summon_shield
  if L4_2 then
    L4_2 = A1_2.summon_shield
    L4_2.time = 0
  end
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroFourhand_pasv2
  if L4_2 then
    L5_2 = A1_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.foreach_alive_unit
    L8_2 = L4_2
    L7_2 = L4_2.affected_camp
    L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      L10_2 = L8_2
      L9_2 = L8_2.remove_buff_by_id
      L11_2 = L0_1
      L9_2(L10_2, L11_2)
      L10_2 = L8_2
      L9_2 = L8_2.remove_buff_by_id
      L11_2 = L1_1
      L9_2(L10_2, L11_2)
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L24_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L11_2 = A5_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = A2_2.name
  if L6_2 == "HeroFourhand_ult" then
    L6_2 = A1_2.def
    L6_2 = L6_2.skelet
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = A2_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L5_1[L6_2]
    L11_2 = L11_2.crag
    L10_2 = L10_2[L11_2]
    L9_2.point_effect = L10_2
    L10_2 = {}
    L11_2 = 0
    L12_2 = 0
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.point_effect_scale = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    A2_2.def = L7_2
  end
end

L25_1 = hero
L26_1 = override_method
L27_1 = hero
L27_1 = L27_1.reset
L28_1 = L6_1
L26_1 = L26_1(L27_1, L28_1)
L25_1.reset = L26_1
L25_1 = hero
L25_1 = L25_1.patch_skill
if L25_1 then
  L25_1 = hero
  L26_1 = override_method
  L27_1 = hero
  L27_1 = L27_1.patch_skill
  L28_1 = L24_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.patch_skill = L26_1
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroFourhand_ult
if L25_1 then
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_effect
  L28_1 = Defs
  L28_1 = L28_1.effects
  L28_1 = L28_1.by_name
  L29_1 = hero
  L29_1 = L29_1.def
  L29_1 = L29_1.skelet
  L29_1 = L5_1[L29_1]
  L29_1 = L29_1.crag
  L28_1 = L28_1[L29_1]
  L26_1(L27_1, L28_1)
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroFourhand_atk2
if L26_1 then
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L30_1 = hero
  L30_1 = L30_1.def
  L30_1 = L30_1.skelet
  L30_1 = L5_1[L30_1]
  L30_1 = L30_1.shield_preload
  L29_1 = L29_1[L30_1]
  L27_1(L28_1, L29_1)
  L27_1 = override_method
  L28_1 = L26_1.take_effect_at
  L29_1 = L17_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.take_effect_at = L27_1
  L27_1 = hero
  L28_1 = override_method
  L29_1 = hero
  L29_1 = L29_1.do_die
  L30_1 = L23_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.do_die = L28_1
end
L27_1 = hero
L27_1 = L27_1.skills
L27_1 = L27_1.HeroFourhand_atk3
if L27_1 then
  L28_1 = override_method
  L29_1 = L27_1.take_effect_at
  L30_1 = L18_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.take_effect_at = L28_1
end
L28_1 = hero
L28_1 = L28_1.skills
L28_1 = L28_1.HeroFourhand_pasv
if L28_1 then
  L29_1 = override_method
  L30_1 = L25_1.take_effect_at
  L31_1 = L9_1
  L29_1 = L29_1(L30_1, L31_1)
  L25_1.take_effect_at = L29_1
  L28_1.affected_times = 0
end
L29_1 = hero
L29_1 = L29_1.skills
L29_1 = L29_1.HeroFourhand_pasv2
if L29_1 then
  L29_1.need_buff_magic_delay = 0
  L29_1.need_buff_physic_delay = 0
  L31_1 = L29_1
  L30_1 = L29_1.register_additional_buff
  L32_1 = L0_1
  L30_1(L31_1, L32_1)
  L31_1 = L29_1
  L30_1 = L29_1.register_additional_buff
  L32_1 = L1_1
  L30_1(L31_1, L32_1)
  L30_1 = override_method
  L31_1 = L29_1.update
  L32_1 = L22_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.update = L30_1
end
