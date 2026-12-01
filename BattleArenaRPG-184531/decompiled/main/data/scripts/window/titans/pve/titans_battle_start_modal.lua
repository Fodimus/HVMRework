local L0_294803 = require, "utils.common"
local L0_294803, L1_294804 = L0_294803("utils.common"), "utils.common"
L1_294804 = require
local L1_294804, L2_294805 = L1_294804("client.utils"), "client.utils"
L2_294805 = require
local L2_294805, L3_294806 = L2_294805("window.titans.pve.common_battle_start_modal"), "window.titans.pve.common_battle_start_modal"
L3_294806 = require
L3_294806 = L3_294806("ui.titan_cell")
local L4_294807 = L0_294803.class, L2_294805
local L4_294807, L5_294808 = L4_294807(L2_294805), L2_294805
L4_294807.name = "titans_pve_titans_battle_start"

function L5_294808(A0_294809, ...)
  local L1_294810, L2_294811, L3_294812
  L1_294810 = L4_294807.baseclass
  L1_294810 = L1_294810._init
  L2_294811 = A0_294809
  L3_294812 = ...
  L1_294810(L2_294811, L3_294812)
  A0_294809.enemy_layout = "ui/titans/pve/battle_start_enemies_big.layout"
  A0_294809.max_units = 5
  A0_294809.unit_size = 50
end

L4_294807._init = L5_294808

function L5_294808(A0_294813)
  L4_294807.baseclass.on_show(A0_294813)
  local L2_294814 = L4_294807.baseclass.on_show
end

L4_294807.on_show = L5_294808

function L5_294808(A0_294815)
  return "ui/titans/pve/defender_titan_cell.layout"
end

L4_294807.get_hero_layout = L5_294808

function L5_294808(A0_294816)
  return "ui/islands/attack_defender_pet_cell.layout"
end

L4_294807.get_pet_layout = L5_294808

function L5_294808(A0_294817, A1_294818, A2_294819, A3_294820)
  local L4_294821 = A1_294818.findWidget, A1_294818, "hero_cell"
  L4_294821 = L4_294821(A1_294818, "hero_cell")
  L3_294806.fill_layout(L4_294821, A2_294819, A3_294820)
  L4_294821:eventMouseButtonPressed(function(A0_294826)
    local L1_294827, L2_294828, L3_294829
    L1_294827 = A0_294817
    L2_294828 = L1_294827
    L1_294827 = L1_294827.show_unit_popup
    L3_294829 = A1_294818
    L1_294827(L2_294828, L3_294829, L1_294804.get_unit_name(A2_294819.id))
  end)
  local L5_294822 = A1_294818.findWidget, A1_294818, "hp_progress"
  L5_294822 = L5_294822(A1_294818, "hp_progress")
  local L6_294823 = A1_294818.findWidget, A1_294818, "mp_progress"
  L6_294823 = L6_294823(A1_294818, "mp_progress")
  if L5_294822 then
    L5_294822.visible = A0_294817.point:need_save_units_state()
    if A2_294819.is_dead then
      L3_294806.set_dead(A1_294818)
    else
      local L7_294824 = A2_294819.hp_percent
      if A2_294819.hp_percent then
        L7_294824 = L3_294806.set_alive
        L7_294824(A1_294818)
        local L8_294825 = A1_294818
        L7_294824 = A2_294819.hp_percent
        L5_294822.progressPosition = L7_294824
      end
    end
  end
  if L6_294823 then
    L6_294823.visible = false
  end
end

L4_294807.setup_hero = L5_294808

function L5_294808(A0_294830)
  local L1_294831, L2_294832 = A0_294830.root.findWidget, A0_294830.root, "auras"
  local L1_294831, L3_294833 = L1_294831(L2_294832, "auras"), "auras"
  L2_294832 = 30
  L3_294833 = L1_294831.width
  L3_294833 = L3_294833 - L2_294832
  if A0_294830.opponent.hp_mod > 100 then
    L1_294831:createWidget("MaskImageWidget", "ng_common_skill_icon_small", MyGUI.IntCoord(L3_294833, 5, 25, 22), MyGUI.Align(), "skill").image = L1_294804.get_skill_icon("opponent_hp_icon")
    L1_294831:createWidget("MaskImageWidget", "ng_common_skill_icon_small", MyGUI.IntCoord(L3_294833, 5, 25, 22), MyGUI.Align(), "skill"):findSkinWidget("frame").colour = "#00ff00"
    L3_294833 = L3_294833 - L2_294832
  end
  if 100 < A0_294830.opponent.dmg_mod then
    local L4_294834 = L1_294831.createWidget, L1_294831, "MaskImageWidget"
    local L11_294841 = L1_294831, "MaskImageWidget", "ng_common_skill_icon_small", MyGUI.IntCoord, L3_294833, 5, 25, 22
    local L12_294842 = "MaskImageWidget", "ng_common_skill_icon_small", MyGUI.IntCoord(L3_294833, 5, 25, 22)
    local L4_294834, L10_294840 = L4_294834(L11_294841, L12_294842, "ng_common_skill_icon_small", MyGUI.IntCoord(L3_294833, 5, 25, 22), MyGUI.Align(), "skill"), "ng_common_skill_icon_small"
    L11_294841 = L1_294804.get_skill_icon
    L12_294842 = "opponent_pd_icon"
    L11_294841 = L11_294841(L12_294842)
    L4_294834.image = L11_294841
    L12_294842 = L4_294834
    L11_294841 = L4_294834.findSkinWidget
    L10_294840 = "frame"
    L11_294841 = L11_294841(L12_294842, L10_294840)
    L11_294841.colour = "#00ff00"
    L12_294842 = L4_294834
    L11_294841 = L4_294834.eventMouseButtonPressed
    
    function L10_294840()
      local L0_294851, L1_294852 = A0_294830.show_aura_popup, A0_294830, L4_294834
      local L2_294853 = L4_294834, {
        name = TRSTR["pd_mod.header"]
      }
      local L6_294857 = {
        name = TRSTR["pd_mod.header"]
      }, L0_294803.format, {
        TRSTR["pd_mod.titan.text"],
        percent = A0_294830.opponent.dmg_mod - 100
      }, TRSTR["pd_mod.titan.text"], A0_294830.opponent
      local L7_294858 = L0_294803.format
      L7_294858 = L7_294858({
        TRSTR["pd_mod.titan.text"],
        percent = A0_294830.opponent.dmg_mod - 100
      })
      L6_294857.description = L7_294858
      L0_294851(L1_294852, L2_294853, L6_294857)
    end
    
    L11_294841(L12_294842, L10_294840)
  end
end

L4_294807.fill_auras = L5_294808
return L4_294807
