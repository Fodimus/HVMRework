local L0_82180 = require, "checkers.base"
local L0_82180, L1_82181 = L0_82180("checkers.base"), "checkers.base"
L1_82181 = require
local L1_82181, L2_82182 = L1_82181("utils.common"), "utils.common"
L2_82182 = require
local L2_82182, L3_82183 = L2_82182("client.context"), "client.context"
L3_82183 = require
local L3_82183, L4_82184 = L3_82183("ui.scene_manager"), "ui.scene_manager"
L4_82184 = require
local L4_82184, L5_82185 = L4_82184("model.constants"), "model.constants"
L5_82185 = require
local L5_82185, L6_82186 = L5_82185("model.defs"), "model.defs"
L6_82186 = require
L6_82186 = L6_82186("client.iap")
local L7_82187 = L1_82181.class, L0_82180
local L7_82187, L8_82188 = L7_82187(L0_82180), L0_82180
L7_82187.name = "titans_spark_pack"

function L8_82188(A0_82189)
  L7_82187.baseclass._init(A0_82189)
  local L2_82190 = L7_82187.baseclass._init
  A0_82189.last_show = nil
end

L7_82187._init = L8_82188

function L8_82188(A0_82191, A1_82192, A2_82193)
  L7_82187.baseclass.process(A0_82191, A1_82192, A2_82193)
  local L3_82194 = A1_82192.instance:is_payments_available()
  if not L3_82194 then
    return
  end
  L3_82194 = A1_82192.model
  L3_82194 = L3_82194.actions
  L3_82194 = L3_82194.titans_spark_pack
  local L4_82195 = A1_82192:server_time()
  local L5_82196 = L3_82194.get_info, L3_82194, L4_82195
  L5_82196 = L5_82196(L3_82194, L4_82195)
  if not L5_82196.active then
    return
  end
  if A0_82191.last_show and A0_82191.last_show == L5_82196.def.id then
    return
  end
  local L6_82197 = A1_82192.get_user_profile_data, A1_82192, "titans_spark_pack_view"
  L6_82197 = L6_82197(A1_82192, "titans_spark_pack_view")
  L6_82197 = L6_82197 or 0
  if L6_82197 < L5_82196.def.id then
    local L7_82198 = log.info, "[checkers] titans_spark_pack triggered"
    L7_82198("[checkers] titans_spark_pack triggered")
    local L8_82199 = "[checkers] titans_spark_pack triggered"
    repeat
      L7_82198 = L5_82196.def
      L7_82198 = L7_82198.id
      A0_82191.last_show = L7_82198
      A0_82191.triggered = true
      do break end -- pseudo-goto
      A0_82191.triggered = false
    until true
  end
end

L7_82187.process = L8_82188

function L8_82188(A0_82200)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L3_82183.current_scene or L3_82183.current_scene.name ~= "MainScene" then
    return
  end
  if not L6_82186:is_localized_price_loaded(L5_82185.donate.by_type[L4_82184.donate_type.titans_spark_pack]) then
    return
  end
  local L1_82201 = L2_82182.instance.get_user_profile_data, L2_82182.instance, "titans_spark_pack_view"
  L1_82201 = L1_82201(L2_82182.instance, "titans_spark_pack_view")
  if L1_82201 and 0 < L1_82201 then
    L7_82187.baseclass.present(A0_82200)
    return
  end
  L7_82187.baseclass.present(A0_82200)
  local L2_82202 = require("client.actions.action_titans_spark_pack")()
  L2_82202:on_click()
  local L3_82203, L4_82204 = L2_82182.instance.set_user_profile_data, L2_82182.instance, "titans_spark_pack_view"
  local L5_82205 = "titans_spark_pack_view", A0_82200.last_show
  L3_82203(L4_82204, L5_82205, A0_82200.last_show)
  local L6_82206 = A0_82200.last_show
end

L7_82187.present = L8_82188
return L7_82187
