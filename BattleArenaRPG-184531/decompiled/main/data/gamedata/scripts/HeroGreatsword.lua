local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1
L0_1 = 1400
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.fear"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.buffs.defend"
L3_1 = L3_1(L4_1)
L4_1 = 764
L5_1 = {}
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_pasv2"
L5_1.HeroGreatsword = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_epic_1_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_1_pasv2"
L5_1.HeroGreatsword_epic_1 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_epic_2_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_2_pasv2"
L5_1.HeroGreatsword_epic_2 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_3_pasv2"
L5_1.HeroGreatsword_epic_3 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_2_pasv2"
L5_1.HeroGreatsword_epic_4 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_2_pasv2"
L5_1.HeroGreatsword_epic_5 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_epic_6_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_6_pasv2"
L5_1.HeroGreatsword_epic_6 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_heroic_1_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_heroic_1_pasv2"
L5_1.HeroGreatsword_heroic_1 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_epic_6_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_6_pasv2"
L5_1.HeroGreatsword_epic_7 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_epic_6_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_3_pasv2"
L5_1.HeroGreatsword_epic_8 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_epic_9_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_9_pasv2"
L5_1.HeroGreatsword_epic_9 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_epic_10_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_10_pasv2"
L5_1.HeroGreatsword_epic_10 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_1_pasv2"
L5_1.HeroGreatsword_heroic_2 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_epic_11_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_1_pasv2"
L5_1.HeroGreatsword_epic_11 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_heroic_1_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_pasv2"
L5_1.HeroGreatsword_epic_12 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_1_pasv2"
L5_1.HeroGreatsword_heroic_3 = L6_1
L6_1 = {}
L6_1.sp3_aura = "HeroGreatsword_sp3_aura"
L6_1.pasv2_aura = "HeroGreatsword_epic_1_pasv2"
L5_1.HeroGreatsword_epic_13 = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGreatsword_pasv2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.buff_def
    L6_2 = {}
    L7_2 = L5_1[L2_2]
    L7_2 = L7_2.pasv2_aura
    L6_2.effect_name = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L5_1[L2_2]
    L8_2 = L8_2.pasv2_aura
    L7_2 = L7_2[L8_2]
    L6_2.effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.buff_def = L4_2
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L2_1.create
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L7_2 = A2_2.direction
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  return L3_2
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
  L6_2 = L6_2.HeroGreatsword_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroGreatsword_pasv2
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A1_2.unit
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L10_1(A0_2, A1_2, A2_2)
  return
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L1_1
  L4_2 = L4_2[L5_2]
  L5_2 = L3_1.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_hide_hp
  L6_2(L7_2)
  L6_2 = {}
  L3_2.affected_units = L6_2
  L3_2.step = 0
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L4_2._ult_casting = true
  else
    L5_2 = A1_2.attack_counter
    if L5_2 == 2 then
      L5_2 = L4_2.step
      L6_2 = L0_1
      L5_2 = L5_2 - L6_2
      L4_2.step = L5_2
    end
  end
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2._ult_casting = nil
  L2_2 = A1_2.unit
  L3_2 = {}
  L2_2.affected_units = L3_2
  L2_2 = A1_2.unit
  L2_2.step = 0
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGreatsword_ult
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

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L4_2 = L4_2._ult_casting
  if L4_2 then
    L4_2 = A1_2.def
    L5_2 = A1_2.unit
    L5_2 = L5_2.direction
    L6_2 = A1_2.unit
    L6_2 = L6_2.position
    L7_2 = A1_2.unit
    L8_2 = A1_2.unit
    L8_2 = L8_2.step
    L8_2 = L8_2 + 80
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
      L12_2 = L11_2.buff_effects
      L12_2 = L12_2.untargetable
      if L12_2 then
      else
        L12_2 = A1_2.unit
        L12_2 = L12_2.affected_units
        L13_2 = L12_2[L11_2]
        if not L13_2 then
          L13_2 = Engine
          L13_2 = L13_2.calc_distance_linear
          L14_2 = L11_2.position
          L15_2 = L7_2
          L13_2 = L13_2(L14_2, L15_2)
          L14_2 = A1_2.min_range
          if L13_2 >= L14_2 then
            L14_2 = A1_2.def
            L14_2 = L14_2.aoe_radius
            if L13_2 <= L14_2 then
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
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.take_damage
    L8_2 = {}
    L9_2 = A1_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[1]
    L8_2.amount = L9_2
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L8_2.damage_type = L9_2
    L8_2.field = "mp"
    L9_2 = A1_2.unit
    L8_2.source = L9_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.origin_buff
  if L2_2 then
    L2_2 = A1_2.origin_buff
    L2_2 = L2_2.affected_unit
    if L2_2 then
      L2_2 = A1_2.origin_buff
      L2_2 = L2_2.affected_unit
      L3_2 = A1_2.unit
      L2_2[L3_2] = nil
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.origin_buff
  if L2_2 then
    L2_2 = A1_2.origin_buff
    L2_2 = L2_2.affected_unit
    if L2_2 then
      L2_2 = A1_2.origin_buff
      L2_2 = L2_2.affected_unit
      L3_2 = A1_2.unit
      L2_2[L3_2] = A1_2
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.affected_unit
  L3_2 = pairs
  L4_2 = L2_2 or L4_2
  if not L2_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L6_2
    L8_2 = L6_2.remove_buff
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A1_2.caster
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroGreatsword_atk3
  L4_2 = A1_2.attack_timer
  L4_2 = L4_2 + A2_2
  A1_2.attack_timer = L4_2
  L4_2 = A1_2.attack_timer
  L5_2 = A1_2.interval
  if L4_2 >= L5_2 then
    L5_2 = L3_2
    L4_2 = L3_2.take_effect_at
    L4_2(L5_2)
    L4_2 = A1_2.attack_timer
    L5_2 = A1_2.interval
    L4_2 = L4_2 - L5_2
    A1_2.attack_timer = L4_2
  end
  L4_2 = A1_2.caster
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.caster
  L6_2 = L6_2.opp_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = A1_2.caster
    if L7_2 == L8_2 then
    else
      L8_2 = Engine
      L8_2 = L8_2.calc_distance_sq
      L9_2 = L7_2.position
      L10_2 = A1_2.caster
      L10_2 = L10_2.position
      L8_2 = L8_2(L9_2, L10_2)
      L8_2 = L8_2 ^ 0.5
      L9_2 = L3_2.def
      L9_2 = L9_2.aoe_radius
      if L8_2 < L9_2 then
        L9_2 = A1_2.affected_unit
        L9_2 = L9_2[L7_2]
        if not L9_2 then
          L9_2 = L3_2.def
          L9_2 = L9_2.script_args
          L9_2 = L9_2[2]
          L10_2 = L7_2.attribs
          L10_2 = L10_2.PHYSICAL_ARMOR
          L11_2 = L3_2.def
          L11_2 = L11_2.script_args
          L11_2 = L11_2[3]
          L10_2 = L10_2 * L11_2
          L10_2 = L10_2 * 0.01
          L11_2 = common
          L11_2 = L11_2.wraptable
          L12_2 = Defs
          L12_2 = L12_2.buffs
          L12_2 = L12_2.by_id
          L12_2 = L12_2[L9_2]
          L13_2 = {}
          L14_2 = -L10_2
          L13_2.PHYSICAL_ARMOR = L14_2
          L11_2 = L11_2(L12_2, L13_2)
          L12_2 = Buff
          L12_2 = L12_2.create
          L13_2 = L11_2
          L14_2 = L7_2
          L15_2 = A1_2.caster
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L12_2.origin_buff = A1_2
          L13_2 = override_method
          L14_2 = L12_2.on_removed
          L15_2 = L18_1
          L13_2 = L13_2(L14_2, L15_2)
          L12_2.on_removed = L13_2
          L13_2 = override_method
          L14_2 = L12_2.on_added
          L15_2 = L19_1
          L13_2 = L13_2(L14_2, L15_2)
          L12_2.on_added = L13_2
          L14_2 = L7_2
          L13_2 = L7_2.add_buff
          L15_2 = L12_2
          L16_2 = A1_2.caster
          L13_2(L14_2, L15_2, L16_2)
        end
      else
        L9_2 = A1_2.affected_unit
        L9_2 = L9_2[L7_2]
        if L9_2 then
          L10_2 = L7_2
          L9_2 = L7_2.remove_buff
          L11_2 = A1_2.affected_unit
          L11_2 = L11_2[L7_2]
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L22_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.def
  L3_2 = L3_2.skelet
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L5_2 = L5_2[L6_2]
  L6_2 = {}
  L7_2 = L5_1[L3_2]
  L7_2 = L7_2.sp3_aura
  L6_2.effect_name = L7_2
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L8_2 = L5_1[L3_2]
  L8_2 = L8_2.sp3_aura
  L7_2 = L7_2[L8_2]
  L6_2.effect = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = L2_2
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = {}
  L5_2.affected_unit = L6_2
  L5_2.attack_timer = 0
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[4]
  L5_2.interval = L6_2
  L6_2 = override_method
  L7_2 = L5_2.on_removed
  L8_2 = L20_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_removed = L6_2
  L6_2 = override_method
  L7_2 = L5_2.is_conflict_invulnerable
  L8_2 = L22_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.is_conflict_invulnerable = L6_2
  L6_2 = override_method
  L7_2 = L5_2.is_conflict_invincible
  L8_2 = L22_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.is_conflict_invincible = L6_2
  L6_2 = override_method
  L7_2 = L5_2.update
  L8_2 = L21_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.update = L6_2
  L7_2 = L2_2
  L6_2 = L2_2.add_buff
  L8_2 = L5_2
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
end

