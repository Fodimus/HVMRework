local L0_83285, L4_83289 = require, "client.context"
L0_83285 = L0_83285(L4_83289)
L4_83289 = require
local L4_83289, L2_83287 = L4_83289("utils.common"), "utils.common"
L2_83287 = require
local L2_83287, L3_83288 = L2_83287("model.defs"), "model.defs"
L3_83288 = L4_83289.class
local L5_83290 = require("client.actions.action_base")
L3_83288 = L3_83288(L5_83290, require("client.actions.action_base"))
L3_83288.place_area = "right_actions"
L3_83288.main_btn_layout = "ui/main/cyber_icon.layout"
L5_83290 = L4_83289.class
local L6_83291 = require("client.actions.action_btn_collection")
L5_83290 = L5_83290(L6_83291, require("client.actions.action_btn_collection"))
L3_83288.btn = L5_83290
L3_83288.priority = 3
L3_83288.line = 1

function L5_83290(A0_83292)
  local L2_83293 = L3_83288.baseclass._init, A0_83292, "cyber"
  L2_83293(A0_83292, "cyber")
  local L3_83294 = A0_83292
end

L3_83288._init = L5_83290

function L5_83290(A0_83295)
  local L1_83296 = L3_83288.baseclass.get, A0_83295
  L1_83296 = L1_83296(A0_83295)
  if L1_83296.active then
  else
    local L2_83297 = require("window.cyber.top_tab_prev")()
    L2_83297:show()
    local L3_83298, L4_83299 = L2_83297.show, L2_83297
  end
end

L3_83288.on_click = L5_83290

function L5_83290(A0_83300)
  local L1_83301 = L3_83288.baseclass.get, A0_83300
  local L1_83301, L2_83302 = L1_83301(A0_83300), A0_83300
  L2_83302 = L0_83285.instance
  local L3_83303 = L2_83302:server_time()
  local L4_83304 = L2_83302.get_user_profile_data, L2_83302, "last_cyber_season"
  L4_83304 = L4_83304(L2_83302, "last_cyber_season")
  local L5_83305 = L2_83287.get_cyber_season, L2_83287, L3_83303
  L5_83305 = L5_83305(L2_83287, L3_83303)
  L1_83301.need_notification = not L4_83304 or L5_83305 and L4_83304 ~= L5_83305
  local L6_83306, L7_83307 = L2_83302.model.cyber.has_donate_pass, L2_83302.model.cyber, L3_83303
  L6_83306 = L6_83306(L7_83307, L3_83303)
  L7_83307 = L1_83301.active
  if L7_83307 then
    L7_83307 = L1_83301.current_season
    if L7_83307 then
      L7_83307 = L2_83302.model
      L7_83307 = L6_83306 and L7_83307.shop_cyber
      L1_83301.need_notification = L1_83301.need_notification or L2_83302.model.cyber:has_cyber_rewards(L3_83303) or L7_83307 and L7_83307:need_refresh(L3_83303)
      if not L1_83301.need_notification and L2_83302.video_ad:is_enabled("cyber") then
        L1_83301.need_notification = L2_83302.model.cyber:video_chips_ready()
      end
    end
  end
  L7_83307 = L1_83301.current_season
  L7_83307 = L7_83307 or L1_83301.last_finished_season
  if L7_83307 then
    if L7_83307.action_icon then
      L1_83301.icon = "cyber/" .. L7_83307.action_icon .. ".nxi"
    else
      L1_83301.icon = "cyber/icon_cyber_" .. (L6_83306 and "gold" or "common") .. (L7_83307.pass_reskin and "_" .. L7_83307.pass_reskin or "") .. ".nxi"
    end
    L1_83301.btn_icon = L1_83301.icon
    if L7_83307.reskin then
      local L8_83308 = "_", L7_83307.reskin
      local L8_83308, L9_83309 = L8_83308 .. L7_83307.reskin, L7_83307.reskin
      if L8_83308 then
        goto lbl_116
      end
    end
    L8_83308 = ""
    ::lbl_116::
    L9_83309 = TRSTR
    L9_83309 = L9_83309["action." .. L1_83301.name .. ".title" .. L8_83308]
    L1_83301.override_title = L9_83309
    L9_83309 = TRSTR
    local L10_83310 = "action.", L1_83301.name
    local L11_83311 = L1_83301.name, ".text"
    local L12_83312 = ".text", L8_83308
    local L10_83310, L13_83313 = L10_83310 .. L11_83311 .. L12_83312 .. L8_83308, L8_83308
    L9_83309 = L9_83309[L10_83310]
    L1_83301.override_text = L9_83309
  end
  return L1_83301
end

L3_83288.get = L5_83290

function L5_83290(A0_83314)
  local L1_83315 = L3_83288.baseclass.get, A0_83314
  local L1_83315, L2_83316 = L1_83315(A0_83314), A0_83314
  L2_83316 = L1_83315.active
  return L2_83316
end

L3_83288.need_show_btn = L5_83290

function L5_83290(A0_83317, A1_83318)
  local L8_83325 = MyGUI.LayoutManager
  L8_83325 = L8_83325.getInstancePtr
  L8_83325 = L8_83325()
  L8_83325 = L8_83325.loadLayout
  L8_83325 = L8_83325(L8_83325, A0_83317.main_btn_layout, "", A1_83318)
  L8_83325 = L8_83325[1]
  local L3_83320 = L8_83325.findWidget, L8_83325, "action_icon_root"
  L3_83320 = L3_83320(L8_83325, "action_icon_root")
  local L4_83321 = A0_83317:get()
  local L5_83322 = L3_83320.eventMouseButtonClick, L3_83320, function()
    A0_83317:on_click()
    local L1_83328 = A0_83317.on_click
  end
  L5_83322(L3_83320, function()
    A0_83317:on_click()
    local L1_83328 = A0_83317.on_click
  end)
  L5_83322 = L3_83288.btn
  local L6_83323 = A0_83317, L8_83325
  local L5_83322, L7_83324 = L5_83322(L6_83323, L8_83325), L8_83325
  L7_83324 = L5_83322
  L6_83323 = L5_83322.update
  local L9_83326, L10_83327 = L4_83321, L0_83285.instance:server_time()
  L6_83323(L7_83324, L9_83326, L10_83327, L0_83285.instance:server_time())
  return L5_83322
end

L3_83288.create_gui_btn = L5_83290
return L3_83288
