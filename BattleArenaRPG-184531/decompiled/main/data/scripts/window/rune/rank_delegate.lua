local L0_281459 = require, "utils.common"
local L0_281459, L1_281460 = L0_281459("utils.common"), "utils.common"
L1_281460 = require
local L1_281460, L2_281461 = L1_281460("ui.tap_helper"), "ui.tap_helper"
L2_281461 = require
local L2_281461, L3_281462 = L2_281461("ui.rune_cell"), "ui.rune_cell"
L3_281462 = require
L3_281462 = L3_281462("ui.utils")
local L4_281463 = L0_281459.class, L1_281460
local L4_281463, L5_281464 = L4_281463(L1_281460), L1_281460

function L5_281464(A0_281465, A1_281466, A2_281467, A3_281468)
  local L6_281471 = L4_281463.baseclass._init, A0_281465, A1_281466, A2_281467
  L6_281471(A0_281465, A1_281466, A2_281467)
  local L7_281472 = A0_281465
  L6_281471 = L3_281462.setup_scroll_list_as_static_container
  L7_281472 = A1_281466
  L6_281471(L7_281472)
  A0_281465.window = A3_281468
  L6_281471 = {}
  A0_281465.add_runes = L6_281471
  L7_281472 = A0_281465
  L6_281471 = A0_281465.reset
  L6_281471(L7_281472)
end

L4_281463._init = L5_281464

function L5_281464(A0_281473)
  A0_281473.add_runes = {}
end

L4_281463.reset = L5_281464

function L5_281464(A0_281474, A1_281475)
  local L2_281476, L3_281477 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/rune/selectable_cell.layout"
  local L4_281478 = "ui/rune/selectable_cell.layout", ""
  local L5_281479 = "", A1_281475
  local L2_281476, L6_281480 = L2_281476(L3_281477, L4_281478, L5_281479, A1_281475), A1_281475
  if not L2_281476 then
    L3_281477 = nil
    return L3_281477
  end
  L3_281477 = L2_281476[1]
  return L3_281477
end

L4_281463.create_list_widget = L5_281464

function L5_281464(A0_281481, A1_281482, A2_281483, A3_281484)
  local L4_281485, L5_281486
  L4_281485 = A3_281484.update
  if not L4_281485 then
    return
  end
  L4_281485 = false
  L5_281486 = A0_281481.add_runes
  L5_281486 = L5_281486[1]
  if L5_281486 then
    L4_281485 = L4_281485 or L5_281486.def.quality ~= A2_281483.def.quality
  end
  A1_281482:findWidget("cell").visible = true
  local L6_281487, L7_281488 = A1_281482.findWidget, A1_281482, "item_container"
  L6_281487 = L6_281487(L7_281488, "item_container")
  L7_281488 = A2_281483.count
  local L7_281488, L8_281489 = L7_281488 - (A2_281483.chosen or 0), A2_281483.chosen or 0
  L8_281489 = L2_281461.fill_layout
  local L9_281490 = L6_281487, {
    id = A2_281483.id,
    amount = L7_281488,
    level = A2_281483.level,
    always_show_amount = true
  }
  local L10_281491 = {
    id = A2_281483.id,
    amount = L7_281488,
    level = A2_281483.level,
    always_show_amount = true
  }, {selected = true, disabled = L4_281485}
  L8_281489(L9_281490, L10_281491, {selected = true, disabled = L4_281485})
  local L11_281492 = {selected = true, disabled = L4_281485}
  L8_281489 = A2_281483.chosen
  if L8_281489 then
    L8_281489 = A2_281483.chosen
    L8_281489 = 0 < L8_281489
  end
  L6_281487.active = L8_281489
end

L4_281463.updateWidget = L5_281464

function L5_281464(A0_281493, A1_281494)
  A0_281493.items = A1_281494
  A0_281493.list_w:updateData()
  local L2_281495, L3_281496 = A0_281493.list_w.updateData, A0_281493.list_w
end

L4_281463.update_data = L5_281464

function L5_281464(A0_281497)
  L4_281463.baseclass.onBeginScroll(A0_281497)
  A0_281497.window.error_msg_popup:hide()
  local L2_281498 = A0_281497.window.error_msg_popup.hide
end

