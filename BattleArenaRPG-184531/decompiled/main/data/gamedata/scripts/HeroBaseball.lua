local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 3001
L3_1 = require
L4_1 = "model.battle.buffs.retract"
L3_1 = L3_1(L4_1)
L4_1 = 5015
L5_1 = 695
L6_1 = {}
L7_1 = {}
L7_1.sp3_sphere = "HeroBaseball_sp3"
L6_1.HeroBaseball = L7_1
L7_1 = {}
L7_1.sp3_sphere = "HeroBaseball_epic_1_sp3"
L6_1.HeroBaseball_epic_1 = L7_1
L7_1 = {}
L7_1.sp3_sphere = "HeroBaseball_epic_2_sp3"
L6_1.HeroBaseball_epic_2 = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if L3_2 then
    L6_2 = A1_2
    L5_2 = A1_2.check_level
    L7_2 = A2_2
    L8_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L6_2 = A2_2
      L5_2 = A2_2.is_alive
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = A2_2.mp
        if 0 < L5_2 then
          L6_2 = A2_2
          L5_2 = A2_2.take_damage
          L7_2 = {}
          L8_2 = A2_2.mp
          L7_2.amount = L8_2
          L8_2 = Constants
          L8_2 = L8_2.damage_type
          L8_2 = L8_2.holy
          L7_2.damage_type = L8_2
          L7_2.field = "mp"
          L8_2 = A1_2.unit
          L7_2.source = L8_2
          L5_2(L6_2, L7_2)
        end
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroBaseball_pasv2
  L7_2 = L6_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroBaseball_pasv2
  L6_2 = L4_2
  L5_2 = L4_2.take_effect_at
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A1_2.target = nil
  A1_2.attack_counter = 0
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

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.target
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.set_position_near_target
      L7_2 = A1_2.target
      L8_2 = 65
      L9_2 = 1
      L10_2 = 100
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    end
  else
    L5_2 = nil
    L6_2 = A1_2.target
    if L6_2 then
      L6_2 = A1_2.target
      L5_2 = L6_2.position
    end
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A2_2.def
      L4_2 = L4_2.no_retraction
      if not L4_2 then
        L5_2 = A2_2
        L4_2 = A2_2.is_invulnerable
        L4_2 = L4_2(L5_2)
        if not L4_2 then
          L4_2 = A1_2.unit
          L5_2 = Defs
          L5_2 = L5_2.buffs
          L5_2 = L5_2.by_id
          L6_2 = L2_1
          L5_2 = L5_2[L6_2]
          L6_2 = Buff
          L6_2 = L6_2.check_add_buff
          L7_2 = L4_2.battle
          L7_2 = L7_2.rand
          L8_2 = L5_2
          L9_2 = A1_2.level
          L10_2 = A2_2
          L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
          if L6_2 then
            L8_2 = L3_1.create
            L9_2 = L5_2
            L10_2 = A2_2
            L11_2 = L4_2
            L12_2 = 70
            L13_2 = L4_2
            L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
            L10_2 = A2_2
            L9_2 = A2_2.add_buff
            L11_2 = L8_2
            L12_2 = L4_2
            L9_2(L10_2, L11_2, L12_2)
          end
        end
      end
    end
  end
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroBaseball_atk3
  L2_2.cd_remaining = 999
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroBaseball_atk3
  L3_2 = L2_2.def
  L3_2 = L3_2.cd
  L4_2 = L2_2.cd_remaining
  L4_2 = 999 - L4_2
  L3_2 = L3_2 - L4_2
  if L3_2 < 1 then
    L3_2 = 1
  end
  L2_2.cd_remaining = L3_2
end

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  if 0 < A2_2 and A4_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.delay_shield_buff_damaged
    if not L5_2 then
      L5_2 = A1_2.unit
      L6_2 = {}
      L5_2.delay_shield_buff_damaged = L6_2
    end
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A1_2.unit
    L6_2 = L6_2.delay_shield_buff_damaged
    L7_2 = A4_2.source
    L5_2(L6_2, L7_2)
  end
  return A2_2
