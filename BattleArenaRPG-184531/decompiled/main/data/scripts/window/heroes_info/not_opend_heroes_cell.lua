local L0_262774, L9_262783 = require, "utils.common"
L0_262774 = L0_262774(L9_262783)
L9_262783 = require
local L9_262783, L2_262776 = L9_262783("model.defs"), "model.defs"
L2_262776 = require
local L2_262776, L3_262777 = L2_262776("client.context"), "client.context"
L3_262777 = require
local L3_262777, L4_262778 = L3_262777("ui.hero_cell"), "ui.hero_cell"
L4_262778 = require
local L4_262778, L5_262779 = L4_262778("ui.string"), "ui.string"
L5_262779 = require
local L5_262779, L6_262780 = L5_262779("ui.utils"), "ui.utils"
L6_262780 = require
L6_262780 = L6_262780("window.heroes_info.heroes_cell_base")
local L7_262781 = L0_262774.class, L6_262780
local L7_262781, L8_262782 = L7_262781(L6_262780), L6_262780
L8_262782 = 74

function L7_262781._init(A0_262784, A1_262785, A2_262786)
  local L3_262787
  A0_262784.window = A1_262785
  A0_262784.heroes = A2_262786
  A0_262784.widgetType = 2
  L3_262787 = L8_262782
  A0_262784.size = L3_262787
end

function L7_262781.createWidget(A0_262788, A1_262789)
  local L5_262793 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/heroes_info/closed_hero_cell.layout", "", A1_262789
  L5_262793(MyGUI.LayoutManager.getInstancePtr(), "ui/heroes_info/closed_hero_cell.layout", "", A1_262789)
  local L6_262794 = MyGUI.LayoutManager.getInstancePtr()
  L5_262793 = L7_262781.baseclass
  L5_262793 = L5_262793.createWidget
  L6_262794 = A0_262788
  L5_262793(L6_262794, A1_262789)
  local L4_262792 = A1_262789
end

function L7_262781.on_hero_cell_click(A0_262795, A1_262796, A2_262797)
  local L4_262798 = A0_262795.window.on_not_opened_hero_click, A0_262795.window, A1_262796
  local L5_262799 = A0_262795.window, A1_262796, A2_262797
  L4_262798(L5_262799, A1_262796, A2_262797)
  local L6_262800 = A1_262796
end

function L7_262781.fill_hero(A0_262801, A1_262802, A2_262803)
  local L3_262804
  L3_262804 = L2_262776.instance
  L7_262781.baseclass.fill_hero(A0_262801, A1_262802, A2_262803)
  L3_262777.fill_layout(A1_262802:findSkinWidget("hero_cell"), {
    id = A2_262803.id,
    def = L1_262775.units.by_id[A2_262803.id]
  }, {
    frame_color = "#969696",
    shader = shader,
    disabled = true
  })
  local L4_262805, L5_262806 = L3_262804.model.inventory.get_hero_stones, L3_262804.model.inventory, A2_262803.id
  L4_262805 = L4_262805(L5_262806, A2_262803.id)
  L5_262806 = L3_262804.model
  L5_262806 = L5_262806.heroes
  L5_262806 = L5_262806[A2_262803.id]
  local L6_262807 = L5_262806:get_stones_for_open()
  local L7_262808 = A1_262802.findWidget, A1_262802, "progress_bar"
  L7_262808 = L7_262808(A1_262802, "progress_bar")
  local L8_262809 = A1_262802.findWidget, A1_262802, "progress_bar_lable"
  L8_262809 = L8_262809(A1_262802, "progress_bar_lable")
  L7_262808.progressRange = L6_262807
  L7_262808.progressPosition = L4_262805
  A1_262802:findSkinWidget("red_dot").visible = L4_262805 >= L6_262807
  local L12_262813 = L4_262778.int_to_string(L4_262805), "/", L4_262778.int_to_string(L6_262807)
  L12_262813 = L12_262813 .. "/" .. L4_262778.int_to_string(L6_262807)
  L8_262809.caption = L12_262813
  L12_262813 = A1_262802.findSkinWidget
  local L10_262811 = A1_262802, "evo_icon_sphere"
  L12_262813 = L12_262813(L10_262811, "evo_icon_sphere")
  L10_262811 = L5_262779.get_sphere_image
  local L10_262811, L11_262812 = L10_262811(A2_262803.id), A2_262803.id
  L11_262812 = images
  L11_262812 = L11_262812.icons
  L11_262812 = L11_262812.loot
  L11_262812 = L11_262812[L10_262811]
  L12_262813.image = L11_262812
end

return L7_262781
