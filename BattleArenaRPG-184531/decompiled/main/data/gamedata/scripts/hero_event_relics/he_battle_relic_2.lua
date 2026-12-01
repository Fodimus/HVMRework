local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 3

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.affected_units
    L4_2 = L4_2[A2_2]
    if not L4_2 then
      L4_2 = A1_2.unit
      L5_2 = A1_2.affected_units
      L5_2[A2_2] = true
      L6_2 = A2_2
      L5_2 = A2_2.add_effect
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.hit_snd_magic_dmg_3
      L7_2.def = L8_2
      L5_2(L6_2, L7_2)
      L5_2 = Buff
      L5_2 = L5_2.create
      L6_2 = A1_2.buff
      L7_2 = A2_2
      L8_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L7_2 = A2_2
      L6_2 = A2_2.add_buff
      L8_2 = L5_2
      L9_2 = L4_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  return L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.source
  L3_2 = {}
  L4_2 = A1_2.battle
  L4_2 = L4_2.stage_rect
  L4_2 = L4_2.maxX
  L4_2 = L4_2 * 0.5
  L5_2 = A1_2.battle
  L5_2 = L5_2.stage_rect
  L5_2 = L5_2.maxY
  L5_2 = L5_2 * 0.5
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = {}
  L5_2 = A1_2.opp_camp
  L4_2.affected_camp = L5_2
  L4_2.interval = 0.1
  L4_2.time = 3
  L5_2 = {}
  L6_2 = L3_2[1]
  L6_2 = L6_2 - 500
  L7_2 = -15
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2.effect = "HeroBarbarian#animation_HeroBarbarian_phantom_ult"
  L4_2.effect_scale = 0.1
  L4_2.z = 5
  L5_2 = {}
  L5_2.direction = 1
  L6_2 = {}
  L7_2 = 410
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.velocity = L6_2
  L6_2 = {}
  L7_2 = L3_2[1]
  L7_2 = L7_2 + 500
  L8_2 = -15
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.end_position = L6_2
  L6_2 = A1_2.relic_def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L5_2.buff = L6_2
  L5_2.aoe = 80
  L5_2.step = 0
  L6_2 = L0_1.create
  L7_2 = L2_2
  L8_2 = L4_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = {}
  L6_2.affected_units = L7_2
  L7_2 = override_method
  L8_2 = L6_2.take_effect_on
  L9_2 = L2_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.take_effect_on = L7_2
  L7_2 = L2_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.add_area
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.battle
  L4_2 = A1_2.activate_time
  if L4_2 then
    L4_2 = A1_2.activate_time
    L5_2 = L3_2.time
    L4_2 = L4_2 - L5_2
    L5_2 = L1_1
    if not (L4_2 >= L5_2) then
      goto lbl_21
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.activate
  L4_2(L5_2)
  L4_2 = L3_2.time
  A1_2.activate_time = L4_2
  ::lbl_21::
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBarbarian_phantom_ult
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.hit_snd_magic_dmg_3
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.get_arg0
  L2_2 = L2_2(L3_2)
  A1_2._limit = L2_2
end

L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.preload_resources
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.on_unit_ult_casting
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.on_unit_ult_casting = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.apply
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.put_in_battle
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.put_in_battle = L8_1
