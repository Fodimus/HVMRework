local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.engine"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2, A2_2)
  A0_2.battle = A1_2
  A0_2._full_map = A2_2
  A1_2.objects_map_cnt = A0_2
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.check_touch
  L4_2 = A1_2
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
end

L2_1.on_mouse_down = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_up
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1.on_mouse_up = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.start_mouse_pos
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_move
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L2_1.on_mouse_move = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.reset_selection
  L1_2(L2_2)
end

L2_1.on_mouse_lost_focus = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_hover
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1.on_mouse_move_inactive = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2.battle
  L3_2 = L3_2.active
  if not L3_2 then
    return
  end
  L3_2 = {}
  L4_2 = A1_2.x
  L3_2.x = L4_2
  L4_2 = A1_2.y
  L3_2.y = L4_2
  A0_2.start_mouse_pos = L3_2
  L3_2 = A0_2._buildings_list
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.init_buildings_list
    L3_2(L4_2)
  end
  L3_2 = nil
  L4_2 = A0_2._buildings_list
  L4_2 = #L4_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2._buildings_list
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.check_touch
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.check_touch
      L11_2 = A1_2
      L12_2 = A2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 then
        L3_2 = L8_2
        break
      end
    end
  end
  L4_2 = A0_2._handler
  if L4_2 ~= L3_2 then
    L4_2 = A0_2._handler
    if L4_2 then
      L4_2 = A0_2._handler
      L4_2 = L4_2.clear_hover
      if L4_2 then
        L4_2 = A0_2._handler
        L5_2 = L4_2
        L4_2 = L4_2.clear_hover
        L4_2(L5_2)
      end
    end
    if L3_2 then
      L4_2 = L3_2.set_hover
      if L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.set_hover
        L4_2(L5_2)
      end
    end
    A0_2._handler = L3_2
  end
end

L2_1.check_touch = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.active
  if not L2_2 then
    return
  end
  L2_2 = application
  L2_2 = L2_2.desktop_ui
  if not L2_2 then
    return
  end
  L2_2 = nil
  L3_2 = A0_2._buildings_list
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.init_buildings_list
    L3_2(L4_2)
  end
  L3_2 = A0_2._buildings_list
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2._buildings_list
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.check_touch
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.check_touch
      L10_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L2_2 = L7_2
        break
      end
    end
  end
  if L2_2 then
    L3_2 = A0_2._hover
    if not L3_2 then
      L3_2 = GHL
      L3_2 = L3_2.SystemCursor
      if L3_2 then
        L3_2 = application
        L3_2 = L3_2.app
        L4_2 = GHL
        L4_2 = L4_2.SystemCursor
        L4_2 = L4_2.SYSTEM_CURSOR_HAND
        L3_2.Cursor = L4_2
      end
  end
  elseif not L2_2 then
    L3_2 = A0_2._hover
    if L3_2 then
      L3_2 = GHL
      L3_2 = L3_2.SystemCursor
      if L3_2 then
        L3_2 = application
        L3_2 = L3_2.app
        L4_2 = GHL
        L4_2 = L4_2.SystemCursor
        L4_2 = L4_2.SYSTEM_CURSOR_DEFAULT
        L3_2.Cursor = L4_2
      end
    end
  end
  L3_2 = A0_2._hover
  if L3_2 ~= L2_2 then
    L3_2 = A0_2._hover
    if L3_2 then
      L3_2 = A0_2._hover
      L3_2 = L3_2.clear_hover
      if L3_2 then
        L3_2 = A0_2._hover
        L4_2 = L3_2
        L3_2 = L3_2.clear_hover
        L3_2(L4_2)
      end
    end
    if L2_2 then
      L3_2 = L2_2.set_hover
      if L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.set_hover
        L3_2(L4_2)
      end
    end
  end
  A0_2._hover = L2_2
end

L2_1.check_hover = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._handler
  if L1_2 then
    L1_2 = A0_2._handler
    L1_2 = L1_2.clear_hover
    if L1_2 then
      L1_2 = A0_2._handler
      L2_2 = L1_2
      L1_2 = L1_2.clear_hover
      L1_2(L2_2)
    end
  end
  A0_2._handler = nil
  L1_2 = A0_2._hover
  if L1_2 then
    L1_2 = A0_2._hover
    L1_2 = L1_2.clear_hover
    if L1_2 then
      L1_2 = A0_2._hover
      L2_2 = L1_2
      L1_2 = L1_2.clear_hover
      L1_2(L2_2)
    end
  end
  A0_2._hover = nil
end

L2_1.reset_selection = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._handler
  if L2_2 then
    L2_2 = A0_2._handler
    if L2_2 then
      L2_2 = A0_2._handler
      L2_2 = L2_2.clear_hover
      if L2_2 then
        L2_2 = A0_2._handler
        L3_2 = L2_2
        L2_2 = L2_2.clear_hover
        L2_2(L3_2)
      end
    end
    L2_2 = A0_2._hover
    if L2_2 then
      L2_2 = A0_2._hover
      L3_2 = A0_2._handler
      if L2_2 == L3_2 then
        A0_2._hover = nil
      end
    end
    A0_2._handler = nil
  end
