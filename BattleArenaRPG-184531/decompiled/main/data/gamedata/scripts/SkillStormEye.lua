local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 0.75
L2_1 = 2

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.hp
    L4_2 = A1_2.unit
    L4_2 = L4_2.attribs
    L4_2 = L4_2.HP
    L3_2 = L3_2 / L4_2
    L4_2 = L1_1
    if L3_2 <= L4_2 then
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.start_damage
  if L3_2 then
    L3_2 = A1_2.timer
    L4_2 = A1_2.start_damage
    if L3_2 >= L4_2 then
      A1_2.start_damage = nil
      A1_2.timer = 0
      L4_2 = A1_2
      L3_2 = A1_2.take_effect_at
      L3_2(L4_2)
    end
  end
  L3_2 = math
  L3_2 = L3_2.abs
  L4_2 = A1_2.position
  L4_2 = L4_2[1]
  L5_2 = A1_2.end_position
  L5_2 = L5_2[1]
  L4_2 = L4_2 - L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.step
  if not (L3_2 < L4_2) then
    L3_2 = math
    L3_2 = L3_2.abs
    L4_2 = A1_2.position
    L4_2 = L4_2[1]
    L5_2 = A1_2.start_position
    L5_2 = L5_2[1]
    L4_2 = L4_2 - L5_2
    L3_2 = L3_2(L4_2)
    L4_2 = A1_2.step
    if not (L3_2 < L4_2) then
      goto lbl_43
    end
  end
  L3_2 = A1_2.velocity
  L4_2 = A1_2.velocity
  L4_2 = L4_2[1]
  L4_2 = -L4_2
  L3_2[1] = L4_2
  ::lbl_43::
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.p_relic
    L5_2 = L4_2
    L4_2 = L4_2.do_damage
    L6_2 = A2_2
    L7_2 = A1_2.damage
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = A0_2.unit
  L4_2 = 200
  L5_2 = 720
  L6_2 = 80
  L7_2 = L6_2
  L8_2 = L5_2
  L9_2 = A0_2.unit
  L9_2 = L9_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.foreach_alive_unit
  L11_2 = A0_2.unit
  L11_2 = L11_2.opp_camp
  L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
  for L12_2 in L9_2, L10_2, L11_2 do
    L13_2 = L12_2.position
    L13_2 = L13_2[1]
    if L7_2 < L13_2 then
      L13_2 = L12_2.position
      L7_2 = L13_2[1]
    end
    L13_2 = L12_2.position
    L13_2 = L13_2[1]
    if L8_2 > L13_2 then
      L13_2 = L12_2.position
      L8_2 = L13_2[1]
    end
  end
  L9_2 = L7_2 - L8_2
  L9_2 = L9_2 / 2
  L9_2 = L8_2 + L9_2
  L7_2 = L9_2 + L4_2
  L8_2 = L9_2 - L4_2
  if L5_2 < L7_2 then
    L7_2 = L5_2
  end
  if L6_2 > L8_2 then
    L8_2 = L6_2
  end
  L10_2 = {}
  L11_2 = L3_2.opp_camp
  L10_2.affected_camp = L11_2
  L11_2 = {}
  L12_2 = L9_2
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.position = L11_2
  L10_2.effect = "HeroMummySnow#animation_HeroMummy_Sp3_Snow"
  L11_2 = L2_1
  L10_2.interval = L11_2
  L10_2.time = 10
  L11_2 = {}
  L12_2 = Constants
  L12_2 = L12_2.damage_type
  L12_2 = L12_2.phisical
  L11_2.damage_type = L12_2
  L11_2.field = "hp"
  L11_2.source = L3_2
  L13_2 = A0_2
  L12_2 = A0_2.get_arg0
  L12_2 = L12_2(L13_2)
  L11_2.amount = L12_2
  L12_2 = {}
  L12_2.p_relic = A0_2
  L13_2 = {}
  L14_2 = 200
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.velocity = L13_2
  L13_2 = {}
  L14_2 = L8_2
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.start_position = L13_2
  L13_2 = {}
  L14_2 = L7_2
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.end_position = L13_2
  L12_2.aoe = 200
  L12_2.start_damage = 1
  L12_2.damage = L11_2
  L12_2.step = 25
  L13_2 = L0_1.create
  L14_2 = L3_2
  L15_2 = L10_2
  L16_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = override_method
  L15_2 = L13_2.update
  L16_2 = L4_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.update = L14_2
  L14_2 = override_method
  L15_2 = L13_2.take_effect_on
  L16_2 = L5_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.take_effect_on = L14_2
  L15_2 = L2_2
  L14_2 = L2_2.add_area
  L16_2 = L13_2
  L14_2(L15_2, L16_2)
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
  L5_2 = L5_2.Tornado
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
L10_1 = L10_1.update
L11_1 = L3_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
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
