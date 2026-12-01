local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.unit
  A0_2.update_all_time = nil
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L4_2 = {}
  L5_2 = A0_2.unit
  L5_2 = L5_2.buff_effects
  L5_2 = L5_2.enchanted
  L6_2 = A0_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L8_2 = L2_2.opp_camp
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = L9_2.config
    L10_2 = L10_2.relic_untargetable
    if L10_2 then
    else
      L11_2 = L9_2
      L10_2 = L9_2.is_out_of_view
      L10_2 = L10_2(L11_2)
      if L10_2 then
      else
        if L5_2 then
          L10_2 = A0_2.unit
          if L9_2 == L10_2 then
        end
        else
          L10_2 = L9_2.config
          L10_2 = L10_2.is_boss
          if L10_2 then
          else
            L10_2 = L9_2.buff_effects
            L10_2 = L10_2.invincible
            if L10_2 then
              L10_2 = table
              L10_2 = L10_2.insert
              L11_2 = L4_2
              L12_2 = L9_2
              L10_2(L11_2, L12_2)
            else
              L10_2 = table
              L10_2 = L10_2.insert
              L11_2 = L3_2
              L12_2 = L9_2
              L10_2(L11_2, L12_2)
            end
          end
        end
      end
    end
  end
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = A0_2
    L11_2 = A0_2.get_random_target
    L13_2 = L4_2
    L11_2, L12_2 = L11_2(L12_2, L13_2)
    if not L11_2 then
      L14_2 = A0_2
      L13_2 = A0_2.get_random_target
      L15_2 = L3_2
      L13_2, L14_2 = L13_2(L14_2, L15_2)
      L12_2 = L14_2
      L11_2 = L13_2
      if not L11_2 then
        return
      else
        L13_2 = table
        L13_2 = L13_2.remove
        L14_2 = L3_2
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    else
      L13_2 = table
      L13_2 = L13_2.remove
      L14_2 = L4_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
    L14_2 = L11_2
    L13_2 = L11_2.remove_invincibility_buff
    L13_2(L14_2)
    L13_2 = {}
    L14_2 = Constants
    L14_2 = L14_2.damage_type
    L14_2 = L14_2.holy
    L13_2.damage_type = L14_2
    L13_2.field = "hp"
    L13_2.source = L2_2
    L15_2 = A0_2
    L14_2 = A0_2.get_arg0
    L14_2 = L14_2(L15_2)
    L13_2.amount = L14_2
    L15_2 = A0_2
    L14_2 = A0_2.do_damage
    L16_2 = L11_2
    L17_2 = L13_2
    L14_2(L15_2, L16_2, L17_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroAtaman_epic_1_sp3_area
  L3_2(L4_2, L5_2)
end

L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.update
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.update = L4_1
L3_1 = relic
L4_1 = {}
L5_1 = {}
L5_1.time = 0.5
L5_1.name = "wait"
L6_1 = {}
L6_1.time = 0
L6_1.name = "activate"
L6_1.on_start = L1_1
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.stages = L4_1
