local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 0.75
L1_1 = 300
L2_1 = 0.25
L3_1 = 30
L4_1 = require
L5_1 = "model.battle.buffs.fear"
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L5_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L2_2.position
    L6_2 = L6_2[1]
    L7_2 = L4_2.position
    L7_2 = L7_2[1]
    if L6_2 > L7_2 then
      L6_2 = -1
      if L6_2 then
        goto lbl_20
      end
    end
    L6_2 = 1
    ::lbl_20::
    L7_2 = L2_2.battle
    L7_2 = L7_2.delegate
    if L7_2 then
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.Panda_explosion
      L7_2.def = L8_2
      L8_2 = L4_2.position
      L7_2.origin = L8_2
      L8_2 = L2_2.battle
      L8_2 = L8_2.delegate
      L9_2 = L8_2
      L8_2 = L8_2.add_effect
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L8_2 = L2_2.battle
      L8_2 = L8_2.delegate
      L9_2 = L8_2
      L8_2 = L8_2.shake_camera_y
      L10_2 = 5
      L11_2 = 0.1
      L12_2 = 5
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
    L7_2 = ipairs
    L8_2 = L3_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = Engine
      L12_2 = L12_2.calc_distance_linear
      L13_2 = L11_2.position
      L14_2 = L4_2.position
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L1_1
      if L12_2 <= L13_2 then
        L14_2 = L11_2
        L13_2 = L11_2.hurt
        L13_2(L14_2)
        L14_2 = L11_2
        L13_2 = L11_2.knock_up
        L15_2 = L2_1
        L16_2 = {}
        L17_2 = L3_1
        L17_2 = L6_2 * L17_2
        L18_2 = 0
        L16_2[1] = L17_2
        L16_2[2] = L18_2
        L13_2(L14_2, L15_2, L16_2)
        L14_2 = L11_2
        L13_2 = L11_2.add_effect
        L15_2 = {}
        L16_2 = Defs
        L16_2 = L16_2.effects
        L16_2 = L16_2.by_name
        L16_2 = L16_2.MonsImp_atk_explosion
        L15_2.def = L16_2
        L13_2(L14_2, L15_2)
        L13_2 = L2_2.battle
        L13_2 = L13_2.rand
        L14_2 = L13_2
        L13_2 = L13_2.random
        L15_2 = 1
        L16_2 = 100
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L13_2 = L13_2 % 2
        if L13_2 == 0 then
          L13_2 = 1
          if L13_2 then
            goto lbl_87
          end
        end
        L13_2 = -1
        ::lbl_87::
        L14_2 = common
        L14_2 = L14_2.wraptable
        L15_2 = A0_2.def
        L15_2 = L15_2.skill
        L15_2 = L15_2.buff
        L16_2 = {}
        L17_2 = Defs
        L17_2 = L17_2.effects
        L17_2 = L17_2.by_name
        L17_2 = L17_2.disorient_effect
        L16_2.effect = L17_2
        L16_2.effect_name = "disorient_effect"
        L18_2 = A0_2
        L17_2 = A0_2.get_arg0
        L17_2 = L17_2(L18_2)
        L16_2.time = L17_2
        L14_2 = L14_2(L15_2, L16_2)
        L15_2 = L4_1.create
        L16_2 = L14_2
        L17_2 = L11_2
        L18_2 = L2_2
        L19_2 = L13_2
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
        L17_2 = L11_2
        L16_2 = L11_2.add_buff
        L18_2 = L15_2
        L19_2 = L2_2
        L16_2(L17_2, L18_2, L19_2)
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Panda_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.MonsImp_atk_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.disorient_effect
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.apply_start_change
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L9_1.cast_after_death = true
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "apply"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
