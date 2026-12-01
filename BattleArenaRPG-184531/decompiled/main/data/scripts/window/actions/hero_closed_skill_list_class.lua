local L0_208277 = require, "utils.common"
local L0_208277, L1_208278 = L0_208277("utils.common"), "utils.common"
L1_208278 = require
local L1_208278, L2_208279 = L1_208278("client.utils"), "client.utils"
L2_208279 = require
L2_208279 = L2_208279("window.actions.hero_skill_list_class")
local L3_208280 = L0_208277.class, L2_208279
local L3_208280, L4_208281 = L3_208280(L2_208279), L2_208279

function L4_208281(A0_208282, A1_208283)
  A0_208282.hero_data = A1_208283
end

L3_208280.set_hero_data = L4_208281

function L4_208281(A0_208284, A1_208285, A2_208286)
  local L3_208287, L4_208288 = A0_208284.window.skill_popup.show_on_widget_vert, A0_208284.window.skill_popup, A1_208285
  local L5_208289 = A1_208285, {
    name = TRSTR["skill." .. A2_208286.id .. ".name"]
  }
  local L9_208293 = {
    name = TRSTR["skill." .. A2_208286.id .. ".name"]
  }, TRSTR, "skill.", A2_208286.id, ".descr"
  local L10_208294 = TRSTR, "skill." .. A2_208286.id .. ".descr"
  L10_208294 = L10_208294["skill." .. A2_208286.id .. ".descr"]
  L9_208293.description = L10_208294
  L3_208287(L4_208288, L5_208289, L9_208293)
end

L3_208280.show_skill_popup = L4_208281

function L4_208281(A0_208295, A1_208296, A2_208297, A3_208298)
  A1_208296:findWidget("resonance_stars").visible = false
  A1_208296:findWidget("resonance_upgrade").visible = false
  A1_208296:findWidget("legend_frame").visible = false
  local L4_208299 = A1_208296.findWidget, A1_208296, "icon"
  L4_208299 = L4_208299(A1_208296, "icon")
  L4_208299:findSkinWidget("frame"):changeWidgetSkin("ng_hero_info_skill_frame")
  L4_208299.image = L1_208278.get_skill_icon(A2_208297.icon)
  local L5_208300 = A1_208296.findWidget, A1_208296, "name"
  L5_208300 = L5_208300(A1_208296, "name")
  L5_208300.caption = TRSTR["skill." .. A2_208297.id .. ".name"]
  local L6_208301 = A1_208296.findWidget, A1_208296, "requirement"
  L6_208301 = L6_208301(A1_208296, "requirement")
  local L7_208302 = A1_208296.findWidget, A1_208296, "level"
  L7_208302 = L7_208302(A1_208296, "level")
  L7_208302.visible = false
  L7_208302 = A2_208297.group_def
  L7_208302 = L7_208302.unlock
  L6_208301.visible = true
  local L12_208307 = L0_208277.format, {L14_208309}, TRSTR["hero_info.skill_requirement_format"], L1_208278.rank_to_color(L7_208302), "[", L1_208278.rank_to_name
  local L13_208308 = {L14_208309}, TRSTR["hero_info.skill_requirement_format"], L1_208278.rank_to_color(L7_208302), "[", L1_208278.rank_to_name(L7_208302), "]"
  local L14_208309 = TRSTR["hero_info.skill_requirement_format"], L1_208278.rank_to_color(L7_208302) .. "[" .. L1_208278.rank_to_name(L7_208302) .. "]"
  L13_208308.quality = L1_208278.rank_to_color(L7_208302) .. "[" .. L1_208278.rank_to_name(L7_208302) .. "]"
  L12_208307 = L12_208307(L13_208308)
  L6_208301.caption = L12_208307
  L13_208308 = A1_208296
  L12_208307 = A1_208296.findWidget
  L14_208309 = "cost"
  L12_208307 = L12_208307(L13_208308, L14_208309)
  L12_208307.visible = false
  L13_208308 = A1_208296
  L12_208307 = A1_208296.findWidget
  L14_208309 = "lock"
  L12_208307 = L12_208307(L13_208308, L14_208309)
  L12_208307.visible = false
  L13_208308 = A1_208296
  L12_208307 = A1_208296.findWidget
  L14_208309 = "add"
  L12_208307 = L12_208307(L13_208308, L14_208309)
  L12_208307.visible = false
  L12_208307 = L1_208278.rank_to_color
  L13_208308 = A2_208297.group_def
  L13_208308 = L13_208308.unlock
  L12_208307 = L12_208307(L13_208308)
  L14_208309 = A1_208296
  L13_208308 = A1_208296.findSkinWidget
  local L13_208308, L11_208306 = L13_208308(L14_208309, "frame"), "frame"
  L13_208308.colour = L12_208307
end

L3_208280.skill_list_update_widget = L4_208281
return L3_208280
