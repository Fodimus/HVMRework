local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  L2_2 = L2_2.active_in_battle
  if not L2_2 then
    L2_2 = relic
    L3_2 = L2_2
    L2_2 = L2_2.activate
    L2_2(L3_2)
    return
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L0_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.funnel_effect_508
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.funnel_effect_508
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 0
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L3_2 = A1_2
  L2_2 = A1_2.add_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.battle
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.battle
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.add_effect
    L4_2 = {}
    L5_2 = Defs
    L5_2 = L5_2.effects
    L5_2 = L5_2.by_name
    L5_2 = L5_2.TitanBones_funnel
    L4_2.def = L5_2
    L5_2 = A1_2.position
    L4_2.origin = L5_2
    L5_2 = A1_2.direction
    L4_2.dir = L5_2
    L2_2 = L2_2(L3_2, L4_2)
    A1_2.funnel_effect_508 = L2_2
  end
  L2_2 = Buff
  L2_2 = L2_2.create
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.buff
  L4_2 = A1_2
  L5_2 = A0_2.unit
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = override_method
  L4_2 = L2_2.on_removed
  L5_2 = L2_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.on_removed = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.add_buff
  L5_2 = L2_2
  L6_2 = A0_2.unit
  L3_2(L4_2, L5_2, L6_2)
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2.def
  L2_2 = L2_2.tags
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 == "hunter" then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = A0_2.unit
  L2_2 = L2_2.buff_effects
  L2_2 = L2_2.enchanted
  L3_2 = A0_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A0_2.unit
  L5_2 = L5_2.self_camp
  L5_2 = -L5_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L6_2.config
    L7_2 = L7_2.relic_untargetable
    if L7_2 then
    else
      L8_2 = L6_2
      L7_2 = L6_2.is_out_of_view
      L7_2 = L7_2(L8_2)
      if L7_2 then
      else
        if L2_2 then
          L7_2 = A0_2.unit
          if L6_2 == L7_2 then
        end
        else
          L7_2 = L6_2.config
          L7_2 = L7_2.is_summoned
          if L7_2 then
          else
            L7_2 = L6_2.config
            L7_2 = L7_2.is_boss
            if L7_2 then
            else
              L7_2 = L6_2.def
              L7_2 = L7_2.unit_type
              L8_2 = Constants
              L8_2 = L8_2.unit_type
              L8_2 = L8_2.hero
              if L7_2 ~= L8_2 then
              else
                L7_2 = L4_1
                L8_2 = L6_2
                L7_2 = L7_2(L8_2)
                if L7_2 then
                  L7_2 = nil
                  L8_2 = L6_2
                  return L7_2, L8_2
                else
                  L7_2 = table
                  L7_2 = L7_2.insert
                  L8_2 = L1_2
                  L9_2 = L6_2
                  L7_2(L8_2, L9_2)
                end
              end
            end
          end
        end
      end
    end
  end
  L3_2 = L1_2
  L4_2 = nil
  return L3_2, L4_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L5_1
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  if not L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_random_target
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
    if not L4_2 then
      return
    end
  end
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.damage_type
  L6_2 = L6_2.holy
  L5_2.damage_type = L6_2
  L5_2.field = "hp"
  L5_2.source = L2_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.amount = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.do_damage
  L8_2 = L4_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L4_2
  L6_2 = L4_2.is_alive
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = L3_1
    L7_2 = A0_2
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
  end
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.TitanBones_funnel
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L1_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
