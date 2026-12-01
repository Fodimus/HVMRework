local L0_301289 = require, "utils.common"
local L0_301289, L1_301290 = L0_301289("utils.common"), "utils.common"
L1_301290 = require
local L1_301290, L2_301291 = L1_301290("ui.modal_base"), "ui.modal_base"
L2_301291 = require
local L2_301291, L3_301292 = L2_301291("model.defs"), "model.defs"
L3_301292 = require
L3_301292 = L3_301292("client.context")
local L4_301293 = L0_301289.class, L1_301290
local L4_301293, L5_301294 = L4_301293(L1_301290), L1_301290
L4_301293.parent_visible = true
L4_301293.name = "tournament_multy_alert"

function L5_301294(A0_301295, A1_301296, A2_301297)
  L4_301293.baseclass._init(A0_301295)
  local L4_301298 = L4_301293.baseclass._init
  A0_301295.layout = "ui/tournament/tournament_multy_alert.layout"
  A0_301295.currency = A1_301296
  A0_301295.price = A2_301297
end

L4_301293._init = L5_301294

function L5_301294(A0_301299)
  local L3_301302 = L4_301293.baseclass.on_show
  L3_301302(A0_301299)
  L3_301302 = "icon_"
  local L3_301302, L2_301301 = L3_301302 .. A0_301299.currency, A0_301299.currency
  L2_301301 = L3_301292.instance
  L2_301301 = L2_301301.model
  L2_301301 = L2_301301.tournament
  A0_301299.root:findWidget("alert_caption").caption = L0_301289.format({
    TRSTR["tournament_multy.alert.caption"],
    bonus = "x" .. (L2_301301:has_champion_pass(L3_301292.instance:server_time()) and L2_301291.tournament_settings.champion_pass_bonus or L2_301291.tournament_settings.pass_bonus)
  })
  A0_301299.root:findWidget("alert_descr").caption = L0_301289.format({
    TRSTR["tournament_common.alert.descr"],
    price = A0_301299.price .. "#{" .. L3_301302 .. "}",
    bonus = L2_301301:has_champion_pass(L3_301292.instance:server_time()) and L2_301291.tournament_settings.champion_pass_bonus or L2_301291.tournament_settings.pass_bonus
  })
  local L4_301303, L5_301304 = L2_301301:has_champion_pass(L3_301292.instance:server_time()) and L2_301291.tournament_settings.champion_pass_bonus or L2_301291.tournament_settings.pass_bonus, A0_301299.root.findWidget, A0_301299.root, "ok_button"
  L5_301304 = L5_301304(A0_301299.root, "ok_button")
  local L7_301306 = L0_301289.format, {L10_301309}, TRSTR["tournament_multy.alert.on"], A0_301299.price
  local L9_301308 = {L10_301309}, TRSTR["tournament_multy.alert.on"], A0_301299.price, "#{", L3_301302
  local L10_301309 = TRSTR["tournament_multy.alert.on"], A0_301299.price, "#{", L3_301302, "}"
  local L11_301310 = A0_301299.price .. "#{" .. L3_301302 .. "}"
  L9_301308.price = L11_301310
  L7_301306 = L7_301306(L9_301308)
  L5_301304.caption = L7_301306
end

L4_301293.on_show = L5_301294

function L5_301294(A0_301311, A1_301312)
  A0_301311.accepted = true
  A0_301311:close()
  local L2_301313, L3_301314 = A0_301311.close, A0_301311
end

L4_301293.on_ok_button_MouseButtonClick = L5_301294
return L4_301293
