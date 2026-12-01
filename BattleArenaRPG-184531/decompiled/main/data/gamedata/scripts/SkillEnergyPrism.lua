local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = 45

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2.tick
  L5_2 = L3_2.tick_interval
  L4_2 = L4_2 * L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L5_2 = L2_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.mp = L4_2
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = A0_3.unit
    L2_3 = L1_3
    L1_3 = L1_3.is_alive
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      return
    end
    L1_3 = A0_3.unit
    L1_3 = L1_3.mp
    L2_3 = A0_3.mp
    L1_3 = L1_3 + L2_3
    L2_3 = A0_3.unit
    L3_3 = L2_3
    L2_3 = L2_3.set_mp
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 == 0 then
      L3_3 = A0_3.unit
      L4_3 = L3_3
      L3_3 = L3_3.add_info_popup
      L5_3 = {}
      L5_3.field = "mp"
      L5_3.key = "battle.popup.energy_max"
      L3_3(L4_3, L5_3)
    else
      L3_3 = A0_3.unit
      L4_3 = L3_3
      L3_3 = L3_3.add_info_popup
      L5_3 = {}
      L5_3.field = "mp"
      L6_3 = "+"
      L7_3 = math
      L7_3 = L7_3.ceil
      L8_3 = L2_3
      L7_3 = L7_3(L8_3)
      L6_3 = L6_3 .. L7_3
      L5_3.str = L6_3
      L3_3(L4_3, L5_3)
    end
  end
  
  L3_2.restore_energy = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.add_buff
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L2_2.buff_effects
  L4_2 = L4_2.enchanted
  L5_2 = L2_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = L2_2.opp_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    if L4_2 and L8_2 == L2_2 then
    else
      function L9_2(A0_3, A1_3, ...)
        local L2_3, L3_3, L4_3
        
        L2_3 = A0_3
        L3_3 = A1_3
        L4_3 = ...
        L2_3(L3_3, L4_3)
        L2_3 = L3_2
        if L2_3 then
          L2_3 = L3_2
          L3_3 = L2_3
          L2_3 = L2_3.restore_energy
          L2_3(L3_3)
        end
      end
      
      L10_2 = override_method
      L11_2 = L8_2.cast_manual_skill
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      L8_2.cast_manual_skill = L10_2
    end
  end
end

L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.update
L6_1 = L1_1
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
L6_1.on_start = L2_1
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.stages = L4_1
