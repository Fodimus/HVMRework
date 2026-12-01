local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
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
      return
    end
  end
end

function L2_1(A0_2, A1_2)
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
    L6_2 = L1_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = A0_2.unit
  L3_2 = L2_2.buff_effects
  L3_2 = L3_2.enchanted
  L4_2 = L2_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = L2_2.self_camp
  L6_2 = -L6_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.config
    L8_2 = L8_2.relic_untargetable
    if L8_2 then
    else
      L9_2 = L7_2
      L8_2 = L7_2.is_out_of_view
      L8_2 = L8_2(L9_2)
      if L8_2 then
      elseif L3_2 and L7_2 == L2_2 then
      else
        L8_2 = L7_2.config
        L8_2 = L8_2.is_summoned
        if L8_2 then
        else
          L8_2 = L7_2.config
          L8_2 = L8_2.is_boss
          if L8_2 then
          else
            L8_2 = L7_2.def
            L8_2 = L8_2.unit_type
            L9_2 = Constants
            L9_2 = L9_2.unit_type
            L9_2 = L9_2.hero
            if L8_2 ~= L9_2 then
            else
              L8_2 = A0_2.affected_main_targets
              L8_2 = L8_2[L7_2]
              if L8_2 then
              else
                L8_2 = table
                L8_2 = L8_2.insert
                L9_2 = L1_2
                L10_2 = L7_2
                L8_2(L9_2, L10_2)
              end
            end
          end
        end
      end
    end
  end
  return L1_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.end_anim_show
  if L3_2 then
    return
  end
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
    return
  end
  L3_2 = A1_2.main_target
  if L3_2 then
    L3_2 = A1_2.main_target
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.main_target
      L3_2 = L3_2.hp
      L4_2 = A1_2.main_target_crit_hp
      if not (L3_2 <= L4_2) then
        goto lbl_81
      end
    end
  end
  L3_2 = common
  L3_2 = L3_2.filter
  L4_2 = A1_2.targets
  
  function L5_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.is_alive
    return L1_3(L2_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.source_relic
  L4_2 = L3_2
  L3_2 = L3_2.get_random_target
  L5_2 = A1_2.targets
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L6_2 = A1_2
    L5_2 = A1_2.terminate
    L5_2(L6_2)
    return
  end
  L5_2 = table
  L5_2 = L5_2.remove
  L6_2 = A1_2.targets
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  A1_2.main_target = L3_2
  L5_2 = A1_2.main_target
  L5_2 = L5_2.attribs
  L5_2 = L5_2.HP
  L6_2 = A1_2.source_relic
  L6_2 = L6_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[3]
  L5_2 = L5_2 * L6_2
  A1_2.main_target_crit_hp = L5_2
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = A1_2.source_relic
  L6_2 = L6_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[4]
  L5_2 = L5_2[L6_2]
  L6_2 = Buff
  L6_2 = L6_2.create
  L7_2 = L5_2
  L8_2 = A1_2.main_target
  L9_2 = A1_2.unit
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A1_2.main_target
  L8_2 = L7_2
  L7_2 = L7_2.add_buff
  L9_2 = L6_2
  L10_2 = A1_2.unit
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A1_2.main_target
  L7_2 = L7_2.position
  A1_2.position = L7_2
  ::lbl_81::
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
    L8_2 = A1_2.source_relic
    L8_2 = L8_2.def
    L8_2 = L8_2.skill
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    if L7_2 < L8_2 then
      L8_2 = A1_2.affected_unit
      L8_2 = L8_2[L6_2]
      if L8_2 then
        goto lbl_165
      end
      L8_2 = A1_2.main_target
      if L6_2 == L8_2 then
        L8_2 = 1
        if L8_2 then
          goto lbl_115
        end
      end
      L8_2 = A1_2.source_relic
      L8_2 = L8_2.def
      L8_2 = L8_2.skill
      L8_2 = L8_2.script_args
      L8_2 = L8_2[2]
      ::lbl_115::
      L9_2 = common
      L9_2 = L9_2.wraptable
      L10_2 = assert
      L11_2 = A1_2.source_relic
      L11_2 = L11_2.def
      L11_2 = L11_2.skill
      L11_2 = L11_2.buff
      L10_2 = L10_2(L11_2)
      L11_2 = {}
      L12_2 = A1_2.source_relic
      L13_2 = L12_2
      L12_2 = L12_2.get_arg0
      L12_2 = L12_2(L13_2)
      L12_2 = -L12_2
      L12_2 = L12_2 * L8_2
      L11_2.HEALTH_SUPPLY = L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = Buff
      L10_2 = L10_2.create
      L11_2 = L9_2
      L12_2 = L6_2
      L13_2 = A1_2.unit
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L10_2.area = A1_2
      L11_2 = A1_2.time
      L10_2.timer = L11_2
      L11_2 = override_method
      L12_2 = L10_2.on_removed
      L13_2 = L5_1
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.on_removed = L11_2
      L11_2 = override_method
      L12_2 = L10_2.on_added
      L13_2 = L4_1
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.on_added = L11_2
      L12_2 = L6_2
      L11_2 = L6_2.add_buff
      L13_2 = L10_2
      L14_2 = A1_2.unit
      L11_2(L12_2, L13_2, L14_2)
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
    ::lbl_165::
  end
end

function L7_1(A0_2, A1_2)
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
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L2_2 = L2_2._show_end
    if L2_2 then
      return
    else
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.show_end_anim
      L2_2(L3_2)
      A1_2.end_anim_show = true
      return
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  A0_2.affected_main_targets = L3_2
  L3_2 = L3_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = table
    L6_2 = L6_2.remove
    L7_2 = L3_2
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.get_arg0
    L6_2 = L6_2(L7_2)
    L7_2 = {}
    L8_2 = L2_2.self_camp
    L8_2 = -L8_2
    L7_2.affect_camp = L8_2
    L8_2 = L4_2.position
    L7_2.position = L8_2
    L7_2.effect_scale = 0.14
    L7_2.effect = "TitanMurderbot#animation_TitanMurderbot_sp1_goal"
    L8_2 = L6_2 + 1
    L7_2.interval = L8_2
    L7_2.time = L6_2
    L8_2 = {}
    L9_2 = L2_2.self_camp
    L9_2 = -L9_2
    L8_2.affected_camp = L9_2
    L8_2.main_target = L4_2
    L9_2 = A0_2.def
    L9_2 = L9_2.skill
    L9_2 = L9_2.buff
    L8_2.buff = L9_2
    L8_2.source_relic = A0_2
    L8_2.targets = L3_2
    L9_2 = L4_2.attribs
    L9_2 = L9_2.HP
    L10_2 = A0_2.def
    L10_2 = L10_2.skill
    L10_2 = L10_2.script_args
    L10_2 = L10_2[3]
    L9_2 = L9_2 * L10_2
    L8_2.main_target_crit_hp = L9_2
    L9_2 = L0_1.create
    L10_2 = L2_2
    L11_2 = L7_2
    L12_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = override_method
    L11_2 = L9_2.update
    L12_2 = L6_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.update = L10_2
    L10_2 = override_method
    L11_2 = L9_2.terminate
    L12_2 = L7_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.terminate = L10_2
    L10_2 = {}
    L9_2.affected_unit = L10_2
    L10_2 = L2_2.battle
    L11_2 = L10_2
    L10_2 = L10_2.add_area
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = Defs
    L10_2 = L10_2.buffs
    L10_2 = L10_2.by_id
    L11_2 = A0_2.def
    L11_2 = L11_2.skill
    L11_2 = L11_2.script_args
    L11_2 = L11_2[4]
    L10_2 = L10_2[L11_2]
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L10_2
    L13_2 = L4_2
    L14_2 = L2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L13_2 = L4_2
    L12_2 = L4_2.add_buff
    L14_2 = L11_2
    L15_2 = L2_2
    L12_2(L13_2, L14_2, L15_2)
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
  L5_2 = L5_2.TitanMurderbot_sp1_goal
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
L13_1.name = "activate"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
