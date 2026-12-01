local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = hero
L0_1.sentinel_island_boss = true

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L6_2 = A1_2
  L5_2 = A1_2.affected_camp
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L8_2 = L6_2
    L7_2 = L6_2.freeze
    L7_2(L8_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = L4_2.battle
    L5_2 = L5_2.stage_rect
    L5_2 = L5_2.maxX
    L5_2 = L5_2 * 0.5
    L7_2 = L4_2
    L6_2 = L4_2.get_init_dir
    L6_2 = L6_2(L7_2)
    L7_2 = L4_2.position
    L8_2 = 480 * L6_2
    L8_2 = L5_2 - L8_2
    L7_2[1] = L8_2
    L7_2 = 1.4
    L8_2 = L5_2
    L9_2 = A1_2.target
    if L9_2 then
      L9_2 = A1_2.target
      L10_2 = L9_2
      L9_2 = L9_2.is_alive
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L9_2 = math
        L9_2 = L9_2.abs
        L10_2 = L4_2.position
        L10_2 = L10_2[1]
        L11_2 = A1_2.target
        L11_2 = L11_2.position
        L11_2 = L11_2[1]
        L10_2 = L10_2 - L11_2
        L9_2 = L9_2(L10_2)
        L8_2 = L9_2 - 90
      end
    end
    L9_2 = L8_2 / L7_2
    L10_2 = L4_2.walk_velocity
    L11_2 = L9_2 * L6_2
    L10_2[1] = L11_2
    L11_2 = L4_2
    L10_2 = L4_2.update_velocity
    L10_2(L11_2)
  else
    L5_2 = A1_2.attack_counter
    if L5_2 == 2 then
      L5_2 = {}
      L6_2 = 0
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2.walk_velocity = L5_2
      L6_2 = L4_2
      L5_2 = L4_2.update_velocity
      L5_2(L6_2)
    else
      L5_2 = A1_2.attack_counter
      if L5_2 == 3 then
        L5_2 = A1_2.def
        L5_2 = L5_2.script_args
        L5_2 = L5_2[1]
        L5_2 = L5_2 / 100
        L6_2 = L4_2.attribs
        L6_2 = L6_2.HP
        L6_2 = L6_2 * L5_2
        L7_2 = math
        L7_2 = L7_2.max
        L8_2 = 0
        L9_2 = L4_2.hp
        L9_2 = L9_2 - L6_2
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 < 1 then
          L7_2 = 1
          L6_2 = L4_2.hp
          L4_2.need_death = true
        end
        L9_2 = L4_2
        L8_2 = L4_2.set_hp
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
        L9_2 = L4_2
        L8_2 = L4_2.add_info_popup
        L10_2 = {}
        L10_2.field = "hp"
        L11_2 = math
        L11_2 = L11_2.modf
        L12_2 = L6_2
        L11_2 = L11_2(L12_2)
        L10_2.str = L11_2
        L8_2(L9_2, L10_2)
        L8_2 = A0_2
        L9_2 = A1_2
        L10_2 = A2_2
        L11_2 = A3_2
        L8_2(L9_2, L10_2, L11_2)
        L8_2 = A1_2.unit
        L8_2 = L8_2.battle
        L9_2 = L8_2
        L8_2 = L8_2.foreach_alive_unit
        L11_2 = A1_2
        L10_2 = A1_2.affected_camp
        L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
        L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
        for L11_2 in L8_2, L9_2, L10_2 do
          L13_2 = L11_2
          L12_2 = L11_2.unfreeze
          L12_2(L13_2)
        end
      end
    end
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = false
  L2_2 = ipairs
  L3_2 = A0_2.def
  L3_2 = L3_2.tags
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 == "unholy" or L6_2 == "robot" then
      L1_2 = true
    end
  end
  return L1_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = L2_1
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = 251
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  else
    L6_2 = A2_2
    L5_2 = A2_2.add_immune_popup
    L5_2(L6_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.need_death
  if L2_2 then
    L2_2 = A1_2.unit
    L3_2 = L2_2
    L2_2 = L2_2.do_die
    L2_2(L3_2)
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ipairs
  L4_2 = A1_2.buff_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.id
    if L8_2 == 152 then
      A1_2.uncontroll = true
    else
      A1_2.uncontroll = false
    end
  end
  L3_2 = A1_2.uncontroll
  if not L3_2 then
    L3_2 = 152
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L6_2 = A1_2
    L5_2 = A1_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.position
  L2_2[2] = 30
end

L7_1 = hero
L8_1 = override_method
L9_1 = hero
L9_1 = L9_1.update
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = hero
L8_1 = override_method
L9_1 = hero
L9_1 = L9_1.reset
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.reset = L8_1
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.BossCentaurGuard_atk3
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.start
  L10_1 = L0_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.start = L8_1
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L1_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
  L8_1 = override_method
  L9_1 = L7_1.finish
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.finish = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.BossCentaurGuard_atk5
if L8_1 then
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_buff
  L11_1 = 251
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
end