end

L2_1.check_up = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.active
  if not L2_2 then
    return
  end
  L2_2 = A0_2._handler
  if L2_2 then
    L2_2 = math
    L2_2 = L2_2.abs
    L3_2 = A1_2.x
    L4_2 = A0_2.start_mouse_pos
    L4_2 = L4_2.x
    L3_2 = L3_2 - L4_2
    L2_2 = L2_2(L3_2)
    if L2_2 < 15 then
      L2_2 = math
      L2_2 = L2_2.abs
      L3_2 = A1_2.y
      L4_2 = A0_2.start_mouse_pos
      L4_2 = L4_2.y
      L3_2 = L3_2 - L4_2
      L2_2 = L2_2(L3_2)
      if L2_2 < 15 then
        return
    end
  end
  else
    L3_2 = A0_2
    L2_2 = A0_2.check_touch
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L2_1.check_move = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = {}
  A0_2._buildings_list = L1_2
  L1_2 = {}
  L2_2 = A0_2.battle
  L2_2 = L2_2.model
  L2_2 = L2_2.main_hero
  if L2_2 then
    L3_2 = L1_1.iso_to_grid
    L4_2 = L2_2.position
    L4_2 = L4_2[1]
    L5_2 = L2_2.position
    L5_2 = L5_2[2]
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L2_2
    L4_2 = L2_2.find_island
    L6_2 = L3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L6_2 = 0
    L7_2 = 10
    if not L5_2 then
      L5_2 = 0
    else
      L6_2 = L5_2 - 1
      L7_2 = L5_2 + 1
    end
    L8_2 = ipairs
    L9_2 = A0_2.battle
    L9_2 = L9_2.model
    L9_2 = L9_2.interest_points
    if not L9_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.proto
      if L13_2 then
        L13_2 = L12_2.proto
        L13_2 = L13_2.island_id
        if L13_2 then
          goto lbl_43
        end
      end
      L13_2 = L12_2.island_id
      ::lbl_43::
      if L13_2 then
        L14_2 = A0_2._full_map
        if L14_2 or L6_2 <= L13_2 and L7_2 >= L13_2 then
          L14_2 = L12_2._interest_type
          if L14_2 ~= "task_point" then
            L14_2 = L12_2.delegate
            if L14_2 then
              L14_2 = table
              L14_2 = L14_2.insert
              L15_2 = A0_2._buildings_list
              L16_2 = L12_2.delegate
              L14_2(L15_2, L16_2)
              L14_2 = L12_2.delegate
              L1_2[L14_2] = true
            end
          end
        end
      end
    end
    L8_2 = A0_2.battle
    L8_2 = L8_2.model
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_pack
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.anchor
      L13_2 = L13_2.island_id
      if not L13_2 then
        L13_2 = nil
      end
      if L13_2 then
        L14_2 = A0_2._full_map
        if L14_2 or L6_2 <= L13_2 and L7_2 >= L13_2 then
          L14_2 = ipairs
          L15_2 = L12_2.monsters
          if not L15_2 then
            L15_2 = {}
          end
          L14_2, L15_2, L16_2 = L14_2(L15_2)
          for L17_2, L18_2 in L14_2, L15_2, L16_2 do
            L19_2 = L18_2.delegate
            if L19_2 then
              L19_2 = L18_2.delegate
              L19_2 = L1_2[L19_2]
              if not L19_2 then
                L19_2 = table
                L19_2 = L19_2.insert
                L20_2 = A0_2._buildings_list
                L21_2 = L18_2.delegate
                L19_2(L20_2, L21_2)
                L19_2 = L18_2.delegate
                L1_2[L19_2] = true
              end
            end
          end
        end
      end
    end
    L8_2 = ipairs
    L9_2 = A0_2.battle
    L9_2 = L9_2.model
    L9_2 = L9_2.collectables
    if not L9_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.proto
      if L13_2 then
        L13_2 = L12_2.proto
        L13_2 = L13_2.island_id
        if L13_2 then
          goto lbl_128
        end
      end
      L13_2 = nil
      ::lbl_128::
      if L13_2 then
        L14_2 = A0_2._full_map
        if L14_2 or L6_2 <= L13_2 and L7_2 >= L13_2 then
          L14_2 = L12_2.delegate
          if L14_2 then
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = A0_2._buildings_list
            L16_2 = L12_2.delegate
            L14_2(L15_2, L16_2)
          end
        end
      end
    end
  end
end

L2_1.init_buildings_list = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.reset_selection
  L1_2(L2_2)
  L1_2 = A0_2._full_map
  if not L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2._buildings_list
    if not L2_2 then
      L2_2 = {}
    end
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = L5_2.clear_hover
      if L6_2 then
        L7_2 = L5_2
        L6_2 = L5_2.clear_hover
        L6_2(L7_2)
      end
    end
    A0_2._buildings_list = nil
  end
end

L2_1.reset_buildings_list = L3_1
return L2_1
