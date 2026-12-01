local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 3
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  L3_2 = A0_2.opp_camp
  L2_2.affected_camp = L3_2
  L2_2.effect = "HeroHound#animation_Hound_bullet_rings"
  L2_2.interval = 0.5
  L2_2.time = 0.5
  L2_2.effect_scale = 0.15
  L2_2.reflection = A1_2
  L3_2 = {}
  L4_2 = A0_2.position
  L4_2 = L4_2[1]
  L5_2 = L2_2.reflection
  if L5_2 then
    L5_2 = -120
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = 120
  ::lbl_19::
  L4_2 = L4_2 + L5_2
  L5_2 = A0_2.position
  L5_2 = L5_2[2]
  L5_2 = L5_2 - 50
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = L2_2.reflection
  if L4_2 then
    L4_2 = -400
    if L4_2 then
      goto lbl_31
    end
  end
  L4_2 = 400
  ::lbl_31::
  L2_2.position = L3_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = L4_2
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.velocity = L6_2
  L5_2.caster = A0_2
  L5_2.aoe = 0
  L5_2.damage = nil
  L6_2 = L1_1.create
  L7_2 = A0_2
  L8_2 = L2_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.add_area
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.unit
  L2_2 = 3
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L1_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = Engine
    L2_3 = L2_3.calc_distance_linear
    L3_3 = A0_3.position
    L4_3 = L1_2.position
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = Engine
    L3_3 = L3_3.calc_distance_linear
    L4_3 = A1_3.position
    L5_3 = L1_2.position
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L2_3 < L3_3
    return L4_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.time = L7_2
  L6_2.not_need_mod = true
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L5_2.right = false
  L5_2.left = false
  L6_2 = 0
  L7_2 = ipairs
  L8_2 = L3_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    if L2_2 <= L6_2 then
      break
    end
    L12_2 = Buff
    L12_2 = L12_2.create
    L13_2 = L4_2
    L14_2 = L11_2
    L15_2 = L1_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L4_2.time
    L12_2.timer = L13_2
    L14_2 = L11_2
    L13_2 = L11_2.add_buff
    L15_2 = L12_2
    L16_2 = L1_2
    L13_2(L14_2, L15_2, L16_2)
    L6_2 = L6_2 + 1
    L13_2 = L1_2.position
    L13_2 = L13_2[1]
    L14_2 = L11_2.position
    L14_2 = L14_2[1]
    if L13_2 > L14_2 then
      L13_2 = L5_2.right
      if not L13_2 then
        L13_2 = L2_1
        L14_2 = L1_2
        L15_2 = true
        L13_2(L14_2, L15_2)
        L5_2.right = true
      end
    end
    L13_2 = L1_2.position
    L13_2 = L13_2[1]
    L14_2 = L11_2.position
    L14_2 = L14_2[1]
    if L13_2 < L14_2 then
      L13_2 = L5_2.left
      if not L13_2 then
        L13_2 = L2_1
        L14_2 = L1_2
        L15_2 = false
        L13_2(L14_2, L15_2)
        L5_2.left = true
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
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.self_camp
  if L4_2 == L5_2 then
    L4_2 = A2_2.def
    L4_2 = L4_2.unit_type
    L5_2 = Constants
    L5_2 = L5_2.unit_type
    L5_2 = L5_2.hero
    if L4_2 == L5_2 then
      L4_2 = A2_2.config
      L4_2 = L4_2.is_summoned
      if not L4_2 then
        L4_2 = A1_2.active_in_battle
        if L4_2 then
          L4_2 = A1_2.dead_units_count
          L5_2 = L0_1
          if L4_2 < L5_2 then
            L5_2 = L3_2
            L4_2 = L3_2.is_alive
            L4_2 = L4_2(L5_2)
            if L4_2 then
              L4_2 = A1_2.dead_units_count
              L4_2 = L4_2 + 1
              A1_2.dead_units_count = L4_2
              L4_2 = L3_1
              L5_2 = A1_2
              L4_2(L5_2)
            end
          end
        end
        L4_2 = A1_2.active_in_battle
        if not L4_2 then
          L5_2 = A1_2
          L4_2 = A1_2.activate
          L4_2(L5_2)
          L4_2 = A1_2.active_in_battle
          if L4_2 then
            A1_2.dead_units_count = 1
          end
        end
      end
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L3_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_Hound_bullet_rings"
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.on_unit_die
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.on_unit_die = L8_1
L7_1 = relic
L7_1.update_all_time = true
L7_1 = relic
L7_1.dead_units_count = 0
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
