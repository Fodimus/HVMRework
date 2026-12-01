local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.engine"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L2_1.create = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2.def = A2_2
  A0_2.unit = A1_2
  L3_2 = {}
  A0_2.stages = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.init_data
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.apply_start_change
  L3_2(L4_2)
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.def
  L1_2 = L1_2.skill
  L1_2 = L1_2.name
  L2_2 = L1_1.load_script
  L3_2 = L1_2
  L4_2 = L2_1
  L5_2 = "relic"
  L6_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.script = L2_2
  L2_2 = A0_2.script
  if L2_2 then
    L2_2 = A0_2.script
    L2_2()
  else
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = "[Relic]"
    L4_2 = "failed loading Relic script "
    L5_2 = L1_2
    L4_2 = L4_2 .. L5_2
    L2_2(L3_2, L4_2)
  end
end

L2_1.init_data = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.skill
  L2_2 = L2_2.arg0attrib
  if L2_2 then
    L2_2 = A0_2.skill
    L2_2 = L2_2.arg0attrib
    if L2_2 ~= "" then
      L2_2 = A0_2.skill
      L2_2 = L2_2.arg0attrib
      L2_2 = A1_2[L2_2]
      if L2_2 then
        L3_2 = math
        L3_2 = L3_2.ceil
        L4_2 = A0_2.arg0
        L4_2 = L4_2 * L2_2
        L4_2 = L4_2 / 100
        return L3_2(L4_2)
      end
    end
  end
  L2_2 = A0_2.arg0
  return L2_2
end

L2_1.get_arg0_value = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.get_arg0_value
  L2_2 = A0_2.def
  L3_2 = A0_2.unit
  return L1_2(L2_2, L3_2)
end

L2_1.get_arg0 = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  L4_2 = {}
  L5_2 = A0_2.unit
  L5_2 = L5_2.buff_effects
  L5_2 = L5_2.enchanted
  L6_2 = A0_2.unit
  L6_2 = L6_2.battle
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
      else
        if L5_2 then
          L10_2 = L3_2.enchanted
          if L10_2 then
            L10_2 = A0_2.unit
            if L9_2 == L10_2 then
          end
        end
        else
          L11_2 = L9_2
          L10_2 = L9_2.is_invulnerable
          L10_2 = L10_2(L11_2)
          if L10_2 then
            L10_2 = L3_2.invulnerable
            if L10_2 then
          end
          else
            L10_2 = L9_2.config
            L10_2 = L10_2.is_summoned
            if L10_2 then
              L10_2 = L3_2.is_summoned
              if L10_2 then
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
  return L4_2
end

L2_1.search_all_targets = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  L4_2 = {}
  L5_2 = A0_2.unit
  L5_2 = L5_2.buff_effects
  L5_2 = L5_2.enchanted
  L6_2 = A0_2.unit
  L6_2 = L6_2.battle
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
      else
        if L5_2 then
          L10_2 = L3_2.enchanted
          if L10_2 then
            L10_2 = A0_2.unit
            if L9_2 == L10_2 then
          end
        end
        else
          L10_2 = L3_2.exclude_self
          if L10_2 then
            L10_2 = A0_2.unit
            if L9_2 == L10_2 then
          end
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
                L10_2 = L3_2.is_boss
                if L10_2 then
              end
              else
                L10_2 = L3_2.unit_type
                if L10_2 then
                  L10_2 = L9_2.def
                  L10_2 = L10_2.unit_type
                  L11_2 = L3_2.unit_type
                  if L10_2 ~= L11_2 then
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

L2_1.search_camp_targets = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "[Relic]"
  L3_2 = "check_deactivate"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.unit
  L1_2 = L1_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.foreach_alive_unit
  L3_2 = A0_2.unit
  L3_2 = L3_2.self_camp
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2
    L5_2 = L4_2.check_my_relics
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3
      L2_3 = A0_3
      L1_3 = A0_3.is_best
      L3_3 = A0_2
      return L1_3(L2_3, L3_3)
    end
    
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.deactivate
      L7_2 = true
      L5_2(L6_2, L7_2)
      return
    end
  end
