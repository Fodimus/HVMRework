local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.stage_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L3_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.campaign_task = A3_2
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.campaign_task
  if L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.wave_id
    if L2_2 then
      L2_2 = A0_2.model
      L2_2 = L2_2.wave_id
      L3_2 = A0_2.campaign_task
      L3_2 = L3_2.wave_id
      L2_2 = L2_2 == L3_2
    end
  end
  if L2_2 then
    L3_2 = A0_2.model
    L4_2 = L3_2
    L3_2 = L3_2.block_attack
    L3_2(L4_2)
  end
  L3_2 = L3_1.baseclass
  L3_2 = L3_2.move_heroes_forward
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  if L2_2 then
    L3_2 = true
    while L3_2 do
      L4_2 = coroutine
      L4_2 = L4_2.yield
      L4_2()
      L3_2 = false
      L4_2 = pairs
      L5_2 = A0_2.units
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.model
        L9_2 = L9_2.action_name
        if L9_2 == "Move" then
          L9_2 = L8_2.model
          L9_2 = L9_2.relic_ban
          if not L9_2 then
            L3_2 = true
            break
          end
        end
      end
    end
    L4_2 = A0_2.ui
    L5_2 = L4_2
    L4_2 = L4_2.show_dialog
    L4_2(L5_2)
    L4_2 = A0_2.model
    L5_2 = L4_2
    L4_2 = L4_2.unblock_attack
    L4_2(L5_2)
  end
end

L3_1.move_heroes_forward = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.battle_pause
  L1_2(L2_2)
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.get_pause_level
  L1_2 = L1_2(L2_2)
  if L1_2 == 1 then
    L1_2 = A0_2.model
    L2_2 = L1_2
    L1_2 = L1_2.foreach_alive_unit
    L3_2 = L2_1.camp
    L3_2 = L3_2.both
    L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
    for L4_2 in L1_2, L2_2, L3_2 do
      L5_2 = L4_2.state
      L6_2 = L2_1.unit_state
      L6_2 = L6_2.idle
      if L5_2 ~= L6_2 then
        L6_2 = L4_2
        L5_2 = L4_2.do_idle
        L5_2(L6_2)
      end
      L5_2 = L4_2.delegate
      if L5_2 then
        L6_2 = L4_2
        L5_2 = L4_2.is_alive
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L5_2 = L4_2.delegate
          L6_2 = L5_2
          L5_2 = L5_2.freeze
          L5_2(L6_2)
        end
      end
    end
    L2_2 = A0_2
    L1_2 = A0_2.freeze_begin
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.frozen_units
    L1_2(L2_2)
  end
end

L3_1.pause_battle = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.battle_resume
  L1_2(L2_2)
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.get_pause_level
  L1_2 = L1_2(L2_2)
  if L1_2 == 0 then
    L2_2 = A0_2
    L1_2 = A0_2.freeze_end
    L1_2(L2_2)
    L1_2 = A0_2.model
    L2_2 = L1_2
    L1_2 = L1_2.foreach_alive_unit
    L3_2 = L2_1.camp
    L3_2 = L3_2.both
    L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
    for L4_2 in L1_2, L2_2, L3_2 do
      L5_2 = L4_2.delegate
      if L5_2 then
        L5_2 = L4_2.delegate
        L6_2 = L5_2
        L5_2 = L5_2.unfreeze
        L5_2(L6_2)
      end
    end
  end
end

L3_1.resume_battle = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.attack_is_blocked
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.process_autoplay
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L3_1.process_autoplay = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.get_pause_level
  L2_2 = L2_2(L3_2)
  if 0 < L2_2 then
    return
  end
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.process_tick
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.process_tick = L4_1
L4_1 = Sandbox
L4_1 = L4_1.Vector2f

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_1
    L7_2 = L5_2.model
    L7_2 = L7_2.velocity
    L7_2 = L7_2[1]
    L8_2 = L5_2.model
    L8_2 = L8_2.velocity
    L8_2 = L8_2[2]
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.velocity = L6_2
  end
end

L3_1.frozen_units = L5_1
return L3_1
