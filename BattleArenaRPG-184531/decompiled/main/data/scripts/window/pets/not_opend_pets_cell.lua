local L0_276006, L8_276014, L9_276015 = require, "utils.common", nil
L0_276006 = L0_276006(L8_276014)
L8_276014 = require
L9_276015 = "model.defs"
L8_276014 = L8_276014(L9_276015)
L9_276015 = require
local L9_276015, L3_276009 = L9_276015("client.context"), "client.context"
L3_276009 = require
local L3_276009, L4_276010 = L3_276009("ui.string"), "ui.string"
L4_276010 = require
local L4_276010, L5_276011 = L4_276010("ui.pet_cell"), "ui.pet_cell"
L5_276011 = require
L5_276011 = L5_276011("window.pets.pet_cell_base")
local L6_276012 = L0_276006.class, L5_276011
local L6_276012, L7_276013 = L6_276012(L5_276011), L5_276011
L7_276013 = 74

function L6_276012._init(A0_276016, A1_276017, A2_276018)
  local L3_276019
  A0_276016.window = A1_276017
  A0_276016.pets = A2_276018
  A0_276016.widgetType = 2
  L3_276019 = L7_276013
  A0_276016.size = L3_276019
end

function L6_276012.createWidget(A0_276020, A1_276021)
  local L5_276025 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/pets/closed_pets_cell.layout", "", A1_276021
  L5_276025(MyGUI.LayoutManager.getInstancePtr(), "ui/pets/closed_pets_cell.layout", "", A1_276021)
  local L6_276026 = MyGUI.LayoutManager.getInstancePtr()
  L5_276025 = L6_276012.baseclass
  L5_276025 = L5_276025.createWidget
  L6_276026 = A0_276020
  L5_276025(L6_276026, A1_276021)
  local L4_276024 = A1_276021
end

function L6_276012.on_pet_cell_click(A0_276027, A1_276028, A2_276029)
  local L4_276030 = A0_276027.window.on_not_opened_pet_click, A0_276027.window, A1_276028
  local L5_276031 = A0_276027.window, A1_276028, A2_276029
  L4_276030(L5_276031, A1_276028, A2_276029)
  local L6_276032 = A1_276028
end

function L6_276012.fill_pet(A0_276033, A1_276034, A2_276035)
  local L3_276036 = L6_276012.baseclass.fill_pet, A0_276033
  L3_276036(A0_276033, A1_276034, A2_276035)
  L3_276036 = L2_276008.instance
  L4_276010.fill_layout(A1_276034:findSkinWidget("hero_cell"), {
    id = A2_276035.id,
    def = L1_276007.units.by_id[A2_276035.id]
  }, {
    frame_color = L8_276014,
    shader = shader,
    disabled = true
  })
  local L4_276037, L5_276038 = L3_276036.model.inventory.get_hero_stones, L3_276036.model.inventory, A2_276035.id
  L4_276037 = L4_276037(L5_276038, A2_276035.id)
  L5_276038 = L3_276036.model
  L5_276038 = L5_276038.pets
  L5_276038 = L5_276038[A2_276035.id]
  local L6_276039 = L5_276038:get_stones_for_open()
  local L7_276040 = A1_276034.findWidget, A1_276034, "progress_bar"
  L7_276040 = L7_276040(A1_276034, "progress_bar")
  local L8_276041 = A1_276034.findWidget, A1_276034, "progress_bar_lable"
  L8_276041 = L8_276041(A1_276034, "progress_bar_lable")
  L7_276040.progressRange = L6_276039
  L7_276040.progressPosition = L4_276037
  A1_276034:findSkinWidget("red_dot").visible = L4_276037 >= L6_276039
  local L12_276045 = L3_276009.int_to_string(L4_276037), "/", L3_276009.int_to_string(L6_276039)
  L12_276045 = L12_276045 .. "/" .. L3_276009.int_to_string(L6_276039)
  L8_276041.caption = L12_276045
  L12_276045 = A1_276034.findSkinWidget
  local L10_276043 = A1_276034, "evo_icon_sphere"
  local L12_276045, L11_276044 = L12_276045(L10_276043, "evo_icon_sphere"), "evo_icon_sphere"
  L10_276043 = "icon_pet_sphere"
  L11_276044 = images
  L11_276044 = L11_276044.icons
  L11_276044 = L11_276044.loot
  L11_276044 = L11_276044[L10_276043]
  L12_276045.image = L11_276044
end

return L6_276012