end

L2_1.check_deactivate = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.name
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.name
  if L2_2 ~= L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "[Relic]"
  L4_2 = "is_best"
  L5_2 = A0_2.def
  L5_2 = L5_2.id
  L6_2 = A1_2.def
  L6_2 = L6_2.id
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.quality
  L3_2 = A0_2.def
  L3_2 = L3_2.quality
  if L2_2 < L3_2 then
    L2_2 = true
    return L2_2
  else
    L2_2 = A1_2.def
    L2_2 = L2_2.quality
    L3_2 = A0_2.def
    L3_2 = L3_2.quality
    if L2_2 == L3_2 then
      L2_2 = A1_2.def
      L2_2 = L2_2.stars
      L3_2 = A0_2.def
      L3_2 = L3_2.stars
      if L2_2 < L3_2 then
        L2_2 = true
        return L2_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L2_1.is_best = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.reset = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.on_die = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.on_unit_die = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.apply_start_change = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.current_skill
  if L3_2 then
    L3_2 = L2_2.current_skill
    L4_2 = L3_2
    L3_2 = L3_2.interrupt
    L3_2(L4_2)
  end
end

L2_1.revival_hero = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.deactivated
  if L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.unit
  L1_2 = L1_2.battle
  L3_2 = L1_2
  L2_2 = L1_2.is_playing
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L2_1.need_usage = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[Relic]"
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L5_2 = "by unit"
  L6_2 = A0_2.unit
  L6_2 = L6_2.def
  L6_2 = L6_2.id
  L7_2 = "deactivate by_other"
  L8_2 = A1_2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.delete_from_order = A1_2
  A0_2.deactivated = true
  if A1_2 then
    A0_2.active_in_battle = nil
  end
end

L2_1.deactivate = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.need_usage
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.unit
  L1_2 = L1_2.battle
  L3_2 = L1_2
  L2_2 = L1_2.start_relic
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  A0_2.active_in_battle = true
end

L2_1.activate = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.delegate
  if L2_2 then
    L2_2 = L1_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.show_relic
    L4_2 = A0_2.def
    L4_2 = L4_2.id
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_stage
  L4_2 = 1
  L2_2(L3_2, L4_2)
  A0_2.stage_num = 1
  L2_2 = A0_2.stages
  L3_2 = A0_2.stage_num
  L2_2 = L2_2[L3_2]
  A0_2.stage = L2_2
end

L2_1.start = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.stage_num = A1_2
  L2_2 = A0_2.stages
  L2_2 = L2_2[A1_2]
  A0_2.stage = L2_2
  L2_2 = A0_2.stage
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[Relic]"
    L4_2 = A0_2.def
    L4_2 = L4_2.id
    L5_2 = "start stage"
    L6_2 = A0_2.stage
    L6_2 = L6_2.name
    L7_2 = "by unit"
    L8_2 = A0_2.unit
    L8_2 = L8_2.def
    L8_2 = L8_2.id
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  end
  L2_2 = A0_2.stage
  if L2_2 then
    L2_2 = A0_2.stage
    L2_2 = L2_2.on_start
    if L2_2 then
      L2_2 = A0_2.stage
      L2_2 = L2_2.on_start
      L3_2 = A0_2
      L4_2 = A0_2.stage
      L2_2(L3_2, L4_2)
    end
  end
end

