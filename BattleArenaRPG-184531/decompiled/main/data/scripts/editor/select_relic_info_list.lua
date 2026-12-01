local L0_98203, L4_98207 = require, "utils.common"
L0_98203 = L0_98203(L4_98207)
L4_98207 = require
local L4_98207, L2_98205 = L4_98207("client.utils"), "client.utils"
L2_98205 = require
L2_98205 = L2_98205("ui.relic_cell")
local L3_98206 = L0_98203.class()

function L3_98206._init(A0_98208, A1_98209)
  local L2_98210
  A0_98208.window = A1_98209
  L2_98210 = A0_98208.window
  L2_98210 = L2_98210._is_titan
  A0_98208._is_titan = L2_98210
  L2_98210 = {}
  A0_98208.delegate = L2_98210
end

function L3_98206.set_relics_list(A0_98211, A1_98212)
  local L2_98213
  L2_98213 = A0_98211.delegate
  L2_98213.relics = A1_98212
end

function L3_98206.create_relic_list(A0_98214)
  local L1_98215
  L1_98215 = A0_98214.delegate
  L1_98215.window = A0_98214.window
  L1_98215 = A0_98214.delegate
  
  function L1_98215.getItemsCount(A0_98219)
    local L1_98220
    L1_98220 = A0_98219.relics
    L1_98220 = #L1_98220
    return L1_98220
  end
  
  function L1_98215.getItemData(A0_98221, A1_98222)
    local L2_98223, L3_98224
    L2_98223 = A0_98221.relics
    L3_98224 = A1_98222 + 1
    L2_98223 = L2_98223[L3_98224]
    return L2_98223
  end
  
  function L1_98215.createWidget(A0_98225, A1_98226)
    if not A1_98226 then
      return nil
    end
    local L2_98227, L3_98228 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "editor/select_relic_info.layout"
    local L2_98227, L6_98231 = L2_98227(L3_98228, "editor/select_relic_info.layout", "", A1_98226), "editor/select_relic_info.layout"
    if not L2_98227 then
      L3_98228 = nil
      return L3_98228
    end
    L3_98228 = L2_98227[1]
    L6_98231 = A1_98226.eventMouseButtonPressed
    local L5_98230 = A1_98226, function()
      local L1_98232 = L1_98215.on_mouse_pressed, L1_98215, A1_98226
      L1_98232(L1_98215, A1_98226)
      local L2_98233 = L1_98215
    end
    L6_98231(L5_98230, function()
      local L1_98232 = L1_98215.on_mouse_pressed, L1_98215, A1_98226
      L1_98232(L1_98215, A1_98226)
      local L2_98233 = L1_98215
    end)
    return L3_98228
  end
  
  function L1_98215.updateWidget(A0_98234, A1_98235, A2_98236, A3_98237)
    local L4_98238
    if not A1_98235 then
      return
    end
    L4_98238 = A2_98236.relic
    L2_98205.fill_layout(A1_98235:findWidget("relic"), {
      id = L4_98238.id
    }, false, A0_98234.window._is_titan)
    local L9_98243 = L2_98205.fill_layout
    L9_98243 = A0_98234.window
    L9_98243 = L9_98243._is_titan
    if L9_98243 then
      L9_98243 = A1_98235.findWidget
      L9_98243 = L9_98243(A1_98235, "item_name")
      L9_98243.caption = L1_98204.get_titans_relic_name(L4_98238.skill.id)
      L9_98243 = A1_98235.findWidget
      L9_98243 = L9_98243(A1_98235, "item_id")
      L9_98243.caption = "ID: " .. tostring(L4_98238.id)
      L9_98243 = A1_98235.findWidget
      L9_98243 = L9_98243(A1_98235, "description_label")
      L9_98243.caption = L1_98204.get_titans_relic_full_descr(L4_98238.id)
    else
      L9_98243 = A1_98235.findWidget
      L9_98243 = L9_98243(A1_98235, "item_name")
      L9_98243.caption = L1_98204.get_relic_name(L4_98238.skill.id)
      L9_98243 = A1_98235.findWidget
      L9_98243 = L9_98243(A1_98235, "item_id")
      L9_98243.caption = "ID: " .. tostring(L4_98238.id)
      L9_98243 = A1_98235.findWidget
      local L6_98240 = A1_98235, "description_label"
      L9_98243 = L9_98243(L6_98240, "description_label")
      L6_98240 = L1_98204.get_relic_full_descr
      local L6_98240, L7_98241 = L6_98240(L4_98238.id), L4_98238.id
      L9_98243.caption = L6_98240
    end
  end
  
  local L2_98216, L3_98217 = A0_98214.window.root.findWidget, A0_98214.window.root, "relics"
  local L2_98216, L4_98218 = L2_98216(L3_98217, "relics"), "relics"
  
  function L3_98217(A0_98244, A1_98245)
    local L2_98246 = L2_98216.getIndexByWidget, L2_98216, A1_98245
    L2_98246 = L2_98246(L2_98216, A1_98245)
    local L3_98247 = A0_98244.getItemData, A0_98244, L2_98246
    L3_98247 = L3_98247(A0_98244, L2_98246)
    local L4_98248, L5_98249 = A0_98244.window.select_relic, A0_98244.window, L3_98247.relic
    L4_98248(L5_98249, L3_98247.relic)
    local L6_98250 = L3_98247.relic
  end
  
  L1_98215.on_mouse_pressed = L3_98217
  L3_98217 = A0_98214.delegate
  L2_98216.delegate = L3_98217
end

return L3_98206
