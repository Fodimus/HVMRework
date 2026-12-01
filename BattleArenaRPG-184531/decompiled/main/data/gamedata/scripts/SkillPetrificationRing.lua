local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  L4_2 = {}
  L5_2 = A0_2.buff_effects
  L5_2 = L5_2.enchanted
  L6_2 = A0_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L8_2 = A1_2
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
      elseif L5_2 and L9_2 == A0_2 then
      else
        L10_2 = L9_2.config
        L10_2 = L10_2.is_summoned
        if L10_2 then
          L10_2 = L3_2.is_summoned
          if L10_2 then
        end
        else
          L10_2 = L9_2.config
          L10_2 = L10_2.is_boss
          if L10_2 then
          else
            L10_2 = L3_2.unit_type
            if L10_2 then
              L10_2 = L9_2.def
              L10_2 = L10_2.unit_type
              L11_2 = L3_2.unit_type
              if L10_2 ~= L11_2 then
            end
            else
              L10_2 = L3_2.unit_type_not
              if L10_2 then
                L10_2 = L9_2.def
                L10_2 = L10_2.unit_type
                L11_2 = L3_2.unit_type_not
                if L10_2 == L11_2 then
              end
              else
                L10_2 = L3_2.exclude_target
                if L10_2 then
                  L10_2 = L3_2.exclude_target
                  if L9_2 == L10_2 then
                end
                else
                  L10_2 = table
                  L10_2 = L10_2.insert
                  L11_2 = L4_2
                  L12_2 = L9_2
                  L10_2(L11_2, L12_2)
                end
              end
            end
          end
        end
      end
    end
  end
  return L4_2
end

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L0_1
  L3_2 = L1_2
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L6_2 = Constants
  L6_2 = L6_2.unit_type
  L6_2 = L6_2.hero
  L5_2.unit_type = L6_2
  L6_2 = A0_2.trigger_unit
  L5_2.exclude_target = L6_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = assert
    L7_2 = A0_2.def
    L7_2 = L7_2.skill
    L7_2 = L7_2.buff
    L6_2 = L6_2(L7_2)
    L7_2 = {}
    L9_2 = A0_2
    L8_2 = A0_2.get_arg0
    L8_2 = L8_2(L9_2)
    L7_2.time = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = L3_2
    L9_2 = L1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = L3_2
    L7_2 = L3_2.add_buff
    L9_2 = L6_2
    L10_2 = L1_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = {}
    L8_2 = Constants
    L8_2 = L8_2.damage_type
    L8_2 = L8_2.holy
    L7_2.damage_type = L8_2
    L7_2.field = "mp"
    L7_2.source = L1_2
    L8_2 = L3_2.mp
    L7_2.amount = L8_2
    L9_2 = A0_2
    L8_2 = A0_2.do_damage
    L10_2 = L3_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.self_camp
  L4_2 = A2_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = relic
    L3_2 = L3_2.active_in_battle
    if not L3_2 then
      L3_2 = relic
      L3_2.trigger_unit = A2_2
      L3_2 = relic
      L4_2 = L3_2
      L3_2 = L3_2.activate
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.handle_unit_ult_casting_event
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.handle_unit_ult_casting_event = L3_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroPrincess_epic_4_sp3_ice
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.apply_start_change
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply_start_change = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
