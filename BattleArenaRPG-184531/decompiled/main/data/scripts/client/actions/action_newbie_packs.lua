local L0_84335, L3_84338 = require, "client.context"
L0_84335 = L0_84335(L3_84338)
L3_84338 = require
local L3_84338, L2_84337 = L3_84338("utils.common"), "utils.common"
L2_84337 = L3_84338.class
local L4_84339 = require("client.actions.action_with_btn")
L2_84337 = L2_84337(L4_84339, require("client.actions.action_with_btn"))
L2_84337.main_btn_layout = "ui/main/action_icon.layout"
L2_84337.priority = 0.1

function L4_84339(A0_84340)
  local L2_84341 = L2_84337.baseclass._init, A0_84340, "newbie_packs"
  L2_84341(A0_84340, "newbie_packs")
  local L3_84342 = A0_84340
end

L2_84337._init = L4_84339

function L4_84339(A0_84343)
  local L1_84344 = A0_84343:get()
  if L1_84344.active then
    if L1_84344.version == 1 then
    else
      local L2_84345 = L1_84344.version
      if L1_84344.version == 2 then
        L2_84345 = require
        L2_84345 = L2_84345("window.actions.newbie_packs_modal_v2")
        local L3_84346 = L2_84345()
        L3_84346:show()
        local L4_84347, L5_84348 = L3_84346.show, L3_84346
      end
    end
  end
end

L2_84337.on_click = L4_84339

function L4_84339(A0_84349)
  local L1_84350
  L1_84350 = L0_84335.instance
  local L4_84353, L5_84354 = L2_84337.baseclass, nil
  L4_84353 = L4_84353.get
  L5_84354 = A0_84349
  L4_84353 = L4_84353(L5_84354)
  L5_84354 = L1_84350.model
  L5_84354 = L5_84354.actions
  L5_84354 = L5_84354.newbie_packs
  if not L4_84353.active then
    return L4_84353
  end
  local L6_84355, L7_84356 = L5_84354.daily_reward_available, L5_84354
  L6_84355 = L6_84355(L7_84356, L1_84350:server_time())
  L4_84353.need_notification = L6_84355
  return L4_84353
end

L2_84337.get = L4_84339

function L4_84339(A0_84357)
  local L1_84358, L2_84359 = A0_84357:get(), A0_84357
  L2_84359 = L1_84358.active
  return L2_84359
end

L2_84337.need_show_btn = L4_84339
return L2_84337