end

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A4_2.field
  if not L5_2 then
    L5_2 = "hp"
  end
  if L5_2 ~= "hp" then
    return A2_2
  end
  if 0 < A2_2 then
    L6_2 = 1
    if L6_2 then
      goto lbl_14
    end
  end
  L6_2 = 0
  ::lbl_14::
  L7_2 = A1_2.shield
  L7_2 = L7_2 - L6_2
  A1_2.shield = L7_2
  L7_2 = A1_2.shield
  if L7_2 <= 0 then
    L7_2 = A1_2.unit
    L8_2 = L7_2
    L7_2 = L7_2.remove_buff
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
    L7_2 = A2_2 - L6_2
    return L7_2
  end
  return L6_2
end

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.def
  L5_2 = L5_2.skelet
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = Defs
  L7_2 = L7_2.buffs
  L7_2 = L7_2.by_id
  L8_2 = L4_1
  L7_2 = L7_2[L8_2]
  L8_2 = {}
  L8_2.time = 999
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L8_2.shield_value = L9_2
  L8_2.not_need_mod = true
  L9_2 = L6_1[L5_2]
  L9_2 = L9_2.sp3_sphere
  L8_2.effect_name = L9_2
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L10_2 = L6_1[L5_2]
  L10_2 = L10_2.sp3_sphere
  L9_2 = L9_2[L10_2]
  L8_2.effect = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L4_2
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_added
  L10_2 = L16_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_added = L8_2
  L8_2 = override_method
  L9_2 = L7_2.on_removed
  L10_2 = L17_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_removed = L8_2
  L8_2 = override_method
  L9_2 = L7_2.on_damaged
  L10_2 = L18_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_damaged = L8_2
  L8_2 = override_method
  L9_2 = L7_2.on_count_damaged
  L10_2 = L19_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_count_damaged = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.add_buff
  L10_2 = L7_2
  L11_2 = A1_2
  L8_2(L9_2, L10_2, L11_2)
end

function L21_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroBaseball_pasv
  L2_2.buff_applayed = true
  L3_2 = L2_2.buffs_used
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 + 1
  L2_2.buffs_used = L3_2
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroBaseball_pasv
  L2_2.buff_applayed = nil
end

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.buff_applayed
  if L3_2 then
    return
  end
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[3]
  L4_2 = A1_2.buffs_used
  if L4_2 then
    L4_2 = A1_2.buffs_used
    if L3_2 <= L4_2 then
      return
    end
  end
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.is_alive
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_invulnerable
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      goto lbl_25
    end
  end
  do return end
  ::lbl_25::
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L5_1
  L6_2 = L6_2[L7_2]
  L7_2 = {}
  L7_2.time = 999
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L7_2.shield_value = L8_2
  L7_2.not_need_mod = true
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Buff
  L6_2 = L6_2.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = override_method
  L8_2 = L6_2.on_added
  L9_2 = L21_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_added = L7_2
  L7_2 = override_method
  L8_2 = L6_2.on_removed
  L9_2 = L22_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_removed = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = A1_2
  L7_2(L8_2, L9_2, L10_2)
end

function L24_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A2_2
      L4_2 = A2_2.is_invulnerable
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        L5_2 = A2_2
        L4_2 = A2_2.take_heal
        L6_2 = A1_2.def
        L6_2 = L6_2.script_args
        L6_2 = L6_2[2]
        L7_2 = "mp"
        L8_2 = A1_2.unit
        L4_2(L5_2, L6_2, L7_2, L8_2)
      end
    end
  end
end

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.delay_shield_buff_damaged
  if L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroBaseball_atk3
    L4_2 = ipairs
    L5_2 = A1_2.delay_shield_buff_damaged
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = L3_2
      L9_2 = L3_2.take_effect_on
      L11_2 = L8_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
    end
    A1_2.delay_shield_buff_damaged = nil
  end
end

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroBaseball_pasv
  L5_2 = A1_2.hp
  L6_2 = A1_2.attribs
  L6_2 = L6_2.HP
  L5_2 = L5_2 / L6_2
  L6_2 = L4_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L6_2 = L6_2 * 0.01
  if L3_2 < 0 then
    L7_2 = A1_2.hp
    if 0 < L7_2 and L5_2 < L6_2 then
      L8_2 = L4_2
      L7_2 = L4_2.take_effect_on
      L9_2 = A1_2
      L10_2 = A1_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  return L3_2
