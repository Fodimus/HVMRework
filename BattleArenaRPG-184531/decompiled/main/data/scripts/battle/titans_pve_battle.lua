local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.bg_name = A2_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = nil
  L3_2(L4_2, L5_2, L6_2)
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.bg_name
  if not L1_2 then
    L1_2 = "bg_ch_4_st_3"
  end
  L2_2 = application
  L2_2 = L2_2.background_file
  L3_2 = "gamedata/art/backgrounds/"
  L4_2 = L1_2
  L3_2 = L3_2 .. L4_2
  return L2_2(L3_2)
end

L3_1.get_background_file = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.create_background
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_background_offset
  L1_2(L2_2)
end

L3_1.create_background = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.model
  L1_2 = L1_2.waves_count
  L1_2 = L1_2 - 1
  L2_2 = 0
  L3_2 = 0
  L4_2 = A0_2.background
  L4_2 = L4_2.Width
  L5_2 = A0_2.background_container
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.ScaleX
  L4_2 = L4_2 * L5_2
  if L1_2 ~= 0 then
    L6_2 = A0_2
    L5_2 = A0_2.get_screen_step
    L5_2 = L5_2(L6_2)
    L2_2 = L5_2
    L5_2 = application
    L5_2 = L5_2.size
    L5_2 = L5_2.width
    L5_2 = L4_2 - L5_2
    L6_2 = L2_2 * L1_2
    L3_2 = L5_2 - L6_2
  else
    L5_2 = application
    L5_2 = L5_2.size
    L5_2 = L5_2.width
    L5_2 = L4_2 - L5_2
    L3_2 = L5_2 * 0.5
  end
  L5_2 = A0_2.background_container
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = -L3_2
  L5_2.TranslateX = L6_2
  L5_2 = -L3_2
  A0_2.start_offset = L5_2
end

L3_1.setup_background_offset = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.model
  L1_2 = L1_2.battle_def
  L1_2 = L1_2.waves
  L1_2 = #L1_2
  L2_2 = A0_2.background
  L2_2 = L2_2.Width
  L3_2 = A0_2.background_container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.ScaleX
  L2_2 = L2_2 * L3_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L2_2 - L3_2
  L4_2 = L1_2 - 1
  L3_2 = L3_2 / L4_2
  return L3_2
end

L3_1.get_screen_step = L4_1

function L4_1(A0_2, A1_2)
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
            L7_2 = "[titans_battle]"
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
            L7_2 = "[titans_battle]"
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

L3_1.process_autoplay = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "battle.transition_wave"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.move_heroes_forward
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
end

L3_1.move_heroes_forward = L4_1
return L3_1
