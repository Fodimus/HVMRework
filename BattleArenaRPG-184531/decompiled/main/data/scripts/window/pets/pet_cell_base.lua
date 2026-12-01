local L0_276246, L9_276255 = require, "utils.common"
L0_276246 = L0_276246(L9_276255)
L9_276255 = require
local L9_276255, L2_276248 = L9_276255("client.context"), "client.context"
L2_276248 = require
local L2_276248, L3_276249 = L2_276248("ui.string"), "ui.string"
L3_276249 = require
local L3_276249, L4_276250 = L3_276249("model.defs"), "model.defs"
L4_276250 = require
local L4_276250, L5_276251 = L4_276250("client.utils"), "client.utils"
L5_276251 = require
local L5_276251, L6_276252 = L5_276251("ui.utils"), "ui.utils"
L6_276252 = require
local L6_276252, L7_276253 = L6_276252("client.config"), "client.config"
L7_276253 = L6_276252.gui_mechanics_lv_show
L7_276253 = L7_276253.view_heroes_tag_filters
local L8_276254 = L0_276246.class()

function L8_276254.createWidget(A0_276256, A1_276257)
  local L2_276258, L6_276262 = A1_276257.findWidget, A1_276257, "cell1"
  L2_276258 = L2_276258(L6_276262, "cell1")
  L6_276262 = A1_276257.findWidget
  L6_276262 = L6_276262(A1_276257, "cell2")
  L2_276258:eventMouseButtonClick(function(A0_276263)
    local L2_276264 = A0_276256.window._on_unit_cell_item_click1, A0_276256.window, A0_276263.parent
    L2_276264(A0_276256.window, A0_276263.parent)
    local L3_276265 = A0_276256.window
  end)
  local L4_276260, L5_276261 = L6_276262.eventMouseButtonClick, L6_276262, function(A0_276266)
    local L2_276267 = A0_276256.window._on_unit_cell_item_click2, A0_276256.window, A0_276266.parent
    L2_276267(A0_276256.window, A0_276266.parent)
    local L3_276268 = A0_276256.window
  end
  L4_276260(L5_276261, function(A0_276266)
    local L2_276267 = A0_276256.window._on_unit_cell_item_click2, A0_276256.window, A0_276266.parent
    L2_276267(A0_276256.window, A0_276266.parent)
    local L3_276268 = A0_276256.window
  end)
end

function L8_276254.updateWidget(A0_276269, A1_276270, A2_276271, A3_276272)
  local L4_276273 = A1_276270.findWidget, A1_276270, "cell1"
  L4_276273 = L4_276273(A1_276270, "cell1")
  local L5_276274 = A1_276270.findWidget, A1_276270, "cell2"
  L5_276274 = L5_276274(A1_276270, "cell2")
  if A0_276269.pets and A0_276269.pets[1] then
    L4_276273.visible = true
    A0_276269:fill_pet(L4_276273, A0_276269.pets[1])
  else
    L4_276273.visible = false
  end
  if A0_276269.pets and A0_276269.pets[2] then
    L5_276274.visible = true
    local L6_276275, L7_276276 = A0_276269.fill_pet, A0_276269, L5_276274
    local L8_276277 = L5_276274, A0_276269.pets
    L6_276275(L7_276276, L8_276277, A0_276269.pets[2])
    local L9_276278 = A0_276269.pets[2]
    repeat
      do break end -- pseudo-goto
      L5_276274.visible = false
    until true
  end
end

function L8_276254.on_cell1_click(A0_276279, A1_276280)
  local L4_276281 = A0_276279.on_pet_cell_click, A0_276279, A1_276280, A0_276279.pets
  L4_276281(A0_276279, A1_276280, A0_276279.pets[1])
  local L5_276282 = A0_276279
end

function L8_276254.on_cell2_click(A0_276283, A1_276284)
  local L4_276285 = A0_276283.on_pet_cell_click, A0_276283, A1_276284, A0_276283.pets
  L4_276285(A0_276283, A1_276284, A0_276283.pets[2])
  local L5_276286 = A0_276283
end

function L8_276254.update_stones(A0_276287, A1_276288, A2_276289)
  local L3_276290
  L3_276290 = L3_276249.evolve_levels
  L3_276290 = L3_276290.by_id
  L3_276290 = L3_276290[A2_276289.stars + 1]
  local L4_276291 = A1_276288.findSkinWidget, A1_276288, "progress_bar"
  L4_276291 = L4_276291(A1_276288, "progress_bar")
  local L5_276292 = A1_276288.findSkinWidget, A1_276288, "progress_bar_icon"
  L5_276292 = L5_276292(A1_276288, "progress_bar_icon")
  local L6_276293, L7_276294 = A1_276288.findSkinWidget, A1_276288, "progress_bar_lable"
  L6_276293 = L6_276293(L7_276294, "progress_bar_lable")
  L7_276294 = "icon_pet_sphere"
  L5_276292.image = images.icons.loot[L7_276294]
  L4_276291.visible = true
  L5_276292.visible = true
  if not L3_276290 then
    L4_276291.progressRange = 1
    L4_276291.progressPosition = 1
    L6_276293.caption = TRSTR["inventory.MAXIMUM"]
  else
    local L8_276295 = L1_276247.instance.model.inventory.get_hero_stones, L1_276247.instance.model.inventory, A2_276289.id
    L8_276295 = L8_276295(L1_276247.instance.model.inventory, A2_276289.id)
    local L9_276296 = A2_276289:get_stones_for_evolve()
    L4_276291.progressRange = L9_276296
    L4_276291.progressPosition = math.min(L8_276295, L9_276296)
    local L10_276297 = L2_276248.int_to_string(L8_276295), "/"
    local L11_276298 = "/", L2_276248.int_to_string
    local L13_276300 = L2_276248.int_to_string(L9_276296)
    L10_276297 = L10_276297 .. L11_276298 .. L13_276300
    L6_276293.caption = L10_276297
  end
end

function L8_276254.get_pet1_layout(A0_276301, A1_276302)
  local L2_276303, L3_276304 = A1_276302.findWidget, A1_276302, "cell1"
  local L2_276303, L4_276305 = A1_276302 and L2_276303(L3_276304, "cell1"), "cell1"
  return L2_276303
end

function L8_276254.get_pet2_layout(A0_276306, A1_276307)
  local L2_276308, L3_276309 = A1_276307.findWidget, A1_276307, "cell2"
  local L2_276308, L4_276310 = A1_276307 and L2_276308(L3_276309, "cell2"), "cell2"
  return L2_276308
end

function L8_276254.fill_pet(A0_276311, A1_276312, A2_276313)
  local L3_276314 = L4_276250.get_pet_name, A2_276313.id
  L3_276314 = L3_276314(A2_276313.id)
  if A2_276313.gs and L1_276247.instance.model.user.team.level and L1_276247.instance.model.user.team.level >= L7_276253 then
    if not A2_276313.max_gs then
      A2_276313.max_gs = L1_276247.instance.available:get_pet_max_gs(A2_276313.id)
    end
    local L8_276319 = L1_276247.instance.model.user.team.level, L3_276314, " ", L5_276251.get_power_percent_label(A2_276313)
    L3_276314 = L3_276314 .. " " .. L5_276251.get_power_percent_label(A2_276313)
  end
  L8_276319 = A1_276312.findSkinWidget
  local L5_276316 = A1_276312, "hero_name"
  local L8_276319, L6_276317 = L8_276319(L5_276316, "hero_name"), "hero_name"
  L8_276319.caption = L3_276314
end

return L8_276254
