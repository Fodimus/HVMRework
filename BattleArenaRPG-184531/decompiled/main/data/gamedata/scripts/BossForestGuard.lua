local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = hero
L0_1.sentinel_island_boss = true

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = false
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A0_2.def
  L4_2 = L4_2.tags
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 == "fly" then
      L1_2 = true
    end
  end
  return L1_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = nil
  L4_2 = A2_2.buff_effects
  L4_2 = L4_2.frozen
  if L4_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.skills
    L4_2 = L4_2.BossForestGuard_ice
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_at
    L7_2 = A2_2.position
    L5_2(L6_2, L7_2)
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
  else
    L4_2 = L0_1
    L5_2 = A2_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A2_2
      L4_2 = A2_2.remove_all_buffs
      L4_2(L5_2)
      L4_2 = 66
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L5_2 = L5_2[L4_2]
      L6_2 = Buff
      L6_2 = L6_2.create
      L7_2 = L5_2
      L8_2 = A2_2
      L9_2 = A1_2.unit
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L3_2 = L6_2
      L7_2 = A2_2
      L6_2 = A2_2.add_buff
      L8_2 = L5_2
      L9_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2)
    else
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L4_2 = L4_2(L5_2, L6_2)
      L3_2 = L4_2
    end
  end
  return L3_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = nil
  L4_2 = L0_1
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = ipairs
    L5_2 = A2_2.buff_list
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.def
      L9_2 = L9_2.id
      if L9_2 == 151 then
        L3_2 = L8_2
      end
    end
    if not L3_2 then
      L4_2 = 151
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L5_2 = L5_2[L4_2]
      L7_2 = A2_2
      L6_2 = A2_2.add_buff
      L8_2 = L5_2
      L9_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A2_2.casting
  if L4_2 then
    return
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.dying_timer
  if not L3_2 then
    A1_2.dying_timer = 3
  end
  L3_2 = A1_2.dying_timer
  L3_2 = L3_2 - A2_2
  A1_2.dying_timer = L3_2
  L3_2 = A1_2.dying_timer
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      A1_2.dying_timer = 1
      L3_2 = A1_2.skills
      L3_2 = L3_2.BossForestGuard_atk5
      if L3_2 then
        L4_2 = A1_2.battle
        L5_2 = L4_2
        L4_2 = L4_2.foreach_alive_unit
        L7_2 = L3_2
        L6_2 = L3_2.affected_camp
        L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
        L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
        for L7_2 in L4_2, L5_2, L6_2 do
          L8_2 = L7_2.buff_effects
          L8_2 = L8_2.frozen
          if not L8_2 then
            L8_2 = L0_1
            L9_2 = L7_2
            L8_2 = L8_2(L9_2)
            if not L8_2 then
              L8_2 = A1_2.current_skill
              if L8_2 then
                L8_2 = A1_2.current_skill
                L8_2 = L8_2.def
                L8_2 = L8_2.id
                L9_2 = L3_2.def
                L9_2 = L9_2.id
                if L8_2 ~= L9_2 then
                  L8_2 = A1_2.current_skill
                  L9_2 = L8_2
                  L8_2 = L8_2.interrupt
                  L8_2(L9_2)
                end
              end
              L9_2 = A1_2
              L8_2 = A1_2.cast_skill
              L10_2 = L3_2
              L11_2 = L7_2
              L8_2(L9_2, L10_2, L11_2)
              break
            end
          end
        end
      end
    end
  end
  L3_2 = A1_2.uncontroll
  if not L3_2 then
    A1_2.uncontroll = true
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.position
  L2_2[1] = 680
end

function L6_1(A0_2, A1_2, A2_2)
  A1_2.collide = false
end

L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.BossForestGuard_atk
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_buff
  L10_1 = 66
  L8_1(L9_1, L10_1)
  L8_1 = override_method
  L9_1 = L7_1.create_buff
  L10_1 = L1_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.create_buff = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.BossForestGuard_atk2
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.create_buff
  L11_1 = L1_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_buff = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.BossForestGuard_atk5
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_buff
  L12_1 = 151
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L2_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
  L10_1 = hero
  L11_1 = override_method
  L12_1 = hero
  L12_1 = L12_1.cast_skill
  L13_1 = L3_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.cast_skill = L11_1
end
L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.update
L13_1 = L4_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.reset
L13_1 = L5_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.reset = L11_1
L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.process_collide
L13_1 = L6_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.process_collide = L11_1
