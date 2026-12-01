local L0_85265, L4_85269 = require, "client.context"
L0_85265 = L0_85265(L4_85269)
L4_85269 = require
local L4_85269, L2_85267 = L4_85269("utils.common"), "utils.common"
L2_85267 = require
local L2_85267, L3_85268 = L2_85267("model.defs"), "model.defs"
L3_85268 = L4_85269.class
local L5_85270 = require("client.actions.action_base")
L3_85268 = L3_85268(L5_85270, require("client.actions.action_base"))
L3_85268.place_area = "right_actions"
L3_85268.main_btn_layout = "ui/main/treasure_icon.layout"
L5_85270 = L4_85269.class
local L6_85271 = require("client.actions.action_btn_collection")
L5_85270 = L5_85270(L6_85271, require("client.actions.action_btn_collection"))
L3_85268.btn = L5_85270
L3_85268.priority = 3
L3_85268.line = 1

function L5_85270(A0_85272)
  local L2_85273 = L3_85268.baseclass._init, A0_85272, "treasure"
  L2_85273(A0_85272, "treasure")
  local L3_85274 = A0_85272
end

L3_85268._init = L5_85270

function L5_85270(A0_85275)
  local L1_85276
  L1_85276 = L0_85265.instance
  local L2_85277 = L3_85268.baseclass.get, A0_85275
  L2_85277 = L2_85277(A0_85275)
  if L2_85277.active then
    local L3_85278 = require("window.treasure.general_modal")()
    L3_85278:show()
    if L1_85276.model.treasure:have_black_spot() then
      L3_85278:show_black_spot_wnd()
    elseif L1_85276.model.treasure:is_ready() then
      L3_85278:try_complete()
      local L4_85279, L5_85280 = L3_85278.try_complete, L3_85278
    end
  end
end

L3_85268.on_click = L5_85270

function L5_85270(A0_85281)
  local L1_85282 = L3_85268.baseclass.get, A0_85281
  local L1_85282, L2_85283 = L1_85282(A0_85281), A0_85281
  L2_85283 = L0_85265.instance
  local L3_85284 = L2_85283:server_time()
  local L4_85285 = L2_85283.get_user_profile_data, L2_85283, "last_treasure_season"
  L4_85285 = L4_85285(L2_85283, "last_treasure_season")
  local L5_85286 = L2_85267.get_treasure_season, L2_85267, L3_85284
  L5_85286 = L5_85286(L2_85267, L3_85284)
  L1_85282.need_notification = not L4_85285 or L5_85286 and L4_85285 ~= L5_85286
  if L1_85282.active and L1_85282.current_season then
    if not L1_85282.need_notification and not L2_85283.model.treasure:is_ready() then
      local L6_85287 = L2_85283.model.treasure.has_avail_trophy_reward, L2_85283.model.treasure, L3_85284
      L6_85287 = L6_85287(L2_85283.model.treasure, L3_85284)
    end
    L1_85282.need_notification = L6_85287
  end
  L6_85287 = L1_85282.current_season
  L6_85287 = L6_85287 or L1_85282.last_finished_season
  local L7_85288, L8_85289 = L2_85283.model.treasure.have_pass, L2_85283.model.treasure, L3_85284
  L7_85288 = L7_85288(L8_85289, L3_85284)
  if L6_85287 then
    if L7_85288 then
      L8_85289 = "gold_"
      if L8_85289 then
        goto lbl_62
      end
    end
    L8_85289 = "common_"
    ::lbl_62::
    local L9_85290 = "treasure/icon_", L8_85289
    L9_85290 = L9_85290 .. L8_85289 .. L6_85287.reskin_icon .. ".nxi"
    L1_85282.icon = L9_85290
    L9_85290 = L1_85282.icon
    L1_85282.btn_icon = L9_85290
    L9_85290 = TRSTR
    L9_85290 = L9_85290["action.treasure_" .. L6_85287.reskin_text .. ".title"]
    L1_85282.override_title = L9_85290
    L9_85290 = TRSTR
    local L10_85291 = "action.treasure_", L6_85287.reskin_text
    local L11_85292 = L6_85287.reskin_text, ".text"
    local L10_85291, L12_85293 = L10_85291 .. L11_85292 .. ".text", ".text"
    L9_85290 = L9_85290[L10_85291]
    L1_85282.override_text = L9_85290
  end
  return L1_85282
end

L3_85268.get = L5_85270

function L5_85270(A0_85294)
  local L1_85295 = L3_85268.baseclass.get, A0_85294
  local L1_85295, L2_85296 = L1_85295(A0_85294), A0_85294
  L2_85296 = L1_85295.active
  return L2_85296
end

L3_85268.need_show_btn = L5_85270

function L5_85270(A0_85297, A1_85298)
  local L8_85305 = MyGUI.LayoutManager
  L8_85305 = L8_85305.getInstancePtr
  L8_85305 = L8_85305()
  L8_85305 = L8_85305.loadLayout
  L8_85305 = L8_85305(L8_85305, A0_85297.main_btn_layout, "", A1_85298)
  L8_85305 = L8_85305[1]
  local L3_85300 = L8_85305.findWidget, L8_85305, "action_icon_root"
  L3_85300 = L3_85300(L8_85305, "action_icon_root")
  local L4_85301 = A0_85297:get()
  local L5_85302 = L3_85300.eventMouseButtonClick, L3_85300, function()
    A0_85297:on_click()
    local L1_85308 = A0_85297.on_click
  end
  L5_85302(L3_85300, function()
    A0_85297:on_click()
    local L1_85308 = A0_85297.on_click
  end)
  L5_85302 = L3_85268.btn
  local L6_85303 = A0_85297, L8_85305
  local L5_85302, L7_85304 = L5_85302(L6_85303, L8_85305), L8_85305
  L7_85304 = L5_85302
  L6_85303 = L5_85302.update
  local L9_85306, L10_85307 = L4_85301, L0_85265.instance:server_time()
  L6_85303(L7_85304, L9_85306, L10_85307, L0_85265.instance:server_time())
  return L5_85302
end

L3_85268.create_gui_btn = L5_85270
return L3_85268
