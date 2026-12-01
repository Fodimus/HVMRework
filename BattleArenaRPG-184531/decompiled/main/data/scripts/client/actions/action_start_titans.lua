local L0_84938, L3_84941 = require, "utils.common"
L0_84938 = L0_84938(L3_84941)
L3_84941 = require
local L3_84941, L2_84940 = L3_84941("ui.scene_manager"), "ui.scene_manager"
L2_84940 = L0_84938.class
local L4_84942 = require("client.actions.action_with_btn")
L2_84940 = L2_84940(L4_84942, require("client.actions.action_with_btn"))
L2_84940.main_btn_layout = "ui/main/action_icon.layout"
L2_84940.priority = 1

function L4_84942(A0_84943)
  local L2_84944 = L2_84940.baseclass._init, A0_84943, "start_titans"
  L2_84944(A0_84943, "start_titans")
  local L3_84945 = A0_84943
end

L2_84940._init = L4_84942

function L4_84942(A0_84946)
  local L1_84947 = L2_84940.baseclass.get, A0_84946
  local L1_84947, L2_84948 = L1_84947(A0_84946), A0_84946
  L2_84948 = TRSTR
  L2_84948 = L2_84948["action.start_titans.title"]
  L1_84947.override_title = L2_84948
  L2_84948 = TRSTR
  L2_84948 = L2_84948["action.start_titans.text"]
  L1_84947.override_text = L2_84948
  return L1_84947
end

L2_84940.get = L4_84942

function L4_84942(A0_84949)
  local L1_84950 = A0_84949:get()
  if L1_84950.active then
    local L2_84951 = require("window.actions.start_titans.modal")()
    L2_84951:show()
    local L3_84952, L4_84953 = L2_84951.show, L2_84951
  end
end

L2_84940.on_click = L4_84942

function L4_84942(A0_84954)
  local L1_84955, L2_84956 = A0_84954:get(), A0_84954
  L2_84956 = L1_84955.active
  if L2_84956 then
    L2_84956 = L1_84939.current_scene
    if L2_84956 then
      L2_84956 = L1_84939.current_scene
      L2_84956 = L2_84956.name
      L2_84956 = L2_84956 == "TitansHomeScene"
      return L2_84956
    end
  end
  L2_84956 = false
  return L2_84956
end

L2_84940.need_show_btn = L4_84942
return L2_84940
