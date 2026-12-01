local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = {}
  L3_2 = {}
  L4_2 = A0_2.unit
  L4_2 = L4_2.buff_effects
  L4_2 = L4_2.enchanted
  L5_2 = A0_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = L1_2.opp_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.config
    L9_2 = L9_2.relic_untargetable
    if L9_2 then
    else
      L10_2 = L8_2
      L9_2 = L8_2.is_out_of_view
      L9_2 = L9_2(L10_2)
      if L9_2 then
      else
        if L4_2 then
          L9_2 = A0_2.unit
          if L8_2 == L9_2 then
        end
        else
          L9_2 = L8_2.config
          L9_2 = L9_2.is_boss
          if L9_2 then
          else
            L9_2 = L8_2.buff_effects
            L9_2 = L9_2.invincible
            if L9_2 then
              L9_2 = table
              L9_2 = L9_2.insert
              L10_2 = L3_2
              L11_2 = L8_2
              L9_2(L10_2, L11_2)
            else
              L9_2 = table
              L9_2 = L9_2.insert
              L10_2 = L2_2
              L11_2 = L8_2
              L9_2(L10_2, L11_2)
            end
          end
        end
      end
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_random_target
  L7_2 = L3_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L8_2 = A0_2
    L7_2 = A0_2.get_random_target
    L9_2 = L2_2
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    L6_2 = L8_2
    L5_2 = L7_2
    if not L5_2 then
      return
    end
  end
  L8_2 = L5_2
  L7_2 = L5_2.add_effect
  L9_2 = {}
  L10_2 = Defs
  L10_2 = L10_2.effects
  L10_2 = L10_2.by_name
  L10_2 = L10_2.Dawn_blue_explosion
  L9_2.def = L10_2
  L9_2.external = true
  L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.remove_invincibility_buff
  L7_2(L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.remove_positive_buffs
  L7_2(L8_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.tick_time = 0
  L3_2 = A1_2
  L2_2 = A1_2.get_arg0
  L2_2 = L2_2(L3_2)
  A1_2.relic_tick_time = L2_2
  A1_2.update_all_time = true
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    A1_2.update_all_time = nil
    return
  end
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.relic_tick_time
  if L3_2 > L4_2 then
    L3_2 = A1_2.active_in_battle
    if L3_2 then
      L3_2 = L0_1
      L4_2 = A1_2
      L3_2(L4_2)
    else
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.relic_tick_time
    L3_2 = L3_2 - L4_2
    A1_2.tick_time = L3_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L0_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Dawn_blue_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.apply_start_change
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.update
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
