local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.active_in_battle
    if not L4_2 then
      L4_2 = A2_2
      L5_2 = A2_2.is_a
      if L5_2 then
        L5_2 = A2_2.is_a
        L6_2 = Buff
        L5_2 = L5_2[L6_2]
        if L5_2 then
          goto lbl_27
        end
      end
      L5_2 = Buff
      L6_2 = A2_2
      L7_2 = A1_2
      L8_2 = A3_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L4_2 = L5_2
      ::lbl_27::
      L6_2 = L4_2
      L5_2 = L4_2.has_negative_controll_effect
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = relic
        L6_2 = L5_2
        L5_2 = L5_2.activate
        L5_2(L6_2)
      end
    end
    L4_2 = true
    return L4_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
    return
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affected_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = Engine
    L7_2 = L7_2.calc_distance_sq
    L8_2 = L6_2.position
    L9_2 = A1_2.position
    L7_2 = L7_2(L8_2, L9_2)
    L7_2 = L7_2 ^ 0.5
    L8_2 = A1_2.aoe
    if L7_2 < L8_2 then
      L8_2 = A1_2.affected_unit
      L8_2 = L8_2[L6_2]
      if not L8_2 then
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = Defs
        L9_2 = L9_2.buffs
        L9_2 = L9_2.by_id
        L10_2 = A1_2.buff
        L9_2 = L9_2[L10_2]
        L10_2 = L6_2
        L11_2 = A1_2.unit
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L8_2.area = A1_2
        L9_2 = A1_2.time
        L8_2.timer = L9_2
        L9_2 = override_method
        L10_2 = L8_2.on_removed
        L11_2 = L4_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_removed = L9_2
        L9_2 = override_method
        L10_2 = L8_2.on_added
        L11_2 = L3_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_added = L9_2
        L10_2 = L6_2
        L9_2 = L6_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
      end
    else
      L8_2 = A1_2.affected_unit
      L8_2 = L8_2[L6_2]
      if L8_2 then
        L9_2 = L6_2
        L8_2 = L6_2.remove_buff
        L10_2 = A1_2.affected_unit
        L10_2 = L10_2[L6_2]
        L8_2(L9_2, L10_2)
        L8_2 = A1_2.affected_unit
        L8_2[L6_2] = nil
      end
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2)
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

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L7_1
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
    L5_2 = A0_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L7_2 = A0_2
    L6_2 = A0_2.get_arg0
    L6_2 = L6_2(L7_2)
    L7_2 = common
    L7_2 = L7_2.copy
    L8_2 = L4_2.position
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L9_2 = L2_2.self_camp
    L9_2 = -L9_2
    L8_2.affect_camp = L9_2
    L8_2.position = L7_2
    L8_2.effect_scale = 0.14
    L8_2.effect = "HeroLizard_epic_1#animation_HeroLizard_epic_1_sp2_goal"
    L9_2 = L6_2 + 1
    L8_2.interval = L9_2
    L8_2.time = L6_2
    L9_2 = {}
    L9_2.aoe = L5_2
    L10_2 = L2_2.self_camp
    L10_2 = -L10_2
    L9_2.affected_camp = L10_2
    L10_2 = A0_2.def
    L10_2 = L10_2.skill
    L10_2 = L10_2.buff
    L10_2 = L10_2.id
    L9_2.buff = L10_2
    L10_2 = L0_1.create
    L11_2 = L2_2
    L12_2 = L8_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = override_method
    L12_2 = L10_2.update
    L13_2 = L5_1
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.update = L11_2
    L11_2 = override_method
    L12_2 = L10_2.terminate
    L13_2 = L6_1
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.terminate = L11_2
    L11_2 = {}
    L10_2.affected_unit = L11_2
    L11_2 = L2_2.battle
    L12_2 = L11_2
    L11_2 = L11_2.add_area
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroLizard_epic_1_sp2_goal
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.apply_start_change
L13_1 = L2_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "apply"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
