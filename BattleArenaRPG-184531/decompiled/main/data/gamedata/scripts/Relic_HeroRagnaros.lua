local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.ult_casting = nil
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.do_die
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  L4_2 = A1_2.unit
  L4_2.ult_casting = true
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.def
  L5_2 = A1_2.unit
  L5_2 = L5_2.direction
  L6_2 = A1_2.unit
  L6_2 = L6_2.position
  L7_2 = A1_2.step
  L7_2 = L7_2 + 50
  A1_2.step = L7_2
  L7_2 = {}
  L8_2 = L6_2[1]
  L9_2 = A1_2.step
  L9_2 = L9_2 * L5_2
  L8_2 = L8_2 + L9_2
  L9_2 = L4_2.x_shift
  L9_2 = L9_2 * L5_2
  L8_2 = L8_2 + L9_2
  L9_2 = A1_2.shift
  L9_2 = L9_2 * L5_2
  L8_2 = L8_2 - L9_2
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
    L12_2 = A1_2.affected_units
    L13_2 = L12_2[L11_2]
    if not L13_2 then
      L13_2 = Engine
      L13_2 = L13_2.vec_sub
      L14_2 = L11_2.position
      L15_2 = L7_2
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L13_2[1]
      L14_2 = L14_2 * L5_2
      L13_2[1] = L14_2
      L14_2 = A1_2.test_point_in_shape
      L15_2 = L13_2
      L14_2 = L14_2(L15_2)
      if L14_2 then
        L12_2[L11_2] = true
        L15_2 = A1_2
        L14_2 = A1_2.take_effect_on
        L16_2 = L11_2
        L17_2 = A1_2.unit
        L14_2(L15_2, L16_2, L17_2)
      end
    end
  end
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A3_2
  L8_2(L9_2, L10_2, L11_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.triggered_dmg_data
    if L6_2 then
      L7_2 = A2_2
      L6_2 = A2_2.take_damage
      L8_2 = A1_2.triggered_dmg_data
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L7_2 = A2_2
        L6_2 = A2_2.add_effect
        L8_2 = {}
        L9_2 = Defs
        L9_2 = L9_2.effects
        L9_2 = L9_2.by_name
        L9_2 = L9_2.HeroRagnaros_epic_1_Sp3_Explosion
        L8_2.def = L9_2
        L6_2(L7_2, L8_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L8_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.handle_unit_die_event_for_summon
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.on_end_battle
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.on_end_battle = L11_1
L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.get_hp_bar_visible
L13_1 = L8_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.get_hp_bar_visible = L11_1
L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.handle_unit_die_event
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.handle_unit_die_event = L11_1
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroRagnaros_ult
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_buff
  L13_1 = L0_1
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.start
  L13_1 = L2_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.start = L11_1
  L11_1 = override_method
  L12_1 = L10_1.update
  L13_1 = L5_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.update = L11_1
  L11_1 = override_method
  L12_1 = L10_1.finish
  L13_1 = L3_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.finish = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_at
  L13_1 = L4_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_at = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
  L10_1.buff_def = nil
  L10_1.step = 0
  L11_1 = {}
  L10_1.affected_units = L11_1
  L10_1.shift = 200
end
L11_1 = pairs
L12_1 = {}
L13_1 = "HeroRagnaros_atk"
L14_1 = "HeroRagnaros_atk2"
L15_1 = "HeroRagnaros_atk3"
L16_1 = "HeroRagnaros_atk4"
L17_1 = "HeroRagnaros_atk5"
L12_1[1] = L13_1
L12_1[2] = L14_1
L12_1[3] = L15_1
L12_1[4] = L16_1
L12_1[5] = L17_1
L11_1, L12_1, L13_1 = L11_1(L12_1)
for L14_1, L15_1 in L11_1, L12_1, L13_1 do
  L16_1 = hero
  L16_1 = L16_1.skills
  L16_1 = L16_1[L15_1]
  if L16_1 then
    L16_1.cd_remaining = 999
  end
end
