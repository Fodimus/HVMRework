local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L4_1 = "battle.titan_unit"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.pet_unit"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.unit"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L5_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.put_to_battle
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.model
  L2_2 = L2_2.proto
  L2_2 = L2_2.is_season
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.play_effect
    L4_2 = {}
    L5_2 = L6_1.effects
    L5_2 = L5_2.by_name
    L5_2 = L5_2.HeroApprentice_epic_5_sp3_aura
    L4_2.def = L5_2
    L4_2.unremovable_effect = true
    L4_2.external = true
    L2_2(L3_2, L4_2)
  end
end

L8_1.put_to_battle = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.bg_name = A2_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = nil
  L3_2(L4_2, L5_2, L6_2)
end

L7_1._init = L9_1

function L9_1(A0_2)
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

L7_1.get_background_file = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.create_background
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_background_offset
  L1_2(L2_2)
end

L7_1.create_background = L9_1

function L9_1(A0_2)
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

L7_1.setup_background_offset = L9_1

function L9_1(A0_2)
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

L7_1.get_screen_step = L9_1

function L9_1(A0_2, A1_2)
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
            L7_2 = "[dc_battle]"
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
            L7_2 = "[dc_battle]"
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

L7_1.process_autoplay = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = L2_1.camp
  L4_2 = L4_2.left
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.current_skill
    if L6_2 then
      L6_2 = L5_2.current_skill
      L7_2 = L6_2
      L6_2 = L6_2.interrupt
      L6_2(L7_2)
    end
  end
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

L7_1.move_heroes_forward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.def
  L2_2 = L2_2.unit_type
  L3_2 = L2_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = L4_1
    L3_2 = A1_2
    L4_2 = A0_2.inverted
    return L2_2(L3_2, L4_2)
  else
    L2_2 = A1_2.def
    L2_2 = L2_2.unit_type
    L3_2 = L2_1.unit_type
    L3_2 = L3_2.titan
    if L2_2 == L3_2 then
      L2_2 = L3_1
      L3_2 = A1_2
      L4_2 = A0_2.inverted
      return L2_2(L3_2, L4_2)
    else
      L2_2 = L8_1
      L3_2 = A1_2
      L4_2 = A0_2.inverted
      return L2_2(L3_2, L4_2)
    end
  end
end

L7_1.create_unit_object = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.reuse_units
  if L2_2 then
    L2_2 = A0_2.reuse_units
    L3_2 = A1_2.unit_id
    L2_2 = L2_2[L3_2]
  end
  L3_2 = A0_2.units
  L4_2 = A1_2.unit_id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L3_2 = A0_2.units
    L4_2 = A1_2.unit_id
    L3_2 = L3_2[L4_2]
    L5_2 = L3_2
    L4_2 = L3_2.destroy
    L6_2 = A0_2
    L4_2(L5_2, L6_2)
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "BSBattle destroy copy unit"
    L6_2 = A1_2.unit_id
    L7_2 = A1_2.def
    L7_2 = L7_2.id
    L8_2 = A1_2.self_camp
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  L3_2 = L2_2 or L3_2
  if not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.create_unit_object
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if L2_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "BSBattle reuse_unit"
    L6_2 = A1_2.unit_id
    L7_2 = A1_2.def
    L7_2 = L7_2.id
    L8_2 = A1_2.self_camp
    L4_2(L5_2, L6_2, L7_2, L8_2)
  else
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "BSBattle add_unit"
    L6_2 = A1_2.unit_id
    L7_2 = A1_2.def
    L7_2 = L7_2.id
    L8_2 = A1_2.self_camp
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  L4_2 = assert
  L5_2 = A0_2.units
  L6_2 = A1_2.unit_id
  L5_2 = L5_2[L6_2]
  L5_2 = not L5_2
  L4_2(L5_2)
  L4_2 = A0_2.units
  L5_2 = A1_2.unit_id
  L4_2[L5_2] = L3_2
  A1_2.delegate = L3_2
  L4_2 = A1_2.self_camp
  L5_2 = L2_1.camp
  L5_2 = L5_2.right
  if L4_2 == L5_2 then
    L5_2 = L3_2
    L4_2 = L3_2.set_dir
    L6_2 = -1
    L4_2(L5_2, L6_2)
  else
    L5_2 = L3_2
    L4_2 = L3_2.set_dir
    L6_2 = 1
    L4_2(L5_2, L6_2)
  end
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.put_to_battle
    L6_2 = A0_2
    L4_2(L5_2, L6_2)
  else
    L3_2.battle = A0_2
  end
  L4_2 = A0_2.reuse_units
  if L4_2 then
    L4_2 = A0_2.reuse_units
    L5_2 = A1_2.unit_id
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L4_2 = A0_2.reuse_units
      L5_2 = A1_2.unit_id
      L4_2[L5_2] = nil
      L4_2 = next
      L5_2 = A0_2.reuse_units
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        A0_2.reuse_units = nil
      end
    end
  end
end

L7_1.add_unit = L9_1
return L7_1
