local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 4066

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  L2_2 = L2_2.active_in_battle
  if not L2_2 then
    L2_2 = relic
    L3_2 = L2_2
    L2_2 = L2_2.activate
    L2_2(L3_2)
    return
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L2_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.skillult_affected_units
  if L3_2 then
    L5_2 = L4_2[A2_2]
    if not L5_2 then
      L5_2 = A1_2.unit
      L4_2[A2_2] = true
      L7_2 = A2_2
      L6_2 = A2_2.add_effect
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.hit_snd_magic_dmg_3
      L8_2.def = L9_2
      L6_2(L7_2, L8_2)
      L6_2 = math
      L6_2 = L6_2.abs
      L7_2 = A2_2.attribs
      L7_2 = L7_2.PHYSICAL_ARMOR
      L6_2 = L6_2(L7_2)
      L6_2 = L6_2 * 0.1
      L7_2 = math
      L7_2 = L7_2.abs
      L8_2 = A2_2.attribs
      L8_2 = L8_2.MAGIC_RESISTANCE
      L7_2 = L7_2(L8_2)
      L7_2 = L7_2 * 0.1
      L8_2 = A1_2.stolen_armor
      L8_2 = L8_2 + L6_2
      A1_2.stolen_armor = L8_2
      L8_2 = A1_2.stolen_marmor
      L8_2 = L8_2 + L7_2
      A1_2.stolen_marmor = L8_2
      L8_2 = common
      L8_2 = L8_2.wraptable
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L10_2 = L1_1
      L9_2 = L9_2[L10_2]
      L10_2 = {}
      L11_2 = A1_2.buff_time
      L10_2.time = L11_2
      L11_2 = -L6_2
      L10_2.PHYSICAL_ARMOR = L11_2
      L11_2 = -L7_2
      L10_2.MAGIC_RESISTANCE = L11_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = Buff
      L9_2 = L9_2.create
      L10_2 = L8_2
      L11_2 = A2_2
      L12_2 = L5_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L11_2 = A2_2
      L10_2 = A2_2.add_buff
      L12_2 = L9_2
      L13_2 = L5_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
  return L3_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.stolen_armor
  if not (0 < L2_2) then
    L2_2 = A1_2.stolen_marmor
    if not (0 < L2_2) then
      goto lbl_29
    end
  end
  L2_2 = A1_2.unit
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = A1_2.buff_def
  L5_2 = {}
  L6_2 = A1_2.buff_time
  L5_2.time = L6_2
  L6_2 = A1_2.stolen_armor
  L5_2.PHYSICAL_ARMOR = L6_2
  L6_2 = A1_2.stolen_marmor
  L5_2.MAGIC_RESISTANCE = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
  ::lbl_29::
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L3_2 = common
  L3_2 = L3_2.copy
  L4_2 = L2_2.position
  L3_2 = L3_2(L4_2)
  L4_2 = "HeroDeathKnight_epic_7#animation_HeroDeathKnight_epic_7_Sp1_horses"
  L5_2 = {}
  L6_2 = L2_2.opp_camp
  L5_2.affected_camp = L6_2
  L5_2.effect = L4_2
  L5_2.interval = 0.1
  L5_2.time = 3
  L6_2 = {}
  L7_2 = L3_2[1]
  L8_2 = L2_2.direction
  L8_2 = L8_2 * 300
  L7_2 = L7_2 - L8_2
  L8_2 = -15
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L5_2.effect_scale = 0.1
  L5_2.z = 5
  L6_2 = L2_2.direction
  if L6_2 == -1 then
    L5_2.reflection = true
  else
    L5_2.reflection = false
  end
  L6_2 = {}
  L7_2 = L2_2.direction
  L6_2.direction = L7_2
  L7_2 = {}
  L8_2 = L2_2.direction
  L8_2 = L8_2 * 400
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.velocity = L7_2
  L7_2 = {}
  L8_2 = L3_2[1]
  L9_2 = L2_2.direction
  L9_2 = L9_2 * 500
  L8_2 = L8_2 + L9_2
  L9_2 = -15
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.end_position = L7_2
  L6_2.aoe = 80
  L6_2.step = 0
  L6_2.stolen_armor = 0
  L6_2.stolen_marmor = 0
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L6_2.buff_def = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.buff_time = L7_2
  L7_2 = L0_1.create
  L8_2 = L2_2
  L9_2 = L5_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = {}
  L7_2.skillult_affected_units = L8_2
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L4_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L8_2 = override_method
  L9_2 = L7_2.terminate
  L10_2 = L5_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.terminate = L8_2
  L8_2 = L2_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroDeathKnight_epic_7_Sp1_horses
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaWolf_shield
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.hit_snd_magic_dmg_3
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L3_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
