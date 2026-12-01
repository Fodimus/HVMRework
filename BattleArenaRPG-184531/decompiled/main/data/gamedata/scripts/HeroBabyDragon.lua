local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1
L0_1 = 150
L1_1 = 25
L2_1 = 1.5
L3_1 = {}
L3_1.HeroBabyDragon = "HeroBabyDragon_dark"
L3_1.HeroBabyDragon_rare_1 = "HeroBabyDragon_dark_rare_1"

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.DragonMirror
  if L4_2 then
    L4_2 = A1_2.DragonMirror
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.DragonMirror
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A1_2.DragonMirror_2
  if L4_2 then
    L4_2 = A1_2.DragonMirror_2
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.DragonMirror_2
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

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.unit
  L4_2 = 90
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = 82
  L7_2 = ipairs
  L8_2 = L3_2.buff_list
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.def
    L12_2 = L12_2.id
    if L12_2 == L6_2 then
      L12_2 = L11_2.def
      L12_2 = L12_2.time
      L11_2.timer = L12_2
      break
    end
  end
  L8_2 = L3_2
  L7_2 = L3_2.calc_vec_direction
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A1_2.unit
  L9_2 = L8_2
  L8_2 = L8_2.knock_up
  L10_2 = 0.4
  L11_2 = Engine
  L11_2 = L11_2.vec_mult
  L12_2 = L7_2
  L13_2 = -127
  L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L8_2(L9_2, L10_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L4_2 = {}
    L5_2 = L3_2.position
    L5_2 = L5_2[1]
    L6_2 = L3_2.position
    L6_2 = L6_2[2]
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L5_2 = Defs
    L5_2 = L5_2.effects
    L5_2 = L5_2.by_name
    L5_2 = L5_2.HeroBabyDragon_transform_ult
    if L5_2 then
      L7_2 = A1_2
      L6_2 = A1_2.select_target
      L8_2 = L3_2
      L6_2(L7_2, L8_2)
      if not L5_2 then
        return
      end
      L7_2 = L3_2
      L6_2 = L3_2.add_effect
      L8_2 = {}
      L8_2.def = L5_2
      L8_2.origin = L4_2
      L9_2 = {}
      L10_2 = L3_2.direction
      L10_2 = L10_2 * 0.85
      L11_2 = 0.85
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L8_2.scale = L9_2
      L9_2 = L3_2.direction
      L8_2.dir = L9_2
      L6_2(L7_2, L8_2)
    end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    L4_2 = L3_2.is_ult_buff
    if not L4_2 then
      L4_2 = 82
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L5_2 = L5_2[L4_2]
      L6_2 = A1_2.buff_def
      A1_2.buff_def = L5_2
      L8_2 = L3_2
      L7_2 = L3_2.add_buff
      L10_2 = A1_2
      L9_2 = A1_2.create_buff
      L11_2 = L3_2
      L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
      L7_2(L8_2, L9_2, L10_2, L11_2)
      A1_2.buff_def = L6_2
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroBabyDragon_atk
  L3_2 = L2_2.originfo
  L2_2.def = L3_2
  L2_2.cd_remaining = 1
  L3_2 = A1_2.unit
  L4_2 = L3_2.attack_range
  L5_2 = L0_1
  L4_2 = L4_2 - L5_2
  L3_2.attack_range = L4_2
  L4_2 = L2_2.def
  L4_2 = L4_2.max_range
  L2_2.max_range = L4_2
  L3_2.is_ult_buff = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.hurt
  L4_2(L5_2)
  L4_2 = {}
  L5_2 = L3_2.position
  L5_2 = L5_2[1]
  L6_2 = L3_2.position
  L6_2 = L6_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBabyDragon_transform_ult
  L6_2 = A1_2.unit
  L7_2 = L6_2
  L6_2 = L6_2.add_effect
  L8_2 = {}
  L8_2.def = L5_2
  L8_2.origin = L4_2
  L9_2 = {}
  L10_2 = L3_2.direction
  L10_2 = L10_2 * 0.85
  L11_2 = 0.85
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.scale = L9_2
  L9_2 = A1_2.unit
  L9_2 = L9_2.direction
  L8_2.dir = L9_2
  L6_2(L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.change_unit_skeleton
  L8_2 = 1
  L9_2 = A1_2.unit
  L9_2 = L9_2.def
  L9_2 = L9_2.skelet
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L3_2
  L6_2 = L3_2.do_idle
  L6_2(L7_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = L3_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroBabyDragon_atk
  L5_2 = L3_2.unit
  L5_2 = L5_2.is_ult_buff
  if not L5_2 then
    L5_2 = L4_2.def
    L4_2.originfo = L5_2
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.originfo
    L7_2 = {}
    L8_2 = L4_2.def
    L8_2 = L8_2.max_range
    L9_2 = L0_1
    L8_2 = L8_2 + L9_2
    L7_2.max_range = L8_2
    L8_2 = L2_1
    L7_2.cd = L8_2
    L8_2 = L2_1
    L7_2.global_cd = L8_2
    L7_2.gain_mp = 0
    L8_2 = Constants
    L8_2 = L8_2.skill_track_type
    L8_2 = L8_2.projectile
    L7_2.track_type = L8_2
    L7_2.aoe_origin = ""
    L7_2.aoe_form = ""
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.HeroBabyDragon_explosion
    L7_2.impact_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
    L5_2 = L2_1
    L4_2.cd_remaining = L5_2
    L5_2 = L4_2.def
    L5_2 = L5_2.max_range
    L4_2.max_range = L5_2
    L5_2 = L3_2.unit
    L6_2 = L3_2.unit
    L6_2 = L6_2.attack_range
    L7_2 = L0_1
    L6_2 = L6_2 + L7_2
    L5_2.attack_range = L6_2
    L5_2 = L3_2.unit
    L6_2 = L2_1
    L5_2.global_cd = L6_2
    L5_2 = L3_2.unit
    L5_2.is_ult_buff = 1
  end
  L5_2 = A1_2.unit
  L6_2 = L5_2
  L5_2 = L5_2.change_unit_skeleton
  L7_2 = 1
  L8_2 = A1_2.unit
  L8_2 = L8_2.def
  L8_2 = L8_2.skelet
  L8_2 = L3_1[L8_2]
  L5_2(L6_2, L7_2, L8_2)
  return L3_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.level
  L3_2 = L2_2 / 10
  L3_2 = 20 + L3_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs
  L4_2 = L4_2.PHYSICAL_DAMAGE
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2 * L3_2
  L5_2 = L5_2 + L6_2
  return L5_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.mDuration
  L3_2 = L3_2 - A2_2
  A1_2.mDuration = L3_2
  L3_2 = A1_2.mDuration
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.do_die
    L3_2(L4_2)
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = A1_2.unit
  L3_2 = L3_2.attribs
  L3_2 = L3_2.PHYSICAL_DAMAGE
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2 * L3_2
  L4_2 = L4_2 + L5_2
  return L4_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.config
  L4_2 = L4_2.summoner
  if L4_2 then
    L5_2 = L4_2.skills
    L5_2 = L5_2.HeroBabyDragon_atk5
    if L5_2 then
      L5_2 = L4_2.skills
      L5_2 = L5_2.HeroBabyDragon_atk5
      L5_2 = L5_2.def
      L5_2 = L5_2.base_value
      L3_2 = L3_2 + L5_2
    end
  end
  return L3_2
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L2_2.id = 129
  L3_2 = A0_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = L1_2.active_skin
  L2_2.active_skin = L3_2
  L3_2 = L1_2.is_ult_buff
  if L3_2 then
    L2_2.id = 130
  end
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
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = L1_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L1_1
  L4_2.mDuration = L5_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L10_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_end_battle
  L7_2 = L11_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_end_battle = L5_2
  L5_2 = L1_2.direction
  L4_2.direction = L5_2
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroBabyDragonMirror_atk
  if L5_2 then
    L6_2 = override_method
    L7_2 = L5_2.power
    L8_2 = L13_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.power = L6_2
  end
  return L4_2
end

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.select_target
  L1_2 = L1_2(L2_2)
  L2_2 = nil
  if L1_2 then
    L3_2 = {}
    L4_2 = L1_2.position
    L4_2 = L4_2[1]
    L4_2 = L4_2 - 60
    L5_2 = L1_2.position
    L5_2 = L5_2[2]
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2 = L3_2
    L3_2 = L2_2[1]
    if not (799 < L3_2) then
      L3_2 = L2_2[1]
      if not (L3_2 < 1) then
        goto lbl_24
      end
    end
    L3_2 = L1_2.position
    L3_2 = L3_2[1]
    L3_2 = L3_2 + 60
    L2_2[1] = L3_2
  end
  ::lbl_24::
  return L2_2
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.shader_blue
  L5_2.def = L6_2
  L5_2.unremovable_effect = true
  L5_2.external = true
  L6_2 = {}
  L7_2 = L4_2.position
  L7_2 = L7_2[1]
  L8_2 = L4_2.position
  L8_2 = L8_2[2]
  L8_2 = L8_2 - 25
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = A1_2.unit
  L7_2 = L7_2.skills
  L7_2 = L7_2.HeroBabyDragon_atk5
  L8_2 = L14_1
  L9_2 = A1_2
  L8_2 = L8_2(L9_2)
  L9_2 = L4_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.summon_unit
  L11_2 = L8_2
  L12_2 = L6_2
  L13_2 = L4_2
  L14_2 = "Clone"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = L8_2
  L9_2 = L8_2.add_effect
  L11_2 = L5_2
  L9_2(L10_2, L11_2)
  L4_2.DragonMirror = L8_2
  if L7_2 then
    L9_2 = L14_1
    L10_2 = A1_2
    L9_2 = L9_2(L10_2)
    L10_2 = L15_1
    L11_2 = L7_2
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L11_2 = L4_2.battle
      L12_2 = L11_2
      L11_2 = L11_2.summon_unit
      L13_2 = L9_2
      L14_2 = L10_2
      L15_2 = L4_2
      L16_2 = "Clone"
      L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
      L12_2 = L9_2
      L11_2 = L9_2.add_effect
      L13_2 = L5_2
      L11_2(L12_2, L13_2)
      L4_2.DragonMirror_2 = L9_2
    end
  end
  L9_2 = 89
  L10_2 = Defs
  L10_2 = L10_2.buffs
  L10_2 = L10_2.by_id
  L10_2 = L10_2[L9_2]
  L12_2 = L4_2
  L11_2 = L4_2.add_buff
  L13_2 = L10_2
  L14_2 = L4_2
  L11_2(L12_2, L13_2, L14_2)
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = 17
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = 1009
  L7_2 = Defs
  L7_2 = L7_2.buffs
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  L9_2 = A2_2
  L8_2 = A2_2.add_buff
  L10_2 = L7_2
  L11_2 = L3_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L8_2(L9_2, L10_2)
  L9_2 = L3_2
  L8_2 = L3_2.remove_buff_by_id
  L10_2 = L4_2
  L8_2(L9_2, L10_2)
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 1.5
  L3_2 = 0.5
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2 * L2_2
  L4_2 = L5_2 * L3_2
  return L4_2
end

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L3_2.is_ult_buff
    if not L4_2 then
      goto lbl_13
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_13::
  L4_2 = true
  return L4_2
end

L20_1 = hero
L21_1 = L20_1
L20_1 = L20_1.register_additional_unit
L22_1 = 130
L23_1 = {}
L24_1 = "Death"
L25_1 = "Damaged"
L26_1 = "Clone"
L27_1 = "atk"
L28_1 = "atk2"
L29_1 = "atk3"
L30_1 = "ult"
L23_1[1] = L24_1
L23_1[2] = L25_1
L23_1[3] = L26_1
L23_1[4] = L27_1
L23_1[5] = L28_1
L23_1[6] = L29_1
L23_1[7] = L30_1
L20_1(L21_1, L22_1, L23_1)
L20_1 = hero
L21_1 = L20_1
L20_1 = L20_1.register_additional_skelet
L22_1 = hero
L22_1 = L22_1.def
L22_1 = L22_1.skelet
L22_1 = L3_1[L22_1]
L23_1 = {}
L24_1 = "Death"
L25_1 = "Damaged"
L26_1 = "Clone"
L27_1 = "atk"
L28_1 = "atk2"
L29_1 = "atk3"
L30_1 = "ult"
L23_1[1] = L24_1
L23_1[2] = L25_1
L23_1[3] = L26_1
L23_1[4] = L27_1
L23_1[5] = L28_1
L23_1[6] = L29_1
L23_1[7] = L30_1
L20_1(L21_1, L22_1, L23_1)
L20_1 = hero
L21_1 = override_method
L22_1 = hero
L22_1 = L22_1.do_die
L23_1 = L4_1
L21_1 = L21_1(L22_1, L23_1)
L20_1.do_die = L21_1
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroBabyDragon_ult
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.HeroBabyDragon_transform_ult
  L21_1(L22_1, L23_1)
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.HeroBabyDragon_explosion
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.start
  L23_1 = L5_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.start = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L6_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.create_buff
  L23_1 = L8_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.create_buff = L21_1
  L21_1 = override_method
  L22_1 = L20_1.calc_gs
  L23_1 = L9_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_gs = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroBabyDragon_atk2
if L21_1 then
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L16_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_gs
  L24_1 = L12_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_gs = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroBabyDragon_atk3
if L22_1 then
  L23_1 = override_method
  L24_1 = L22_1.take_effect_on
  L25_1 = L17_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_on = L23_1
  L23_1 = override_method
  L24_1 = L22_1.can_cast_with_target
  L25_1 = L19_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.can_cast_with_target = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_gs
  L25_1 = L18_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_gs = L23_1
end
