local L0_215690, L4_215694 = require, "utils.common"
L0_215690 = L0_215690(L4_215694)
L4_215694 = require
local L4_215694, L2_215692 = L4_215694("model.defs"), "model.defs"
L2_215692 = require
local L2_215692, L3_215693 = L2_215692("model.constants"), "model.constants"
L3_215693 = L0_215690.class
local L5_215695 = require("window.pets.task_heroes_slot")
L3_215693 = L3_215693(L5_215695, require("window.pets.task_heroes_slot"))

function L5_215695(A0_215696, A1_215697)
  local L2_215698
  A0_215696.window = A1_215697
  A0_215696.layout = "ui/actions/hike_event/defenders_slot.layout"
  L2_215698 = A1_215697._task_def
  A0_215696._task_def = L2_215698
end

L3_215693._init = L5_215695

function L5_215695(A0_215699)
  local L1_215700
  L1_215700 = "#5cc6ff"
  A0_215699.root:findWidget("name").caption = L0_215690.format({
    TRSTR["hike_assignment.requests.descr"],
    heroes = L1_215700 .. L1_215691.hike_event_settings.task_heroes_count .. "#ffffff",
    power = L1_215700 .. A0_215699._task_def.power .. "%" .. "#ffffff"
  })
  local L2_215701, L3_215702 = A0_215699.root.findWidget, A0_215699.root, "name_2"
  L2_215701 = L2_215701(L3_215702, "name_2")
  L3_215702 = L0_215690.format
  local L5_215704 = {L9_215708}, TRSTR["hike_assignment.requests.descr_1"], L1_215700
  L5_215704.heroes = L1_215700 .. L1_215691.hike_event_settings.task_heroes_count .. "#ffffff"
  local L9_215708 = TRSTR["hike_assignment.requests.descr_1"], TRSTR, "icon_", L2_215692.valid_battle_tags[A0_215699._task_def.tag]
  L5_215704.tag = TRSTR["icon_" .. L2_215692.valid_battle_tags[A0_215699._task_def.tag]] .. "#ffffff"
  L3_215702 = L3_215702(L5_215704)
  L2_215701.caption = L3_215702
end

L3_215693.fill_layout = L5_215695

function L5_215695(A0_215709, A1_215710)
  L3_215693.baseclass.fill(A0_215709, A1_215710)
  local L2_215711, L3_215712 = A0_215709.root.findWidget, A0_215709.root, "name_2"
  L2_215711 = L2_215711(L3_215712, "name_2")
  if A1_215710 then
    L3_215712 = next
    local L3_215712, L4_215713 = L3_215712(A1_215710), A1_215710
    if L3_215712 then
      L2_215711.visible = false
    end
  end
end

L3_215693.fill = L5_215695
return L3_215693
