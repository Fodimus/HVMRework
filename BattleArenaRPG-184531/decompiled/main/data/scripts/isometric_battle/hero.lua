local L0_99542, L6_99548 = require, "utils.common"
L0_99542 = L0_99542(L6_99548)
L6_99548 = require
local L6_99548, L2_99544 = L6_99548("battle.unit"), "battle.unit"
L2_99544 = require
local L2_99544, L3_99545 = L2_99544("isometric_battle.hp_bar"), "isometric_battle.hp_bar"
L3_99545 = require
L3_99545 = L3_99545("model.defs")
local L4_99546 = L0_99542.class, L6_99548
local L4_99546, L5_99547 = L4_99546(L6_99548), L6_99548

function L5_99547(A0_99549, A1_99550)
  local L2_99551, L5_99554 = L2_99544, A0_99549.model
  L5_99554 = L5_99554.is_player
  L5_99554 = L5_99554(L5_99554)
  local L2_99551, L4_99553 = L2_99551(L5_99554, A0_99549), A0_99549
  A0_99549.bars = L2_99551
  if A1_99550 then
    L2_99551 = A0_99549.bars
    L2_99551 = L2_99551._transform
    L2_99551.ScaleX = -1
  end
  L2_99551 = A0_99549.bars
  L5_99554 = L2_99551
  L2_99551 = L2_99551.update_pos
  L4_99553 = A0_99549.pos_transform
  L4_99553 = L4_99553.TranslateX
  local L6_99555, L7_99556 = A0_99549.pos_transform.TranslateX, A0_99549:get_hp_pos()
  L2_99551(L5_99554, L4_99553, L6_99555, L7_99556, A0_99549:get_hp_pos())
end

L4_99546.initialize_bars = L5_99547
L5_99547 = 1

function L4_99546.do_highligt(A0_99557)
  if A0_99557.highligt_pr_start and A0_99557.highligt_pr_start > 0 then
    return
  end
  A0_99557.highligt_pr_start = (A0_99557.highligt_pr_start or 0) + 1
  A0_99557.battle.thread:RemoveThread(A0_99557.highligt_pr)
  A0_99557.highligt_ctr.Begin = A0_99557.highligt.Value
  A0_99557.highligt_ctr.End = L5_99547
  A0_99557.highligt_pr.Time = 0.05
  A0_99557.highligt_pr:Stop()
  A0_99557.highligt_pr:Start()
  
  function A0_99557.highligt_pr.OnEnd()
    local L2_99563 = A0_99557.highligt_pr_start
    L2_99563 = A0_99557.highligt_pr_start or 0
    L2_99563 = L2_99563 - 1
    A0_99557.highligt_pr_start = L2_99563
    L2_99563 = A0_99557.highligt_ctr
    L2_99563.Begin = A0_99557.highligt.Value
    L2_99563 = A0_99557.highligt_ctr
    L2_99563.End = 0
    L2_99563 = A0_99557.highligt_pr
    L2_99563.Time = 0.1
    L2_99563 = A0_99557.highligt_pr
    L2_99563.OnEnd = nil
    L2_99563 = A0_99557.highligt_pr
    L2_99563 = L2_99563.Stop
    L2_99563(L2_99563)
    L2_99563 = A0_99557.highligt_pr
    L2_99563 = L2_99563.Start
    L2_99563(L2_99563)
    L2_99563 = A0_99557.battle
    L2_99563 = L2_99563.thread
    L2_99563 = L2_99563.RemoveThread
    L2_99563(L2_99563, A0_99557.highligt_pr)
    L2_99563 = A0_99557.battle
    L2_99563 = L2_99563.thread
    L2_99563 = L2_99563.AddThread
    local L1_99562 = L2_99563, A0_99557.highligt_pr
    L2_99563(L1_99562, A0_99557.highligt_pr)
  end
  
  local L1_99558, L2_99559 = A0_99557.battle.thread.AddThread, A0_99557.battle.thread, A0_99557.highligt_pr
  L1_99558(L2_99559, A0_99557.highligt_pr)
  local L3_99560 = A0_99557.highligt_pr