function L24_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroGreatsword_pasv
    if L6_2 then
      L7_2 = L6_2.ult_improved
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_effect_on
        L9_2 = A2_2
        L10_2 = A1_2.unit
        L7_2(L8_2, L9_2, L10_2)
        L7_2 = A1_2.unit
        L7_2.ult_improved = nil
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.dying
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.walk_velocity = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.set_hp
  L3_2 = 1
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.attribs
  L1_2 = L1_2.MP
  A0_2.mp = L1_2
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L2_2 = A0_2
  L1_2 = A0_2.remove_all_buffs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.add_revival_defend_buff
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.idle
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_action
  L3_2 = "Idle"
  L4_2 = true
  L1_2(L2_2, L3_2, L4_2)
end

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  if A2_2 == A1_2 then
    L3_2 = Defs
    L3_2 = L3_2.buffs
    L3_2 = L3_2.by_id
    L4_2 = L4_1
    L3_2 = L3_2[L4_2]
    L4_2 = Buff
    L4_2 = L4_2.create
    L5_2 = L3_2
    L6_2 = A1_2
    L7_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = override_method
    L6_2 = L4_2.is_conflict_invulnerable
    L7_2 = L22_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.is_conflict_invulnerable = L5_2
    L5_2 = override_method
    L6_2 = L4_2.is_conflict_invincible
    L7_2 = L22_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.is_conflict_invincible = L5_2
    L6_2 = A1_2
    L5_2 = A1_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L27_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroGreatsword_pasv
  if L4_2 then
    L5_2 = L4_2.pasv_triggered
    L6_2 = L4_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    if L5_2 < L6_2 then
      L5_2 = L25_1
      L6_2 = A1_2
      L5_2(L6_2)
      L5_2 = L4_2.pasv_triggered
      L5_2 = L5_2 + 1
      L4_2.pasv_triggered = L5_2
      L4_2.ult_improved = true
      return
  end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L28_1 = hero
