local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 3
L1_1 = 3
L2_1 = 0.5
L3_1 = 120
L4_1 = 3
L5_1 = 524
L6_1 = require
L7_1 = "model.battle.buffs.retract"
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.knockback_timer
  if L3_2 then
    L3_2 = A1_2.knockback_timer
    L3_2 = L3_2 + A2_2
    A1_2.knockback_timer = L3_2
    L3_2 = A1_2.knockback_timer
    L4_2 = L4_1
    if L3_2 >= L4_2 then
      L3_2 = A1_2.unit
      L4_2 = {}
      L5_2 = Defs
      L5_2 = L5_2.effects
      L5_2 = L5_2.by_name
      L5_2 = L5_2.BossShipGuard_explosion
      L4_2.def = L5_2
      L4_2.external = true
      L6_2 = L3_2
      L5_2 = L3_2.add_effect
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      L5_2 = {}
      L6_2 = Constants
      L6_2 = L6_2.damage_type
      L6_2 = L6_2.holy
      L5_2.damage_type = L6_2
      L5_2.field = "hp"
      L5_2.source = L3_2
      L7_2 = A1_2
      L6_2 = A1_2.get_arg0
      L6_2 = L6_2(L7_2)
      L5_2.amount = L6_2
      L6_2 = ipairs
      L7_2 = A1_2.target_list
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L12_2 = A1_2
        L11_2 = A1_2.do_damage
        L13_2 = L10_2
        L14_2 = L5_2
        L11_2(L12_2, L13_2, L14_2)
        L11_2 = L3_2.position
        L11_2 = L11_2[1]
        L12_2 = L10_2.position
        L12_2 = L12_2[1]
        if L11_2 > L12_2 then
          L11_2 = -1
          if L11_2 then
            goto lbl_54
          end
        end
        L11_2 = 1
        ::lbl_54::
        L13_2 = L10_2
        L12_2 = L10_2.hurt
        L12_2(L13_2)
        L13_2 = L10_2
        L12_2 = L10_2.knock_up
        L14_2 = L2_1
        L15_2 = Engine
        L15_2 = L15_2.vec_mult
        L16_2 = {}
        L17_2 = L11_2
        L18_2 = 0
        L16_2[1] = L17_2
        L16_2[2] = L18_2
        L17_2 = L3_1
        L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2)
        L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      end
      A1_2.update_all_time = nil
      A1_2.knockback_timer = nil
      L6_2 = {}
      A1_2.target_list = L6_2
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A2_2.def
  L3_2 = L3_2.no_retraction
  L5_2 = A2_2
  L4_2 = A2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if not L3_2 and not L4_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L5_1
    L5_2 = L5_2[L6_2]
    L6_2 = L6_1.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = A1_2
    L10_2 = 70
    L11_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.target_list
    L9_2 = A2_2
    L7_2(L8_2, L9_2)
  end
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_boss = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = L1_1
  L5_2 = #L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_random_target
    L10_2 = L2_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_1
    L11_2 = A0_2
    L12_2 = L1_2
    L13_2 = L8_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = table
    L10_2 = L10_2.remove
    L11_2 = L2_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  A0_2.knockback_timer = 0
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.self_camp
  L4_2 = A2_2.def
  L4_2 = L4_2.unit_type
  L5_2 = Constants
  L5_2 = L5_2.unit_type
  L5_2 = L5_2.hero
  L4_2 = A2_2.config
  L4_2 = L4_2.is_summoned
  L4_2 = L4_2 == L5_2 and L4_2
  if L4_2 then
    L5_2 = A1_2.knockback_timer
    if not L5_2 then
      L5_2 = A1_2.active_in_battle
      if L5_2 then
        L5_2 = A1_2.trigger_counter
        L6_2 = L0_1
        if L5_2 < L6_2 then
          L6_2 = L3_2
          L5_2 = L3_2.is_alive
          L5_2 = L5_2(L6_2)
          if L5_2 then
            L5_2 = A1_2.trigger_counter
            L5_2 = L5_2 + 1
            A1_2.trigger_counter = L5_2
            L5_2 = L9_1
            L6_2 = A1_2
            L5_2(L6_2)
          end
        end
      end
      L5_2 = A1_2.active_in_battle
      if not L5_2 then
        L6_2 = A1_2
        L5_2 = A1_2.activate
        L5_2(L6_2)
        L5_2 = A1_2.active_in_battle
        if L5_2 then
          A1_2.trigger_counter = 1
        end
      end
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L12_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.BossShipGuard_explosion
  L3_2(L4_2, L5_2)
end

L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.preload_resources
L16_1 = L12_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.preload_resources = L14_1
L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.on_unit_die
L16_1 = L10_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.on_unit_die = L14_1
L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.update
L16_1 = L7_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.update = L14_1
L13_1 = relic
L13_1.update_all_time = true
L13_1 = relic
L14_1 = {}
L13_1.target_list = L14_1
L13_1 = relic
L13_1.trigger_counter = 0
L13_1 = relic
L14_1 = {}
L15_1 = {}
L15_1.time = 0.5
L15_1.name = "wait"
L16_1 = {}
L16_1.time = 0
L16_1.name = "activate"
L16_1.on_start = L11_1
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.stages = L14_1
