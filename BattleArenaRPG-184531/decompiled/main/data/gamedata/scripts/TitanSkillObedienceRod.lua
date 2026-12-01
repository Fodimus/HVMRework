local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2)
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
              L8_2 = L8_2.titan
              if L7_2 ~= L8_2 then
              else
                L7_2 = L6_2.def
                L7_2 = L7_2.role
                L8_2 = Constants
                L8_2 = L8_2.unit_role
                L8_2 = L8_2.killer
                if L7_2 == L8_2 then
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

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.titan_relic_11_trigger
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = {}
      L4_2 = Constants
      L4_2 = L4_2.damage_type
      L4_2 = L4_2.holy
      L3_2.damage_type = L4_2
      L3_2.field = "mp"
      L3_2.source = A1_2
      L4_2 = A1_2.titan_relic_11_trigger
      L4_2 = L4_2.attribs
      L4_2 = L4_2.MP
      L3_2.amount = L4_2
      L4_2 = relic
      L5_2 = L4_2
      L4_2 = L4_2.do_damage
      L6_2 = A1_2.titan_relic_11_trigger
      L7_2 = L3_2
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.unit
    L2_2.titan_relic_11_trigger = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  if A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_apply_icon
    L3_2(L4_2)
  end
  L3_2 = L0_1
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  if not L4_2 and L3_2 then
    L5_2 = L3_2[1]
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.get_random_target
      L7_2 = L3_2
      L5_2 = L5_2(L6_2, L7_2)
      L4_2 = L5_2
    end
  end
  if L4_2 then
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
    L8_2 = L4_2
    L9_2 = L2_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = override_method
    L8_2 = L6_2.on_removed
    L9_2 = L2_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.on_removed = L7_2
    L8_2 = L4_2
    L7_2 = L4_2.add_buff
    L9_2 = L6_2
    L10_2 = L2_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
      L2_2 = relic
      L2_2.trigger_counter = 1
      return
    end
  end
  L2_2 = relic
  L2_2 = L2_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  if not (L2_2 <= L3_2) then
    L3_2 = relic
    L3_2 = L3_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_33
    end
  end
  do return end
  ::lbl_33::
  L3_2 = L3_1
  L4_2 = relic
  L5_2 = true
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L4_2 = relic
  L4_2 = L4_2.trigger_counter
  L4_2 = L4_2 + 1
  L3_2.trigger_counter = L4_2
end

function L5_1(A0_2, A1_2)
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
    L6_2 = L4_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1
  L3_2 = A0_2
  L4_2 = nil
  L2_2(L3_2, L4_2)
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
  L5_2 = L5_2.HeroHeartbreaker_heart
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
L11_1 = L5_1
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