L29_1 = override_method
L30_1 = hero
L30_1 = L30_1.reset
L31_1 = L6_1
L29_1 = L29_1(L30_1, L31_1)
L28_1.reset = L29_1
L28_1 = hero
L28_1 = L28_1.skills
L28_1 = L28_1.HeroGreatsword_ult
if L28_1 then
  L30_1 = L28_1
  L29_1 = L28_1.register_additional_buff
  L31_1 = L1_1
  L29_1(L30_1, L31_1)
  L29_1 = override_method
  L30_1 = L28_1.start
  L31_1 = L11_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.start = L29_1
  L29_1 = override_method
  L30_1 = L28_1.take_effect_at
  L31_1 = L12_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.take_effect_at = L29_1
  L29_1 = override_method
  L30_1 = L28_1.update
  L31_1 = L15_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.update = L29_1
  L29_1 = override_method
  L30_1 = L28_1.finish
  L31_1 = L13_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.finish = L29_1
  L29_1 = override_method
  L30_1 = L28_1.select_target
  L31_1 = L10_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.select_target = L29_1
  L29_1 = override_method
  L30_1 = L28_1.calc_events_multiplier
  L31_1 = L16_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.calc_events_multiplier = L29_1
  L29_1 = override_method
  L30_1 = L28_1.create_buff
  L31_1 = L7_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.create_buff = L29_1
  L29_1 = hero
  L30_1 = override_method
  L31_1 = hero
  L31_1 = L31_1.on_end_battle
  L32_1 = L14_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.on_end_battle = L30_1
