local L0_290866, L10_290876 = require, "utils.common"
L0_290866 = L0_290866(L10_290876)
L10_290876 = require
local L10_290876, L2_290868 = L10_290876("client.context"), "client.context"
L2_290868 = require
local L2_290868, L3_290869 = L2_290868("ui.string"), "ui.string"
L3_290869 = require
local L3_290869, L4_290870 = L3_290869("model.defs"), "model.defs"
L4_290870 = require
local L4_290870, L5_290871 = L4_290870("client.utils"), "client.utils"
L5_290871 = require
local L5_290871, L6_290872 = L5_290871("ui.utils"), "ui.utils"
L6_290872 = require
local L6_290872, L7_290873 = L6_290872("client.config"), "client.config"
L7_290873 = require
local L7_290873, L8_290874 = L7_290873("utils.unit_utils"), "utils.unit_utils"
L8_290874 = L6_290872.gui_mechanics_lv_show
L8_290874 = L8_290874.view_heroes_tag_filters
local L9_290875 = L0_290866.class()

function L9_290875.createWidget(A0_290877, A1_290878)
  local L2_290879, L6_290883 = A1_290878.findWidget, A1_290878, "cell1"
  L2_290879 = L2_290879(L6_290883, "cell1")
  L6_290883 = A1_290878.findWidget
  L6_290883 = L6_290883(A1_290878, "cell2")
  L2_290879:eventMouseButtonClick(function(A0_290884)
    local L2_290885 = A0_290877.window._on_unit_cell_item_click1, A0_290877.window, A0_290884.parent
    L2_290885(A0_290877.window, A0_290884.parent)
    local L3_290886 = A0_290877.window
  end)
  local L4_290881, L5_290882 = L6_290883.eventMouseButtonClick, L6_290883, function(A0_290887)
    local L2_290888 = A0_290877.window._on_unit_cell_item_click2, A0_290877.window, A0_290887.parent
    L2_290888(A0_290877.window, A0_290887.parent)
    local L3_290889 = A0_290877.window
  end
  L4_290881(L5_290882, function(A0_290887)
    local L2_290888 = A0_290877.window._on_unit_cell_item_click2, A0_290877.window, A0_290887.parent
    L2_290888(A0_290877.window, A0_290887.parent)
    local L3_290889 = A0_290877.window
  end)
end

function L9_290875.updateWidget(A0_290890, A1_290891, A2_290892, A3_290893)
  local L4_290894 = A1_290891.findWidget, A1_290891, "cell1"
  L4_290894 = L4_290894(A1_290891, "cell1")
  local L5_290895 = A1_290891.findWidget, A1_290891, "cell2"
  L5_290895 = L5_290895(A1_290891, "cell2")
  if A0_290890.titans and A0_290890.titans[1] then
    L4_290894.visible = true
    A0_290890:fill_titan(L4_290894, A0_290890.titans[1])
  else
    L4_290894.visible = false
  end
  if A0_290890.titans and A0_290890.titans[2] then
    L5_290895.visible = true
    local L6_290896, L7_290897 = A0_290890.fill_titan, A0_290890, L5_290895
    local L8_290898 = L5_290895, A0_290890.titans
    L6_290896(L7_290897, L8_290898, A0_290890.titans[2])
    local L9_290899 = A0_290890.titans[2]
    repeat
      do break end -- pseudo-goto
      L5_290895.visible = false
    until true
  end
end

function L9_290875.on_cell1_click(A0_290900, A1_290901)
  local L4_290902 = A0_290900.on_titan_cell_click, A0_290900, A1_290901, A0_290900.titans
  L4_290902(A0_290900, A1_290901, A0_290900.titans[1])
  local L5_290903 = A0_290900
end

function L9_290875.on_cell2_click(A0_290904, A1_290905)
  local L4_290906 = A0_290904.on_titan_cell_click, A0_290904, A1_290905, A0_290904.titans
  L4_290906(A0_290904, A1_290905, A0_290904.titans[2])
  local L5_290907 = A0_290904
end

