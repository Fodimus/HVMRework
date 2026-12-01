local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 0.5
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
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.time
  if L3_2 < 7 then
    return
  end
  if A2_2 then
    L4_2 = A2_2
    L3_2 = A2_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_13
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_13::
  L3_2 = A1_2.p_relic
  L4_2 = L3_2
  L3_2 = L3_2.do_heal
  L5_2 = A2_2
  L6_2 = A1_2.damage
  L6_2 = L6_2.amount
  L7_2 = "hp"
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = true
  return L3_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = A0_2.unit
  L4_2 = {}
  L5_2 = L3_2.self_camp
  L4_2.affected_camp = L5_2
  L5_2 = {}
  L6_2 = 90
  L7_2 = 140
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2.effect_scale = 0.7
  L4_2.effect = "effects_common#animation_snowfall"
  L5_2 = L2_1
  L4_2.interval = L5_2
  L4_2.time = 17
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.damage_type
  L6_2 = L6_2.heal
  L5_2.damage_type = L6_2
  L5_2.field = "hp"
  L5_2.source = L3_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.amount = L6_2
  L6_2 = {}
  L6_2.aoe = 800
  L6_2.start_damage = 1
  L6_2.damage = L5_2
  L6_2.p_relic = A0_2
  L7_2 = L0_1.create
  L8_2 = L3_2
  L9_2 = L4_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L4_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L5_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L9_2 = L2_2
  L8_2 = L2_2.add_area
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
  L5_2 = L5_2.Snowfall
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
