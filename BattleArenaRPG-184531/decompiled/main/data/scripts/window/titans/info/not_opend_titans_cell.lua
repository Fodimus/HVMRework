local L0_291963, L9_291972, L10_291973 = require, "utils.common", nil
L0_291963 = L0_291963(L9_291972)
L9_291972 = require
L10_291973 = "model.defs"
L9_291972 = L9_291972(L10_291973)
L10_291973 = require
local L10_291973, L3_291966 = L10_291973("client.context"), "client.context"
L3_291966 = require
local L3_291966, L4_291967 = L3_291966("ui.string"), "ui.string"
L4_291967 = require
local L4_291967, L5_291968 = L4_291967("ui.titan_cell"), "ui.titan_cell"
L5_291968 = require
local L5_291968, L6_291969 = L5_291968("window.titans.info.cell_base"), "window.titans.info.cell_base"
L6_291969 = require
L6_291969 = L6_291969("utils.unit_utils")
local L7_291970 = L0_291963.class, L5_291968
local L7_291970, L8_291971 = L7_291970(L5_291968), L5_291968
L8_291971 = 74

function L7_291970._init(A0_291974, A1_291975, A2_291976)
  local L3_291977
  A0_291974.window = A1_291975
  A0_291974.titans = A2_291976
  A0_291974.widgetType = 2
  L3_291977 = L8_291971
  A0_291974.size = L3_291977
end

function L7_291970.createWidget(A0_291978, A1_291979)
  local L5_291983 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/titans/closed_titans_cell.layout", "", A1_291979
  L5_291983(MyGUI.LayoutManager.getInstancePtr(), "ui/titans/closed_titans_cell.layout", "", A1_291979)
  local L6_291984 = MyGUI.LayoutManager.getInstancePtr()
  L5_291983 = L7_291970.baseclass
  L5_291983 = L5_291983.createWidget
  L6_291984 = A0_291978
  L5_291983(L6_291984, A1_291979)
  local L4_291982 = A1_291979
end

function L7_291970.on_titan_cell_click(A0_291985, A1_291986, A2_291987)
  local L4_291988 = A0_291985.window.on_not_opened_titan_click, A0_291985.window, A1_291986
  local L5_291989 = A0_291985.window, A1_291986, A2_291987
  L4_291988(L5_291989, A1_291986, A2_291987)
  local L6_291990 = A1_291986
end

function L7_291970.fill_titan(A0_291991, A1_291992, A2_291993)
  local L3_291994 = L7_291970.baseclass.fill_titan, A0_291991
  L3_291994(A0_291991, A1_291992, A2_291993)
  L3_291994 = L2_291965.instance
  L4_291967.fill_layout(A1_291992:findSkinWidget("hero_cell"), {
    id = A2_291993.id,
    def = L1_291964.units.by_id[A2_291993.id]
  }, {
    frame_color = L9_291972,
    shader = shader,
    disabled = true
  })
  local L4_291995, L5_291996 = L3_291994.model.inventory.get_hero_stones, L3_291994.model.inventory, A2_291993.id
  L4_291995 = L4_291995(L5_291996, A2_291993.id)
  L5_291996 = L3_291994.model
  L5_291996 = L5_291996.titans
  L5_291996 = L5_291996[A2_291993.id]
  local L6_291997 = L5_291996:get_stones_for_open()
  local L7_291998 = A1_291992.findWidget, A1_291992, "progress_bar"
  L7_291998 = L7_291998(A1_291992, "progress_bar")
  local L8_291999 = A1_291992.findWidget, A1_291992, "progress_bar_lable"
  L8_291999 = L8_291999(A1_291992, "progress_bar_lable")
  L7_291998.progressRange = L6_291997
  L7_291998.progressPosition = L4_291995
  A1_291992:findSkinWidget("red_dot").visible = L4_291995 >= L6_291997
  local L12_292003 = L3_291966.int_to_string(L4_291995), "/", L3_291966.int_to_string(L6_291997)
  L12_292003 = L12_292003 .. "/" .. L3_291966.int_to_string(L6_291997)
  L8_291999.caption = L12_292003
  L12_292003 = A1_291992.findSkinWidget
  local L10_292001 = A1_291992, "evo_icon_sphere"
  L12_292003 = L12_292003(L10_292001, "evo_icon_sphere")
  L10_292001 = L6_291969.is_premium
  local L10_292001, L11_292002 = L10_292001(A2_291993.id), A2_291993.id
  if L10_292001 then
    L11_292002 = "icon_legend_titan_sphere"
    if L11_292002 then
      goto lbl_75
    end
  end
  L11_292002 = "icon_titan_sphere"
  ::lbl_75::
  L12_292003.image = images.icons.loot[L11_292002]
end

return L7_291970
