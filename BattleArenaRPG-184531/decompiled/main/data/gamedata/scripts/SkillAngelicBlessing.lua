local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 100
L1_1 = 0.5
L2_1 = 4093

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.buff_effects
  L4_2 = L4_2.stun
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L4_2 = L3_2.relic_ban
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A1_2.caster
  L4_2 = A1_2.tick_time
  L4_2 = L4_2 + A2_2
  A1_2.tick_time = L4_2
  L4_2 = A1_2.tick_time
  L5_2 = L1_1
  if L4_2 >= L5_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.source_relic
      L5_2 = L4_2
      L4_2 = L4_2.search_camp_targets
      L6_2 = L3_2.opp_camp
      L7_2 = {}
      L7_2.enchanted = true
      L7_2.is_summoned = true
      L7_2.is_boss = true
      L8_2 = Constants
      L8_2 = L8_2.unit_type
      L8_2 = L8_2.hero
      L7_2.unit_type = L8_2
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L5_2 = ipairs
      L6_2 = L4_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = Engine
        L10_2 = L10_2.calc_distance_linear
        L11_2 = L9_2.position
        L12_2 = L3_2.position
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L0_1
        if L10_2 <= L11_2 then
          L11_2 = common
          L11_2 = L11_2.is_element_in_table
          L12_2 = A1_2.affected_units
          L13_2 = L9_2
          L11_2 = L11_2(L12_2, L13_2)
          if not L11_2 then
            L12_2 = L9_2
            L11_2 = L9_2.is_invulnerable
            L11_2 = L11_2(L12_2)
            if not L11_2 then
              L11_2 = common
              L11_2 = L11_2.wraptable
              L12_2 = assert
              L13_2 = Defs
              L13_2 = L13_2.buffs
              L13_2 = L13_2.by_id
              L14_2 = L2_1
              L13_2 = L13_2[L14_2]
              L12_2 = L12_2(L13_2)
              L13_2 = {}
              L13_2.not_need_mod = true
              L14_2 = A1_2.timer
              L13_2.time = L14_2
              L11_2 = L11_2(L12_2, L13_2)
              L12_2 = Buff
              L12_2 = L12_2.create
              L13_2 = L11_2
              L14_2 = L9_2
              L15_2 = L3_2
              L12_2 = L12_2(L13_2, L14_2, L15_2)
              L13_2 = L11_2.time
              L12_2.timer = L13_2
              L14_2 = L9_2
              L13_2 = L9_2.add_buff
              L15_2 = L12_2
              L16_2 = L3_2
              L13_2(L14_2, L15_2, L16_2)
              L13_2 = table
              L13_2 = L13_2.insert
              L14_2 = A1_2.affected_units
              L15_2 = L9_2
              L13_2(L14_2, L15_2)
            end
          end
        end
      end
      L5_2 = A1_2.tick_time
      L6_2 = L1_1
      L5_2 = L5_2 - L6_2
      A1_2.tick_time = L5_2
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.shield_value = L6_2
  L5_2.not_need_mod = true
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.green_sphere
  L5_2.effect = L6_2
  L5_2.effect_name = "green_sphere"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2.time
  L4_2.timer = L5_2
  L4_2.tick_time = 0
  L5_2 = {}
  L4_2.affected_units = L5_2
  L4_2.source_relic = A0_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.green_sphere
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroExorcist_smoke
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
L9_1 = L9_1.update
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "apply"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
