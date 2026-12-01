local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.titans_arena_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = "[titans_arena]"
L7_1 = require
L8_1 = "battle.pvp_battle"
L7_1 = L7_1(L8_1)
L8_1 = L7_1.center_background
L5_1.center_background = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = Sandbox
  L1_2 = L1_2.ThreadsMgr
  L1_2 = L1_2()
  A0_2.thread = L1_2
  A0_2.bg = "bg_titans_arena"
  L1_2 = {}
  A0_2.units = L1_2
  L1_2 = {}
  A0_2.projectiles = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_scene
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_background
  L1_2(L2_2)
end

L5_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A1_2.battle_id
  A0_2.battle_id = L4_2
  L4_2 = A1_2.battle_start_at
  A0_2.battle_start_at = L4_2
  A0_2.opponent = A2_2
  L5_2 = A0_2
  L4_2 = A0_2.load_heroes_data
  L6_2 = A3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.load_enemies_data
  L6_2 = A2_2.units
  L4_2(L5_2, L6_2)
end

L5_1.setup_battle = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.battle_start_at
    L6_2.selected_at = L7_2
  end
  A0_2.heroes_data = A1_2
end

L5_1.load_heroes_data = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.battle_start_at
    L6_2.selected_at = L7_2
  end
  A0_2.enemies_data = A1_2
end

L5_1.load_enemies_data = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._battle_started
  if L1_2 then
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = L6_1
    L3_2 = "cancel"
    L1_2(L2_2, L3_2)
    A0_2._canceled = true
  end
end

L5_1.cancel = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.create
  L2_2 = L4_1.instance
  L3_2 = A0_2.battle_start_at
  L4_2 = A0_2.battle_id
  L5_2 = A0_2.heroes_data
  L6_2 = A0_2.enemies_data
  L7_2 = A0_2.opponent
  L7_2 = L7_2.battle_options
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = L1_2
  L5_2 = nil
  L2_2(L3_2, L4_2, L5_2)
  A0_2._battle_started = true
end

L5_1.setup = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = nil
  L2_2(L3_2, L4_2, L5_2)
  A0_2._battle_started = true
end

L5_1.setup_for_replay = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = A0_2.bg
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.background_file
  L2_2 = "gamedata/art/backgrounds/"
  L3_2 = A0_2.bg
  L2_2 = L2_2 .. L3_2
  return L1_2(L2_2)
end

L5_1.get_background_file = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.load_background
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.center_background
  L1_2(L2_2)
end

L5_1.load_background = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.autoplay
  if L2_2 then
    L2_2 = A0_2.model
    L2_2 = L2_2.running
    if L2_2 then
      L2_2 = A0_2.active
      if L2_2 then
        L2_2 = A0_2._autoplay_tick
        if L2_2 then
          L2_2 = A0_2._autoplay_tick
          L3_2 = A0_2.model
          L3_2 = L3_2.tick
          if L2_2 == L3_2 then
            return
          end
        end
        L2_2 = A0_2.model
        L2_2 = L2_2.tick
        A0_2._autoplay_tick = L2_2
        L2_2 = A0_2.model
        L3_2 = L2_2
        L2_2 = L2_2.foreach_alive_unit
        L4_2 = L2_1.camp
        L4_2 = L4_2.both
        L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
        for L5_2 in L2_2, L3_2, L4_2 do
          L6_2 = L5_2.can_cast_manual
          if L6_2 then
            L6_2 = log
            L6_2 = L6_2.debug
            L7_2 = L6_1
            L8_2 = "[autoplay]"
            L9_2 = "unit cast manual skill"
            L10_2 = L5_2.unit_id
            L11_2 = "at"
            L12_2 = A0_2.model
            L12_2 = L12_2.tick
            L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
            L7_2 = L5_2
            L6_2 = L5_2.emmit_cast_manual_skill
            L6_2(L7_2)
          end
        end
    end
  end
  else
    L2_2 = A0_2.model
    L2_2 = L2_2.running
    if L2_2 then
      L2_2 = A0_2.active
      if L2_2 then
        L2_2 = A0_2._autoplay_tick
        if L2_2 then
          L2_2 = A0_2._autoplay_tick
          L3_2 = A0_2.model
          L3_2 = L3_2.tick
          if L2_2 == L3_2 then
            return
          end
        end
        L2_2 = A0_2.model
        L2_2 = L2_2.tick
        A0_2._autoplay_tick = L2_2
        L2_2 = A0_2.model
        L3_2 = L2_2
        L2_2 = L2_2.foreach_alive_unit
        L4_2 = L2_1.camp
        L4_2 = L4_2.right
        L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
        for L5_2 in L2_2, L3_2, L4_2 do
          L6_2 = L5_2.can_cast_manual
          if L6_2 then
            L6_2 = log
            L6_2 = L6_2.debug
            L7_2 = L6_1
            L8_2 = "[autoplay]"
            L9_2 = "unit cast manual skill"
            L10_2 = L5_2.unit_id
            L11_2 = "at"
            L12_2 = A0_2.model
            L12_2 = L12_2.tick
            L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
            L7_2 = L5_2
            L6_2 = L5_2.emmit_cast_manual_skill
            L6_2(L7_2)
          end
        end
      end
    end
  end
end

L5_1.process_autoplay = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.ui
  if L2_2 then
    L2_2 = A0_2.ui
    L2_2 = L2_2.on_unit_dead
    if L2_2 then
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.add_popup
      L4_2 = {}
      L5_2 = TRSTR
      L5_2 = L5_2.icon_titan_soul
      L4_2.str = L5_2
      L4_2.pause = 0.5
      
      function L5_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2.ui
        L2_3 = L1_3
        L1_3 = L1_3.on_unit_dead
        L3_3 = A0_3
        L4_3 = A1_2.delegate
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L4_2.on_end = L5_2
      L2_2(L3_2, L4_2)
    end
  end
end

L5_1.show_soul = L8_1
return L5_1