end

function L4_99546.get_hp_pos(A0_99564)
  local L1_99565 = A0_99564.get_slot_pos, A0_99564, "effects_top"
  L1_99565 = L1_99565(A0_99564, "effects_top")
  local L2_99566, L3_99567 = A0_99564.model:get_unit_scale(), A0_99564.model
  L3_99567 = L1_99565.y
  L3_99567 = L3_99567 + 30
  L3_99567 = L3_99567 * L2_99566
  L1_99565.y = L3_99567
  L3_99567 = L1_99565.x
  L3_99567 = L3_99567 * L2_99566
  L1_99565.x = L3_99567
  return L1_99565
end

function L4_99546.update(A0_99568, A1_99569)
  L4_99546.baseclass.update(A0_99568, A1_99569)
  if A0_99568.last_version then
    if A0_99568.last_version.skeleton and A0_99568.last_version.skeleton.controller then
      local L3_99570 = A0_99568.last_version.update, A0_99568.last_version, A1_99569
      L3_99570(A0_99568.last_version, A1_99569)
      local L4_99571 = A0_99568.last_version
      repeat
        do break end -- pseudo-goto
        A0_99568.last_version = nil
      until true
    end
  end
end

function L4_99546.do_update_position(A0_99572, A1_99573, A2_99574)
  local L3_99575, L4_99576, L5_99577, L6_99578, L7_99579, L8_99580, L9_99581, L10_99582
  L3_99575 = A0_99572.model
  L4_99576 = L3_99575.battle
  L4_99576 = L4_99576.tick
  L5_99577 = A0_99572.offline
  if not L5_99577 then
    L5_99577 = A0_99572.tick
    if L5_99577 ~= L4_99576 then
      L5_99577 = 1
      L6_99578 = L3_99575.buff_effects
      L6_99578 = L6_99578.frozen
      if not L6_99578 then
        L6_99578 = L3_99575.frozen_model
        if not L6_99578 then
          goto lbl_19
        end
      end
      L5_99577 = 0
      ::lbl_19::
      A0_99572.tick = L4_99576
      L6_99578 = L3_99575.position
      L7_99579 = L3_99575.prev_position
      L8_99580 = L7_99579[1]
      if L8_99580 ~= 0 then
        L8_99580 = L7_99579[2]
        if L8_99580 ~= 0 then
          L8_99580 = A0_99572.position
          L9_99581 = L7_99579[1]
          L8_99580.x = L9_99581
          L8_99580 = A0_99572.position
          L9_99581 = L7_99579[2]
          L8_99580.y = L9_99581
      end
      else
        L8_99580 = A0_99572.position
        L9_99581 = L6_99578[1]
        L8_99580.x = L9_99581
        L8_99580 = A0_99572.position
        L9_99581 = L6_99578[2]
        L8_99580.y = L9_99581
      end
      L8_99580 = A0_99572.velocity
      L9_99581 = L6_99578[1]
      L10_99582 = L7_99579[1]
      L9_99581 = L9_99581 - L10_99582
      L10_99582 = L3_99575.battle
      L10_99582 = L10_99582.tick_interval
      L9_99581 = L9_99581 / L10_99582
      L9_99581 = L9_99581 * L5_99577
      L8_99580.x = L9_99581
      L8_99580 = A0_99572.velocity
      L9_99581 = L6_99578[2]
      L10_99582 = L7_99579[2]
      L9_99581 = L9_99581 - L10_99582
      L10_99582 = L3_99575.battle
      L10_99582 = L10_99582.tick_interval
      L9_99581 = L9_99581 / L10_99582
      L9_99581 = L9_99581 * L5_99577
      L8_99580.y = L9_99581
  end
  else
    L5_99577 = A0_99572.position
    L6_99578 = A0_99572.position
    L6_99578 = L6_99578.x
    L7_99579 = A0_99572.velocity
    L7_99579 = L7_99579.x
    L7_99579 = L7_99579 * A2_99574
    L6_99578 = L6_99578 + L7_99579
    L5_99577.x = L6_99578
    L5_99577 = A0_99572.position
    L6_99578 = A0_99572.position
    L6_99578 = L6_99578.y
    L7_99579 = A0_99572.velocity
    L7_99579 = L7_99579.y
    L7_99579 = L7_99579 * A2_99574
    L6_99578 = L6_99578 + L7_99579
    L5_99577.y = L6_99578
  end
