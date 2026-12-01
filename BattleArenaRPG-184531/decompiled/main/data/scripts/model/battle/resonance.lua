local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.buff"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.buffs.fear"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L4_1.create = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.unit = A1_2
  L4_2 = A1_2.def
  L4_2 = L4_2.resonance_atr
  L5_2 = L0_1.wraptable
  L6_2 = A2_2
  L7_2 = {}
  L8_2 = L4_2[1]
  L7_2.value = L8_2
  L8_2 = L4_2[2]
  L7_2.duration = L8_2
  L8_2 = L4_2[3]
  L7_2.target_count = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.def = L5_2
  L5_2 = {}
  L6_2 = A2_2.second_type
  L5_2.type = L6_2
  L6_2 = A2_2.second_damage_type
  L5_2.damage_type = L6_2
  L6_2 = A2_2.second_buff
  L5_2.buff = L6_2
  L6_2 = A2_2.second_effect
  L5_2.effect = L6_2
  L6_2 = L4_2[4]
  L5_2.value = L6_2
  L6_2 = L4_2[5]
  L5_2.duration = L6_2
  L6_2 = L4_2[6]
  L5_2.target_count = L6_2
  A0_2.second_def = L5_2
  A0_2.level_def = A3_2
  A0_2.is_resonance = true
  A0_2.failed_ults = 0
  L5_2 = {}
  A0_2.pending = L5_2
  L5_2 = {}
  L6_2 = {}
  L6_2.time = 0.5
  L6_2.name = "wait"
  L7_2 = {}
  L7_2.time = 0
  L7_2.name = "activate"
  
  function L8_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.apply
    L1_3(L2_3)
  end
  
  L7_2.on_start = L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  A0_2.stages = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.apply_start_change
  L5_2(L6_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = ipairs
  L2_2 = A0_2.pending
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.effect
    if L6_2 then
      L6_2 = L5_2.effect
      L7_2 = L6_2
      L6_2 = L6_2.destroy
      L6_2(L7_2)
    end
    L6_2 = L5_2.kind
    if L6_2 == "resurrection_block" then
      L6_2 = ipairs
      L7_2 = L5_2.targets
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L12_2 = L10_2
        L11_2 = L10_2.delete_must_die
        L13_2 = L5_2.marker
        L11_2(L12_2, L13_2)
      end
    end
  end
  L1_2 = {}
  A0_2.pending = L1_2
  A0_2.stage = nil
  A0_2.stage_num = nil
  A0_2.stage_remaining = nil
  A0_2.next = nil
end

L4_1.reset = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.manual_skill
  if not L1_2 then
    return
  end
  L2_2 = L1_2.finish
  L3_2 = A0_2
  
  function L4_2(A0_3, ...)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_3.casting
    L2_3 = L2_2
    L3_3 = A0_3
    L4_3 = ...
    L2_3 = L2_3(L3_3, L4_3)
    if L1_3 then
      L3_3 = L3_2
      L4_3 = L3_3
      L3_3 = L3_3.on_ultimate_finished
      L3_3(L4_3)
    end
    return L2_3
  end
  
  L1_2.finish = L4_2
end

L4_1.apply_start_change = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 then
    L2_2 = A1_2[1]
    if L2_2 then
      goto lbl_8
    end
  end
  L2_2 = nil
  do return L2_2 end
  ::lbl_8::
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.rand
  L3_2 = L2_2
  L2_2 = L2_2.random
  L4_2 = 1
  L5_2 = #A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A1_2[L2_2]
  L4_2 = L2_2
  return L3_2, L4_2
end

L4_1.get_random_target = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2.target_count
  if L3_2 <= 0 then
    return A1_2
  end
  L3_2 = #A1_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A1_2[L6_2]
    L7_2 = L7_2.config
    L7_2 = L7_2.is_summoned
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.remove
      L8_2 = A1_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L3_2 = A2_2.target_count
  L4_2 = #A1_2
  if L3_2 >= L4_2 then
    return A1_2
  end
  L3_2 = {}
  L4_2 = 1
  L5_2 = A2_2.target_count
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_random_target
    L10_2 = A1_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.remove
    L11_2 = A1_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  return L3_2
end

L4_1.select_group_targets = L5_1

function L5_1(A0_2, A1_2, A2_2)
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
  return L4_2
end

L4_1.search_camp_targets = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L4_1.get_targets = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.delegate
  if L1_2 then
    L1_2 = A0_2.unit
    L1_2 = L1_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.show_resonance
    L1_2(L2_2)
  end
end

L4_1.show_apply_icon = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L3_2 = A2_2.effect
    if L3_2 then
      L3_2 = A2_2.duration
      if not L3_2 then
        L3_2 = 0
      end
      L5_2 = A1_2
      L4_2 = A1_2.add_effect
      L6_2 = {}
      L7_2 = A2_2.effect
      L6_2.def = L7_2
      L6_2.external = true
      L7_2 = L3_2 <= 0
      L6_2.loop_off = L7_2
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 and 0 < L3_2 then
        L5_2 = table
        L5_2 = L5_2.insert
        L6_2 = A0_2.pending
        L7_2 = {}
        L7_2.kind = "effect"
        L7_2.timer = L3_2
        L7_2.effect = L4_2
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L4_1.play_effect = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.is_alive
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.unit
    L1_2 = L1_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.is_playing
    L1_2 = L1_2(L2_2)
  end
  return L1_2
end

L4_1.need_usage = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.need_usage
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.unit
  L1_2 = L1_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.start_resonance
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L4_1.activate = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.show_apply_icon
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.start_stage
  L3_2 = 1
  L1_2(L2_2, L3_2)
end

L4_1.start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.stage_num = A1_2
  L2_2 = A0_2.stages
  L2_2 = L2_2[A1_2]
  A0_2.stage = L2_2
  L2_2 = A0_2.stage
  if L2_2 then
    L2_2 = A0_2.stage
    L2_2 = L2_2.time
    if L2_2 then
      goto lbl_13
    end
  end
  L2_2 = nil
  ::lbl_13::
  A0_2.stage_remaining = L2_2
  L2_2 = A0_2.stage
  if L2_2 then
    L2_2 = A0_2.stage
    L2_2 = L2_2.on_start
    if L2_2 then
      L2_2 = A0_2.stage
      L2_2 = L2_2.on_start
      L3_2 = A0_2
      L2_2(L3_2)
    end
  end
end

L4_1.start_stage = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.stage
  if L2_2 then
    L2_2 = A0_2.stage_remaining
    L2_2 = L2_2 - A1_2
    A0_2.stage_remaining = L2_2
    L2_2 = A0_2.stage_remaining
    if L2_2 <= 0 then
      L2_2 = A0_2.stage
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

L4_1.process = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.is_alive
  return L1_2(L2_2)
end

L4_1.can_start_from_order = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L5_2 = A1_2
    L4_2 = A1_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_10
    end
  end
  L4_2 = false
  L5_2 = 0
  do return L4_2, L5_2 end
  ::lbl_10::
  L5_2 = A1_2
  L4_2 = A1_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.add_invulnerable_popup
    L4_2(L5_2)
    L4_2 = false
    L5_2 = 0
    return L4_2, L5_2
  end
  L5_2 = A1_2
  L4_2 = A1_2.take_damage
  L6_2 = {}
  L6_2.amount = A2_2
  L7_2 = A3_2.damage_type
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L7_2 = A0_2.unit
  L6_2.source = L7_2
  L6_2.crit_mod = 0
  L6_2.ult = false
  L6_2.from_resonance = true
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = true
  L6_2 = L4_2 or L6_2
  if not L4_2 then
    L6_2 = 0
  end
  return L5_2, L6_2
end

L4_1.do_damage = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A1_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L4_2 = A1_2
  L3_2 = A1_2.is_invulnerable
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.add_invulnerable_popup
    L3_2(L4_2)
    return
  end
  L4_2 = A1_2
  L3_2 = A1_2.take_heal
  L5_2 = A2_2
  L6_2 = "hp"
  L7_2 = A0_2.unit
  L8_2 = true
  return L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L4_1.do_heal = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A1_2 then
    L6_2 = A1_2
    L5_2 = A1_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 and A2_2 then
      goto lbl_11
    end
  end
  L5_2 = false
  do return L5_2 end
  ::lbl_11::
  L6_2 = A1_2
  L5_2 = A1_2.is_invulnerable
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.add_invulnerable_popup
    L5_2(L6_2)
    L5_2 = false
    return L5_2
  end
  if not A4_2 then
    L5_2 = {}
    A4_2 = L5_2
  end
  if A3_2 and 0 < A3_2 then
    A4_2.time = A3_2
  end
  L6_2 = A1_2
  L5_2 = A1_2.add_buff
  L7_2 = L2_1.create
  L8_2 = L0_1.wraptable
  L9_2 = A2_2
  L10_2 = A4_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A1_2
  L10_2 = A0_2.unit
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = A0_2.unit
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L5_2 = true
    if L5_2 then
      goto lbl_45
    end
  end
  L5_2 = false
  ::lbl_45::
  return L5_2
end

L4_1.apply_buff = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2
  if A2_2 <= 0 or A3_2 <= 0 then
    L6_2 = false
    return L6_2
  end
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = A0_2.pending
  L8_2 = {}
  L8_2.kind = "damage"
  L8_2.targets = A1_2
  L9_2 = A2_2 / A3_2
  L8_2.timer = L9_2
  L9_2 = A2_2 / A3_2
  L8_2.interval = L9_2
  L8_2.ticks = A3_2
  L8_2.amount = A4_2
  L8_2.def = A5_2
  L6_2(L7_2, L8_2)
  L6_2 = true
  return L6_2
end

L4_1.add_periodic = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.add_must_die
    L11_2 = {}
    L11_2.caster = L3_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.pending
  L6_2 = {}
  L6_2.kind = "resurrection_block"
  L6_2.targets = A1_2
  L6_2.timer = A2_2
  L6_2.marker = L3_2
  L4_2(L5_2, L6_2)
end

L4_1.add_resurrection_block = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A3_2.buff
  if not L4_2 or A2_2 <= 0 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A1_2
  L4_2 = A1_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.add_invulnerable_popup
    L4_2(L5_2)
    L4_2 = false
    return L4_2
  end
  L4_2 = L0_1.wraptable
  L5_2 = A3_2.buff
  L6_2 = {}
  L6_2.shield_value = A2_2
  L6_2.not_need_mod = true
  L6_2.shield_with_charges = true
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.create
  L6_2 = L4_2
  L7_2 = A1_2
  L8_2 = A0_2.unit
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  
  function L6_2(A0_3, A1_3)
    return A1_3
  end
  
  L5_2.on_damaged = L6_2
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.field
    if not L4_3 then
      L4_3 = "hp"
    end
    if L4_3 ~= "hp" then
      return A1_3
    end
    if 0 < A1_3 then
      L5_3 = 1
      if L5_3 then
        goto lbl_14
      end
    end
    L5_3 = 0
    ::lbl_14::
    L6_3 = A0_3.shield
    L6_3 = L6_3 - L5_3
    A0_3.shield = L6_3
    L6_3 = A0_3.shield
    if L6_3 <= 0 then
      L6_3 = A0_3.unit
      L7_3 = L6_3
      L6_3 = L6_3.remove_buff
      L8_3 = A0_3
      L6_3(L7_3, L8_3)
    end
    return L5_3
  end
  
  L5_2.on_count_damaged = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.add_buff
  L8_2 = L5_2
  L9_2 = A0_2.unit
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L6_2 = true
    if L6_2 then
      goto lbl_42
    end
  end
  L6_2 = false
  ::lbl_42::
  return L6_2
end

L4_1.apply_hit_shield = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.duration
  if not L2_2 then
    L2_2 = 0
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_targets
  L5_2 = A0_2.unit
  L5_2 = L5_2.self_camp
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = A0_2.unit
  L6_2 = L6_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.unit
  L5_2 = L5_2.attribs
  L5_2 = L5_2.HP
  L6_2 = A1_2.type
  L7_2 = L1_1.resonance_effect_type
  L7_2 = L7_2.group_damage
  if L6_2 == L7_2 then
    L7_2 = A0_2
    L6_2 = A0_2.select_group_targets
    L8_2 = L4_2
    L9_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L4_2 = L6_2
    L6_2 = ipairs
    L7_2 = L4_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L12_2 = A0_2
      L11_2 = A0_2.do_damage
      L13_2 = L10_2
      L14_2 = A1_2.value
      L14_2 = L5_2 * L14_2
      L14_2 = L14_2 / 100
      L15_2 = A1_2
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
      if L11_2 then
        L12_2 = A0_2
        L11_2 = A0_2.play_effect
        L13_2 = L10_2
        L14_2 = A1_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  else
    L6_2 = A1_2.type
    L7_2 = L1_1.resonance_effect_type
    L7_2 = L7_2.group_poison
    if L6_2 == L7_2 then
      L7_2 = A0_2
      L6_2 = A0_2.select_group_targets
      L8_2 = L4_2
      L9_2 = A1_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L4_2 = L6_2
      L6_2 = math
      L6_2 = L6_2.max
      L7_2 = 1
      L8_2 = math
      L8_2 = L8_2.floor
      L9_2 = L2_2
      L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L8_2(L9_2)
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L8_2 = A0_2
      L7_2 = A0_2.add_periodic
      L9_2 = L4_2
      L10_2 = L2_2
      L11_2 = L6_2
      L12_2 = A1_2.value
      L12_2 = L5_2 * L12_2
      L12_2 = L12_2 / 100
      L12_2 = L12_2 / L6_2
      L13_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      if L7_2 then
        L7_2 = ipairs
        L8_2 = L4_2
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L13_2 = A0_2
          L12_2 = A0_2.play_effect
          L14_2 = L11_2
          L15_2 = A1_2
          L12_2(L13_2, L14_2, L15_2)
        end
      end
    else
      L6_2 = A1_2.type
      L7_2 = L1_1.resonance_effect_type
      L7_2 = L7_2.group_silence
      if L6_2 ~= L7_2 then
        L6_2 = A1_2.type
        L7_2 = L1_1.resonance_effect_type
        L7_2 = L7_2.group_invulnerability_block
        if L6_2 ~= L7_2 then
          goto lbl_122
        end
      end
      L7_2 = A0_2
      L6_2 = A0_2.select_group_targets
      L8_2 = L4_2
      L9_2 = A1_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L4_2 = L6_2
      L6_2 = ipairs
      L7_2 = L4_2
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L12_2 = A0_2
        L11_2 = A0_2.apply_buff
        L13_2 = L10_2
        L14_2 = A1_2.buff
        L15_2 = L2_2
        L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
        if L11_2 then
          L12_2 = A0_2
          L11_2 = A0_2.play_effect
          L13_2 = L10_2
          L14_2 = A1_2
          L11_2(L12_2, L13_2, L14_2)
        end
      end
      goto lbl_368
      ::lbl_122::
      L6_2 = A1_2.type
      L7_2 = L1_1.resonance_effect_type
      L7_2 = L7_2.group_fear
      if L6_2 == L7_2 then
        L7_2 = A0_2
        L6_2 = A0_2.select_group_targets
        L8_2 = L4_2
        L9_2 = A1_2
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L4_2 = L6_2
        L6_2 = ipairs
        L7_2 = L4_2
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L12_2 = L10_2
          L11_2 = L10_2.is_invulnerable
          L11_2 = L11_2(L12_2)
          if L11_2 then
            L12_2 = L10_2
            L11_2 = L10_2.add_invulnerable_popup
            L11_2(L12_2)
          else
            L11_2 = A1_2.buff
            if L11_2 then
              L11_2 = A0_2.unit
              L11_2 = L11_2.battle
              L11_2 = L11_2.rand
              L12_2 = L11_2
              L11_2 = L11_2.random
              L13_2 = 1
              L14_2 = 100
              L11_2 = L11_2(L12_2, L13_2, L14_2)
              L11_2 = L11_2 % 2
              if L11_2 == 0 then
                L11_2 = 1
                if L11_2 then
                  goto lbl_160
                end
              end
              L11_2 = -1
              ::lbl_160::
              L12_2 = L3_1.create
              L13_2 = L0_1.wraptable
              L14_2 = A1_2.buff
              L15_2 = {}
              L15_2.time = L2_2
              L13_2 = L13_2(L14_2, L15_2)
              L14_2 = L10_2
              L15_2 = A0_2.unit
              L16_2 = L11_2
              L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
              L14_2 = L10_2
              L13_2 = L10_2.add_buff
              L15_2 = L12_2
              L16_2 = A0_2.unit
              L13_2 = L13_2(L14_2, L15_2, L16_2)
              if L13_2 then
                L14_2 = A0_2
                L13_2 = A0_2.play_effect
                L15_2 = L10_2
                L16_2 = A1_2
                L13_2(L14_2, L15_2, L16_2)
              end
            end
          end
        end
      else
        L6_2 = A1_2.type
        L7_2 = L1_1.resonance_effect_type
        L7_2 = L7_2.group_execution
        if L6_2 == L7_2 then
          L7_2 = A0_2
          L6_2 = A0_2.search_camp_targets
          L8_2 = A0_2.unit
          L8_2 = L8_2.opp_camp
          L9_2 = {}
          L9_2.enchanted = true
          L9_2.is_boss = true
          L10_2 = L1_1.unit_type
          L10_2 = L10_2.hero
          L9_2.unit_type = L10_2
          L6_2 = L6_2(L7_2, L8_2, L9_2)
          L4_2 = L6_2
          L7_2 = A0_2
          L6_2 = A0_2.select_group_targets
          L8_2 = L4_2
          L9_2 = A1_2
          L6_2 = L6_2(L7_2, L8_2, L9_2)
          L4_2 = L6_2
          L6_2 = ipairs
          L7_2 = L4_2
          L6_2, L7_2, L8_2 = L6_2(L7_2)
          for L9_2, L10_2 in L6_2, L7_2, L8_2 do
            L12_2 = L10_2
            L11_2 = L10_2.is_invulnerable
            L11_2 = L11_2(L12_2)
            if L11_2 then
              L12_2 = L10_2
              L11_2 = L10_2.add_invulnerable_popup
              L11_2(L12_2)
            else
              L12_2 = A0_2
              L11_2 = A0_2.play_effect
              L13_2 = L10_2
              L14_2 = A1_2
              L11_2(L12_2, L13_2, L14_2)
              L11_2 = L10_2.hp
              L12_2 = L10_2.attribs
              L12_2 = L12_2.HP
              L11_2 = L11_2 / L12_2
              L12_2 = A1_2.value
              L12_2 = L12_2 / 100
              if L11_2 <= L12_2 then
                L12_2 = L10_2
                L11_2 = L10_2.do_die
                L13_2 = A0_2.unit
                L11_2(L12_2, L13_2)
              end
            end
          end
        else
          L6_2 = A1_2.type
          L7_2 = L1_1.resonance_effect_type
          L7_2 = L7_2.group_heal
          if L6_2 == L7_2 then
            L7_2 = A0_2
            L6_2 = A0_2.select_group_targets
            L8_2 = L3_2
            L9_2 = A1_2
            L6_2 = L6_2(L7_2, L8_2, L9_2)
            L3_2 = L6_2
            L6_2 = ipairs
            L7_2 = L3_2
            L6_2, L7_2, L8_2 = L6_2(L7_2)
            for L9_2, L10_2 in L6_2, L7_2, L8_2 do
              L12_2 = A0_2
              L11_2 = A0_2.do_heal
              L13_2 = L10_2
              L14_2 = A1_2.value
              L14_2 = L5_2 * L14_2
              L14_2 = L14_2 / 100
              L11_2 = L11_2(L12_2, L13_2, L14_2)
              if L11_2 ~= nil then
                L12_2 = A0_2
                L11_2 = A0_2.play_effect
                L13_2 = L10_2
                L14_2 = A1_2
                L11_2(L12_2, L13_2, L14_2)
              end
            end
          else
            L6_2 = A1_2.type
            L7_2 = L1_1.resonance_effect_type
            L7_2 = L7_2.group_shield
            if L6_2 == L7_2 then
              L7_2 = A0_2
              L6_2 = A0_2.select_group_targets
              L8_2 = L3_2
              L9_2 = A1_2
              L6_2 = L6_2(L7_2, L8_2, L9_2)
              L3_2 = L6_2
              L6_2 = ipairs
              L7_2 = L3_2
              L6_2, L7_2, L8_2 = L6_2(L7_2)
              for L9_2, L10_2 in L6_2, L7_2, L8_2 do
                L12_2 = A0_2
                L11_2 = A0_2.apply_buff
                L13_2 = L10_2
                L14_2 = A1_2.buff
                L15_2 = L2_2
                L16_2 = {}
                L17_2 = A1_2.value
                L17_2 = L5_2 * L17_2
                L17_2 = L17_2 / 100
                L16_2.shield_value = L17_2
                L16_2.not_need_mod = true
                L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
                if L11_2 then
                  L12_2 = A0_2
                  L11_2 = A0_2.play_effect
                  L13_2 = L10_2
                  L14_2 = A1_2
                  L11_2(L12_2, L13_2, L14_2)
                end
              end
            else
              L6_2 = A1_2.type
              L7_2 = L1_1.resonance_effect_type
              L7_2 = L7_2.group_resurrection_block
              if L6_2 == L7_2 then
                L7_2 = A0_2
                L6_2 = A0_2.select_group_targets
                L8_2 = L4_2
                L9_2 = A1_2
                L6_2 = L6_2(L7_2, L8_2, L9_2)
                L4_2 = L6_2
                L7_2 = A0_2
                L6_2 = A0_2.add_resurrection_block
                L8_2 = L4_2
                L9_2 = L2_2
                L6_2(L7_2, L8_2, L9_2)
                L6_2 = ipairs
                L7_2 = L4_2
                L6_2, L7_2, L8_2 = L6_2(L7_2)
                for L9_2, L10_2 in L6_2, L7_2, L8_2 do
                  L12_2 = A0_2
                  L11_2 = A0_2.play_effect
                  L13_2 = L10_2
                  L14_2 = A1_2
                  L11_2(L12_2, L13_2, L14_2)
                end
              else
                L6_2 = A1_2.type
                L7_2 = L1_1.resonance_effect_type
                L7_2 = L7_2.group_remove_invulnerability
                if L6_2 == L7_2 then
                  L7_2 = A0_2
                  L6_2 = A0_2.select_group_targets
                  L8_2 = L4_2
                  L9_2 = A1_2
                  L6_2 = L6_2(L7_2, L8_2, L9_2)
                  L4_2 = L6_2
                  L6_2 = ipairs
                  L7_2 = L4_2
                  L6_2, L7_2, L8_2 = L6_2(L7_2)
                  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
                    L12_2 = L10_2
                    L11_2 = L10_2.remove_invincibility_buff
                    L11_2(L12_2)
                    L12_2 = A0_2
                    L11_2 = A0_2.play_effect
                    L13_2 = L10_2
                    L14_2 = A1_2
                    L11_2(L12_2, L13_2, L14_2)
                  end
                else
                  L6_2 = A1_2.type
                  L7_2 = L1_1.resonance_effect_type
                  L7_2 = L7_2.self_hit_shield
                  if L6_2 == L7_2 then
                    L7_2 = A0_2
                    L6_2 = A0_2.apply_hit_shield
                    L8_2 = A0_2.unit
                    L9_2 = A1_2.value
                    L10_2 = A1_2
                    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
                    if L6_2 then
                      L7_2 = A0_2
                      L6_2 = A0_2.play_effect
                      L8_2 = A0_2.unit
                      L9_2 = A1_2
                      L6_2(L7_2, L8_2, L9_2)
                    end
                  else
                    L6_2 = log
                    L6_2 = L6_2.error
                    L7_2 = "[Resonance] unsupported effect type"
                    L8_2 = A1_2.type
                    L9_2 = A0_2.def
                    L9_2 = L9_2.id
                    L6_2(L7_2, L8_2, L9_2)
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  ::lbl_368::
end

L4_1.apply_effect = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.apply_effect
  L3_2 = A0_2.def
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.level_def
  L1_2 = L1_2.second_effect
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.apply_effect
    L3_2 = A0_2.second_def
    L1_2(L2_2, L3_2)
  end
end

L4_1.apply = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.is_alive
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.unit
    L1_2 = L1_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.is_playing
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_20
    end
  end
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[Resonance] unit died or wave ended so resonance skipped"
  L3_2 = A0_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.id
  L1_2(L2_2, L3_2)
  do return end
  ::lbl_20::
  L1_2 = A0_2.failed_ults
  L1_2 = L1_2 + 1
  L2_2 = A0_2.level_def
  L2_2 = L2_2.guarantee_ult
  L1_2 = L1_2 >= L2_2
  L2_2 = L1_2 or L2_2
  if not L1_2 then
    L2_2 = A0_2.unit
    L2_2 = L2_2.battle
    L2_2 = L2_2.rand
    L3_2 = L2_2
    L2_2 = L2_2.rand
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.level_def
    L3_2 = L3_2.proc_chance
    L3_2 = L3_2 / 100
    L2_2 = L2_2 <= L3_2
  end
  if not L2_2 then
    L3_2 = A0_2.failed_ults
    L3_2 = L3_2 + 1
    A0_2.failed_ults = L3_2
    return
  end
  A0_2.failed_ults = 0
  L4_2 = A0_2
  L3_2 = A0_2.activate
  L3_2(L4_2)
end

L4_1.on_ultimate_finished = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.pending
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.pending
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.timer
    L7_2 = L7_2 - A1_2
    L6_2.timer = L7_2
    L7_2 = L6_2.timer
    if L7_2 <= 0 then
      L7_2 = L6_2.kind
      if L7_2 == "damage" then
        L7_2 = ipairs
        L8_2 = L6_2.targets
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L13_2 = A0_2
          L12_2 = A0_2.do_damage
          L14_2 = L11_2
          L15_2 = L6_2.amount
          L16_2 = L6_2.def
          L12_2(L13_2, L14_2, L15_2, L16_2)
        end
        L7_2 = L6_2.ticks
        L7_2 = L7_2 - 1
        L6_2.ticks = L7_2
        L7_2 = L6_2.ticks
        if 0 < L7_2 then
          L7_2 = L6_2.timer
          L8_2 = L6_2.interval
          L7_2 = L7_2 + L8_2
          L6_2.timer = L7_2
        else
          L7_2 = table
          L7_2 = L7_2.remove
          L8_2 = A0_2.pending
          L9_2 = L5_2
          L7_2(L8_2, L9_2)
        end
      else
        L7_2 = L6_2.kind
        if L7_2 == "resurrection_block" then
          L7_2 = ipairs
          L8_2 = L6_2.targets
          L7_2, L8_2, L9_2 = L7_2(L8_2)
          for L10_2, L11_2 in L7_2, L8_2, L9_2 do
            L13_2 = L11_2
            L12_2 = L11_2.delete_must_die
            L14_2 = L6_2.marker
            L12_2(L13_2, L14_2)
          end
          L7_2 = table
          L7_2 = L7_2.remove
          L8_2 = A0_2.pending
          L9_2 = L5_2
          L7_2(L8_2, L9_2)
        else
          L7_2 = L6_2.kind
          if L7_2 == "effect" then
            L7_2 = L6_2.effect
            L8_2 = L7_2
            L7_2 = L7_2.destroy
            L7_2(L8_2)
            L7_2 = table
            L7_2 = L7_2.remove
            L8_2 = A0_2.pending
            L9_2 = L5_2
            L7_2(L8_2, L9_2)
          end
        end
      end
    end
  end
end

L4_1.update = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.load_skill_icon
  L4_2 = "resonance_"
  L5_2 = A0_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.id
  L6_2 = "_icon"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.def
  L2_2 = L2_2.buff
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.buff
    L2_2 = L2_2.effect
    if L2_2 then
      L3_2 = A1_2
      L2_2 = A1_2.load_effect
      L4_2 = A0_2.def
      L4_2 = L4_2.buff
      L4_2 = L4_2.effect
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.effect
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.load_effect
    L4_2 = A0_2.def
    L4_2 = L4_2.effect
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.level_def
  L2_2 = L2_2.second_effect
  if L2_2 then
    L2_2 = A0_2.second_def
    L2_2 = L2_2.buff
    if L2_2 then
      L2_2 = A0_2.second_def
      L2_2 = L2_2.buff
      L2_2 = L2_2.effect
      if L2_2 then
        L3_2 = A1_2
        L2_2 = A1_2.load_effect
        L4_2 = A0_2.second_def
        L4_2 = L4_2.buff
        L4_2 = L4_2.effect
        L2_2(L3_2, L4_2)
      end
    end
    L2_2 = A0_2.second_def
    L2_2 = L2_2.effect
    if L2_2 then
      L3_2 = A1_2
      L2_2 = A1_2.load_effect
      L4_2 = A0_2.second_def
      L4_2 = L4_2.effect
      L2_2(L3_2, L4_2)
    end
  end
end

L4_1.preload_resources = L5_1
return L4_1