L2_1.start_stage = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.stage
  if L2_2 then
    L2_2 = A0_2.stage
    L3_2 = L2_2.time
    L3_2 = L3_2 - A1_2
    L2_2.time = L3_2
    L3_2 = L2_2.time
    if L3_2 <= 0 then
      L3_2 = A0_2.stage
      if L3_2 then
        L3_2 = log
        L3_2 = L3_2.debug
        L4_2 = "[Relic]"
        L5_2 = A0_2.def
        L5_2 = L5_2.id
        L6_2 = "end stage"
        L7_2 = L2_2.name
        L8_2 = "by unit"
        L9_2 = A0_2.unit
        L9_2 = L9_2.def
        L9_2 = L9_2.id
        L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
      end
      L3_2 = L2_2.on_end
      if L3_2 then
        L3_2 = L2_2.on_end
        L4_2 = A0_2
        L3_2(L4_2)
      end
      L4_2 = A0_2
      L3_2 = A0_2.start_stage
      L5_2 = A0_2.stage_num
      L5_2 = L5_2 + 1
      L3_2(L4_2, L5_2)
    end
  end
  L2_2 = A0_2.stage
  return L2_2
end

L2_1.process = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.deactivated
  L1_2 = not L1_2 or L1_2
  return L1_2
end

L2_1.need_update = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.update = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    L2_2 = next
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = nil
  do return L2_2 end
  ::lbl_10::
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.rand
  L4_2 = L2_2
  L3_2 = L2_2.random
  L5_2 = 1
  L6_2 = #A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2[L3_2]
  L5_2 = L4_2
  L6_2 = L3_2
  return L5_2, L6_2
end

L2_1.get_random_target = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.is_invulnerable
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.add_buff
    L5_2 = A2_2
    L6_2 = A0_2.unit
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = true
    return L3_2
  else
    L4_2 = A1_2
    L3_2 = A1_2.add_invulnerable_popup
    L3_2(L4_2)
  end
  L3_2 = false
  return L3_2
end

L2_1.apply_buff = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.is_invulnerable
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    A2_2.from_relic = true
    L4_2 = A1_2
    L3_2 = A1_2.take_damage
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = true
    L5_2 = L3_2
    return L4_2, L5_2
  else
    L4_2 = A1_2
    L3_2 = A1_2.add_invulnerable_popup
    L3_2(L4_2)
  end
  L3_2 = false
  return L3_2
end

L2_1.to_damage = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.to_damage
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L2_1.do_damage = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A1_2 then
    return
  end
  if not A5_2 then
    L7_2 = A1_2
    L6_2 = A1_2.is_invulnerable
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_19
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.take_heal
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2 or L10_2
  if not A4_2 then
    L10_2 = A0_2.unit
  end
  L11_2 = true
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  goto lbl_21
  ::lbl_19::
  L7_2 = A1_2
  L6_2 = A1_2.add_invulnerable_popup
  L6_2(L7_2)
  ::lbl_21::
end

L2_1.do_heal = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delete_from_order
  if L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.cast_after_death
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.is_alive
  return L1_2(L2_2)
end

L2_1.can_start_from_order = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.load_relic_icon
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.icon
  L2_2(L3_2, L4_2)
end

L2_1.preload_resources = L3_1

function L3_1(A0_2, A1_2, A2_2)
end

L2_1.on_hp_damaged = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.delegate
  if L2_2 then
    L2_2 = L1_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.update_relic
    L2_2(L3_2)
  end
end

L2_1.on_ignore = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.delegate
  if L2_2 then
    L2_2 = L1_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.show_relic
    L4_2 = A0_2.def
    L4_2 = L4_2.id
    L2_2(L3_2, L4_2)
  end
end

L2_1.show_apply_icon = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delete_from_order
  if L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.is_alive
  return L1_2(L2_2)
end

L2_1.is_valid = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.resurrection_by_relic
  if not L2_2 then
    L2_2 = {}
    A1_2.resurrection_by_relic = L2_2
  end
  L2_2 = A1_2.resurrection_relic_deactivate
  if not L2_2 then
    L2_2 = {}
    A1_2.resurrection_relic_deactivate = L2_2
  end
end

L2_1.set_unit_revival_filds = L3_1
return L2_1