end

function L4_99546.drop_exp(A0_99583, A1_99584)
  local L3_99585 = A0_99583.battle.add_exp, A0_99583.battle, A1_99584
  L3_99585(A0_99583.battle, A1_99584)
  local L4_99586 = A0_99583.battle
end

function L4_99546.on_dead(A0_99587)
  local L1_99588 = L4_99546.baseclass.on_dead, A0_99587
  L1_99588(A0_99587)
  L1_99588 = A0_99587.model
  L1_99588 = L1_99588.exp
  if L1_99588 and 0 < L1_99588 then
    local L2_99589, L3_99590 = A0_99587.drop_exp, A0_99587, L1_99588
    L2_99589(L3_99590, L1_99588)
    local L4_99591 = L1_99588
  end
end

function L4_99546.put_to_battle(A0_99592, A1_99593)
  L4_99546.baseclass.put_to_battle(A0_99592, A1_99593)
  if A0_99592.model.proto.is_season then
    local L2_99594, L3_99595 = A0_99592.play_effect, A0_99592, {
      def = L3_99545.effects.by_name.HeroApprentice_epic_5_sp3_aura
    }
    local L5_99597 = {
      def = L3_99545.effects.by_name.HeroApprentice_epic_5_sp3_aura
    }
    L5_99597.unremovable_effect = true
    L5_99597.external = true
    L2_99594(L3_99595, L5_99597)
  end
end

function L4_99546.show_hp_bar(A0_99598)
  local L1_99599 = L4_99546.baseclass.show_hp_bar, A0_99598
  L1_99599(A0_99598)
  local L2_99600 = A0_99598
  L1_99599 = A0_99598.model
  L2_99600 = A0_99598.model
  L2_99600 = L2_99600.hide_hp_level
  L2_99600 = L2_99600 - 1
  L1_99599.hide_hp_level = L2_99600
end

function L4_99546.hide_hp_bar(A0_99601)
  A0_99601.model.hide_hp_level = A0_99601.model.hide_hp_level + 1
  A0_99601.bars:hide()
  local L1_99602, L2_99603 = A0_99601.bars.hide, A0_99601.bars
end

function L4_99546.play_portal_anim(A0_99604)
  A0_99604.model.in_portal = true
  A0_99604:hide_hp_bar()
  A0_99604.cm.Alpha = 0
  A0_99604.portal_thread = Sandbox.LuaThread(function()
    local L0_99608 = L0_99542.pause, 0.8
    L0_99608(0.8)
    local L1_99609 = 0.8
    L0_99608 = {}
    L0_99608.name = "/images/scenes/dungeon/map/portal_anim.nxa"
    L0_99608.slot = "effects_bottom"
    L0_99608.z = 0
    L0_99608.scale = 0.05
    L1_99609 = {}
    L1_99609.def = {
      name = "portal_anim",
      animations = {}
    }
    L1_99609.external = true
    L1_99609.scale = {0.5, 0.5}
    table.insert(L1_99609.def.animations, L0_99608)
    A0_99604:play_effect(L1_99609)
    A0_99604:make_visible({alpha = 1, time = 0.5})
    local L4_99612 = A0_99604.make_visible
    L4_99612 = L0_99542.pause
    L4_99612(0.7)
    L4_99612 = A0_99604
    L4_99612 = L4_99612.show_hp_bar
    L4_99612(L4_99612)
    local L3_99611 = L4_99612
    L4_99612 = A0_99604.model
    L4_99612.in_portal = nil
    A0_99604.portal_thread = nil
  end)
  local L1_99605, L2_99606 = A0_99604.thread.AddThread, A0_99604.thread, A0_99604.portal_thread
  L1_99605(L2_99606, A0_99604.portal_thread)
  local L3_99607 = A0_99604.portal_thread
end

return L4_99546