function L9_290875.update_stones(A0_290908, A1_290909, A2_290910)
  local L3_290911
  L3_290911 = L3_290869.titans_evolve_levels
  local L3_290911, L9_290917 = L3_290911.by_id, nil
  L9_290917 = A2_290910.stars
  L9_290917 = L9_290917 + 1
  L3_290911 = L3_290911[L9_290917]
  L9_290917 = A1_290909.findSkinWidget
  L9_290917 = L9_290917(A1_290909, "progress_bar")
  local L5_290913 = A1_290909.findSkinWidget, A1_290909, "progress_bar_icon"
  L5_290913 = L5_290913(A1_290909, "progress_bar_icon")
  local L6_290914, L7_290915 = A1_290909.findSkinWidget, A1_290909, "progress_bar_lable"
  L6_290914 = L6_290914(L7_290915, "progress_bar_lable")
  L7_290915 = L7_290873.is_premium
  local L7_290915, L8_290916 = L7_290915(A2_290910.id)
  L5_290913.image = images.icons.loot[L7_290915 and "icon_legend_titan_sphere" or "icon_titan_sphere"]
  L9_290917.visible = true
  L5_290913.visible = true
  if not L3_290911 then
    L9_290917.progressRange = 1
    L9_290917.progressPosition = 1
    L6_290914.caption = TRSTR["inventory.MAXIMUM"]
  else
    local L10_290918 = L7_290915 and "icon_legend_titan_sphere" or "icon_titan_sphere", L1_290867.instance.model.inventory.get_hero_stones, L1_290867.instance.model.inventory, A2_290910.id
    local L11_290919 = L1_290867.instance.model.inventory:get_hero_stones(A2_290910.id), A2_290910:get_stones_for_evolve()
    L9_290917.progressRange = A2_290910:get_stones_for_evolve()
    L9_290917.progressPosition = math.min(L11_290919, (A2_290910:get_stones_for_evolve()))
    local L12_290920 = A2_290910:get_stones_for_evolve(), L2_290868.int_to_string(L11_290919), "/"
    local L13_290921 = L2_290868.int_to_string(L11_290919), "/", L2_290868.int_to_string
    local L15_290923 = "/", L2_290868.int_to_string(L12_290920)
    L13_290921 = L13_290921 .. L15_290923 .. L2_290868.int_to_string(L12_290920)
    L6_290914.caption = L13_290921
  end
end

function L9_290875.get_pet1_layout(A0_290924, A1_290925)
  local L2_290926, L3_290927 = A1_290925.findWidget, A1_290925, "cell1"
  local L2_290926, L4_290928 = A1_290925 and L2_290926(L3_290927, "cell1"), "cell1"
  return L2_290926
end

function L9_290875.get_pet2_layout(A0_290929, A1_290930)
  local L2_290931, L3_290932 = A1_290930.findWidget, A1_290930, "cell2"
  local L2_290931, L4_290933 = A1_290930 and L2_290931(L3_290932, "cell2"), "cell2"
  return L2_290931
end

function L9_290875.fill_titan(A0_290934, A1_290935, A2_290936)
  local L3_290937 = L4_290870.get_titan_name, A2_290936.id
  L3_290937 = L3_290937(A2_290936.id)
  if A2_290936.gs and L1_290867.instance.model.user.team.level and L1_290867.instance.model.user.team.level >= L8_290874 then
    if not A2_290936.max_gs then
      A2_290936.max_gs = L1_290867.instance.available:get_titan_max_gs(A2_290936.id)
    end
    local L8_290942 = L1_290867.instance.model.user.team.level, L3_290937, " ", L5_290871.get_power_percent_label(A2_290936)
    L3_290937 = L3_290937 .. " " .. L5_290871.get_power_percent_label(A2_290936)
  end
  L8_290942 = A1_290935.findSkinWidget
  local L5_290939 = A1_290935, "hero_name"
  local L8_290942, L6_290940 = L8_290942(L5_290939, "hero_name"), "hero_name"
  L8_290942.caption = L3_290937
end

return L9_290875
