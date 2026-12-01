local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 10

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = common
    L2_2 = L2_2.wraptable
    L3_2 = assert
    L4_2 = A0_2.def
    L4_2 = L4_2.skill
    L4_2 = L4_2.buff
    L3_2 = L3_2(L4_2)
    L4_2 = {}
    L5_2 = L1_2.attribs
    L5_2 = L5_2.PHYSICAL_ARMOR
    L5_2 = L5_2 * 0.1
    L4_2.PHYSICAL_ARMOR = L5_2
    L5_2 = L1_2.attribs
    L5_2 = L5_2.MAGIC_RESISTANCE
    L5_2 = L5_2 * 0.1
    L4_2.MAGIC_RESISTANCE = L5_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = Buff
    L3_2 = L3_2.create
    L4_2 = L2_2
    L5_2 = L1_2
    L6_2 = L1_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L5_2 = L1_2
    L4_2 = L1_2.add_buff
    L6_2 = L3_2
    L7_2 = L1_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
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
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
  L5_2 = A1_2.tick_time
  if L5_2 then
    L5_2 = A1_2.tick_time
    L5_2 = L5_2 + A2_2
    A1_2.tick_time = L5_2
    L5_2 = A1_2.tick_time
    L6_2 = L0_1
    if L5_2 >= L6_2 then
      L5_2 = A1_2.triggered_counter
      L7_2 = A1_2
      L6_2 = A1_2.get_arg0
      L6_2 = L6_2(L7_2)
      if not (L5_2 >= L6_2) then
        L5_2 = A1_2.unit
        L6_2 = L5_2
        L5_2 = L5_2.is_alive
        L5_2 = L5_2(L6_2)
        if L5_2 then
          goto lbl_47
        end
      end
      A1_2.update_all_time = false
      do return end
      goto lbl_53
      ::lbl_47::
      L5_2 = L1_1
      L6_2 = A1_2
      L5_2(L6_2)
      L5_2 = A1_2.triggered_counter
      L5_2 = L5_2 + 1
      A1_2.triggered_counter = L5_2
      ::lbl_53::
      L5_2 = A1_2.tick_time
      L6_2 = L0_1
      L5_2 = L5_2 - L6_2
      A1_2.tick_time = L5_2
    end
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
  A0_2.update_all_time = true
  A0_2.tick_time = 0
  A0_2.triggered_counter = 1
  L3_2 = L1_1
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
  L5_2 = L5_2.HeroBladesKing_ult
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