L4_281463.onBeginScroll = L5_281464

function L5_281464(A0_281499, A1_281500, A2_281501)
  local L3_281502, L4_281503
  L3_281502 = A1_281500.id
  L4_281503 = A2_281501.id
  L3_281502 = L3_281502 == L4_281503
  return L3_281502
end

L4_281463.check_rune = L5_281464

function L5_281464(A0_281504, A1_281505)
  A1_281505.chosen = (A1_281505.chosen or 0) + 1
  local L3_281506 = A0_281504.list_w.redrawItemAt, A0_281504.list_w, A1_281505.idx
  L3_281506(A0_281504.list_w, A1_281505.idx - 1)
  local L4_281507 = A0_281504.list_w
end

L4_281463.add_rune = L5_281464

function L5_281464(A0_281508, A1_281509, A2_281510, A3_281511)
  local L4_281512 = A0_281508.window.try_use_rune, A0_281508.window, A1_281509
  L4_281512 = L4_281512(A0_281508.window, A1_281509, A2_281510, A0_281508.add_runes[1])
  if not L4_281512 then
    return
  end
  if #A0_281508.add_runes >= 4 then
    A0_281508.window.error_msg_popup:show_on_widget(A1_281509, TRSTR["rune.add_runes_max"])
    return
  end
  if A2_281510.chosen and A2_281510.chosen > 0 and 0 >= A2_281510.count - (A2_281510.chosen or 0) then
    A0_281508.window.error_msg_popup:show_on_widget(A1_281509, TRSTR["rune.need_more_runes"])
    return
  end
  local L5_281513, L6_281514 = A0_281508.use_item_plus, A0_281508, A1_281509
  local L7_281515 = A1_281509, A2_281510
  local L8_281516 = A2_281510, A3_281511
  L5_281513(L6_281514, L7_281515, L8_281516, A3_281511)
  local L9_281517 = A3_281511
end

L4_281463.use_item = L5_281464

function L5_281464(A0_281518, A1_281519, A2_281520, A3_281521)
  local L4_281522
  L4_281522 = false
  if A0_281518.was_use or 0 < A2_281520.count - (A2_281520.chosen or 0) then
    A0_281518:add_rune(A2_281520)
    if not next(A0_281518.add_runes) then
      table.insert(A0_281518.add_runes, A2_281520)
      A0_281518.list_w:redrawAllItems()
    else
      table.insert(A0_281518.add_runes, A2_281520)
    end
  else
    A0_281518:stop_using()
    return
  end
  local L5_281523, L6_281524 = A0_281518.window.on_rune_fly_end, A0_281518.window, A2_281520
  L5_281523(L6_281524, A2_281520)
  local L7_281525 = A2_281520
end

L4_281463.use_item_plus = L5_281464

function L5_281464(A0_281526, A1_281527, A2_281528, A3_281529)
  ui_event_sound(A0_281526.click_remove_sound)
  local L7_281533 = table.remove, A0_281526.add_runes, L0_281459.last_indexof, A0_281526.add_runes, A2_281528
  local L8_281534 = A0_281526.add_runes
  L7_281533(L8_281534, L0_281459.last_indexof(A0_281526.add_runes, A2_281528))
  L7_281533 = A0_281526.window
  L8_281534 = L7_281533
  L7_281533 = L7_281533.start_fly_from_rune
  L7_281533(L8_281534, {idx = A3_281529})
  L7_281533 = A2_281528.chosen
  L7_281533 = L7_281533 - 1
  A2_281528.chosen = L7_281533
  L7_281533 = A0_281526.list_w
  L8_281534 = L7_281533
  L7_281533 = L7_281533.redrawItemAt
  L7_281533(L8_281534, A2_281528.idx - 1)
  L7_281533 = A0_281526.add_runes
  L7_281533 = L7_281533[1]
  if not L7_281533 then
    L7_281533 = A0_281526.window
    L8_281534 = L7_281533
    L7_281533 = L7_281533.on_add_rune_cancel
    L7_281533(L8_281534)
    L7_281533 = A0_281526.list_w
    L8_281534 = L7_281533
    L7_281533 = L7_281533.redrawAllItems
    L7_281533(L8_281534)
  end
end

L4_281463.use_item_minus = L5_281464
return L4_281463
