local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 10

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.active_in_battle
  if L5_2 then
    L5_2 = A1_2.time_end_at
    if L5_2 then
      L5_2 = A1_2.time_end_at
      if L4_2 > L5_2 then
        L5_2 = A1_2.unit
        L6_2 = L5_2.basic_skill
        L7_2 = A1_2.atk_originfo
        L6_2.def = L7_2
        L8_2 = L6_2
        L7_2 = L6_2.set_aoe_shape_function
        L7_2(L8_2)
        A1_2.update_all_time = false
      end
    end
  else
    L5_2 = L0_1
    if L4_2 > L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_2.basic_skill
  L4_2 = L3_2.def
  A0_2.atk_originfo = L4_2
  L4_2 = A0_2.atk_originfo
  L4_2 = L4_2.cd
  if not L4_2 then
    L4_2 = 3
  end
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = A0_2.atk_originfo
  L7_2 = {}
  L8_2 = L4_2 / 4
  L7_2.cd = L8_2
  L8_2 = L4_2 / 4
  L7_2.global_cd = L8_2
  L7_2.aoe_origin = "target"
  L7_2.aoe_form = "circle"
  L7_2.aoe_radius = 800
  L8_2 = Defs
  L8_2 = L8_2.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.HeroRider_Sp3_Explosion
  L7_2.impact_effect = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.def = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.set_aoe_shape_function
  L5_2(L6_2)
  L3_2.cd_remaining = L4_2
  L5_2 = L3_2.def
  L5_2 = L5_2.max_range
  L3_2.max_range = L5_2
  L2_2.global_cd = L4_2
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L6_2 = L0_1
  L5_2 = L5_2 + L6_2
  A0_2.time_end_at = L5_2
  A0_2.update_all_time = true
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroRider_Sp3_Explosion
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.update
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "activate"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