end
L29_1 = hero
L29_1 = L29_1.skills
L29_1 = L29_1.HeroGreatsword_atk2
if L29_1 then
  L30_1 = override_method
  L31_1 = L29_1.take_effect_on
  L32_1 = L17_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.take_effect_on = L30_1
end
L30_1 = hero
L30_1 = L30_1.skills
L30_1 = L30_1.HeroGreatsword_atk3
if L30_1 then
  L32_1 = L30_1
  L31_1 = L30_1.register_additional_buff
  L33_1 = L30_1.def
  L33_1 = L33_1.script_args
  L33_1 = L33_1[1]
  L31_1(L32_1, L33_1)
  L32_1 = L30_1
  L31_1 = L30_1.register_additional_buff
  L33_1 = L30_1.def
  L33_1 = L33_1.script_args
  L33_1 = L33_1[2]
  L31_1(L32_1, L33_1)
  L32_1 = L30_1
  L31_1 = L30_1.register_additional_effect
  L33_1 = Defs
  L33_1 = L33_1.effects
  L33_1 = L33_1.by_name
  L34_1 = hero
  L34_1 = L34_1.def
  L34_1 = L34_1.skelet
  L34_1 = L5_1[L34_1]
  L34_1 = L34_1.sp3_aura
  L33_1 = L33_1[L34_1]
  L31_1(L32_1, L33_1)
  L31_1 = override_method
  L32_1 = L30_1.do_attack
  L33_1 = L23_1
  L31_1 = L31_1(L32_1, L33_1)
  L30_1.do_attack = L31_1
end
L31_1 = hero
L31_1 = L31_1.skills
L31_1 = L31_1.HeroGreatsword_pasv
if L31_1 then
  L31_1.pasv_triggered = 0
  L32_1 = hero
  L33_1 = override_method
  L34_1 = hero
  L34_1 = L34_1.on_remove_revival_defend
  L35_1 = L26_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.on_remove_revival_defend = L33_1
  L33_1 = L31_1
  L32_1 = L31_1.register_additional_effect
  L34_1 = Defs
  L34_1 = L34_1.effects
  L34_1 = L34_1.by_name
  L34_1 = L34_1.HeroBladesKing_ult
  L32_1(L33_1, L34_1)
  L33_1 = L31_1
  L32_1 = L31_1.register_additional_effect
  L34_1 = Defs
  L34_1 = L34_1.effects
  L34_1 = L34_1.by_name
  L34_1 = L34_1.heal_plus
  L32_1(L33_1, L34_1)
  L32_1 = override_method
  L33_1 = L28_1.take_effect_on
  L34_1 = L24_1
  L32_1 = L32_1(L33_1, L34_1)
  L28_1.take_effect_on = L32_1
  L32_1 = hero
  L33_1 = override_method
  L34_1 = hero
  L34_1 = L34_1.do_die
  L35_1 = L27_1
  L33_1 = L33_1(L34_1, L35_1)
  L32_1.do_die = L33_1
end
L32_1 = hero
L32_1 = L32_1.skills
L32_1 = L32_1.HeroGreatsword_pasv2
if L32_1 then
  L33_1 = override_method
  L34_1 = L28_1.power
  L35_1 = L8_1
  L33_1 = L33_1(L34_1, L35_1)
  L28_1.power = L33_1
  L33_1 = override_method
  L34_1 = L28_1.take_effect_on
  L35_1 = L9_1
  L33_1 = L33_1(L34_1, L35_1)
  L28_1.take_effect_on = L33_1
  L34_1 = L32_1
  L33_1 = L32_1.register_additional_effect
  L35_1 = Defs
  L35_1 = L35_1.effects
  L35_1 = L35_1.by_name
  L36_1 = hero
  L36_1 = L36_1.def
  L36_1 = L36_1.skelet
  L36_1 = L5_1[L36_1]
  L36_1 = L36_1.pasv2_aura
  L35_1 = L35_1[L36_1]
  L33_1(L34_1, L35_1)
end