end

L27_1 = hero
L27_1 = L27_1.skills
L27_1 = L27_1.HeroBaseball_ult
if L27_1 then
  L28_1 = override_method
  L29_1 = L27_1.take_effect_on
  L30_1 = L7_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.take_effect_on = L28_1
end
L28_1 = hero
L28_1 = L28_1.skills
L28_1 = L28_1.HeroBaseball_atk2
if L28_1 then
  L30_1 = L28_1
  L29_1 = L28_1.register_additional_buff
  L31_1 = L0_1
  L29_1(L30_1, L31_1)
  L29_1 = override_method
  L30_1 = L28_1.start
  L31_1 = L10_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.start = L29_1
  L29_1 = override_method
  L30_1 = L28_1.finish
  L31_1 = L14_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.finish = L29_1
  L29_1 = override_method
  L30_1 = L28_1.take_effect_at
  L31_1 = L12_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.take_effect_at = L29_1
  L29_1 = override_method
  L30_1 = L28_1.take_effect_on
  L31_1 = L13_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.take_effect_on = L29_1
  L29_1 = override_method
  L30_1 = L28_1.calc_events_multiplier
  L31_1 = L15_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.calc_events_multiplier = L29_1
  L29_1 = override_method
  L30_1 = L28_1.select_target
  L31_1 = L11_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.select_target = L29_1
end
L29_1 = hero
L29_1 = L29_1.skills
L29_1 = L29_1.HeroBaseball_atk3
if L29_1 then
  L31_1 = L29_1
  L30_1 = L29_1.register_additional_buff
  L32_1 = L4_1
  L30_1(L31_1, L32_1)
  L31_1 = L27_1
  L30_1 = L27_1.register_additional_effect
  L32_1 = Defs
  L32_1 = L32_1.effects
  L32_1 = L32_1.by_name
  L33_1 = hero
  L33_1 = L33_1.def
  L33_1 = L33_1.skelet
  L33_1 = L6_1[L33_1]
  L33_1 = L33_1.sp3_sphere
  L32_1 = L32_1[L33_1]
  L30_1(L31_1, L32_1)
  L30_1 = override_method
  L31_1 = L29_1.take_effect_at
  L32_1 = L20_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.take_effect_at = L30_1
  L30_1 = hero
  L31_1 = override_method
  L32_1 = hero
  L32_1 = L32_1.do_delay_damage
  L33_1 = L25_1
  L31_1 = L31_1(L32_1, L33_1)
  L30_1.do_delay_damage = L31_1
end
L30_1 = hero
L30_1 = L30_1.skills
L30_1 = L30_1.HeroBaseball_pasv
if L30_1 then
  L32_1 = L30_1
  L31_1 = L30_1.register_additional_buff
  L33_1 = L5_1
  L31_1(L32_1, L33_1)
  L31_1 = hero
  L32_1 = override_method
  L33_1 = hero
  L33_1 = L33_1.set_hp
  L34_1 = L26_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.set_hp = L32_1
  L31_1 = override_method
  L32_1 = L30_1.take_effect_on
  L33_1 = L23_1
  L31_1 = L31_1(L32_1, L33_1)
  L30_1.take_effect_on = L31_1
end
L31_1 = hero
L31_1 = L31_1.skills
L31_1 = L31_1.HeroBaseball_pasv2
if L31_1 and L27_1 then
  L32_1 = override_method
  L33_1 = L27_1.power
  L34_1 = L8_1
  L32_1 = L32_1(L33_1, L34_1)
  L27_1.power = L32_1
  L32_1 = override_method
  L33_1 = L27_1.take_effect_at
  L34_1 = L9_1
  L32_1 = L32_1(L33_1, L34_1)
  L27_1.take_effect_at = L32_1
  L32_1 = override_method
  L33_1 = L31_1.take_effect_on
  L34_1 = L24_1
  L32_1 = L32_1(L33_1, L34_1)
  L31_1.take_effect_on = L32_1
end
