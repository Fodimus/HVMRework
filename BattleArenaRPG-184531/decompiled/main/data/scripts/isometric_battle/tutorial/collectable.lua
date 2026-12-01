local L0_100013 = require, "utils.common"
local L0_100013, L1_100014 = L0_100013("utils.common"), "utils.common"
L1_100014 = require
local L1_100014, L2_100015 = L1_100014("isometric_battle.collectable_map_decor"), "isometric_battle.collectable_map_decor"
L2_100015 = require
L2_100015 = L2_100015("isometric_battle.tutorial.hover_class")
local L3_100016 = L0_100013.class, L1_100014
local L3_100016, L4_100017 = L3_100016(L1_100014), L1_100014
L4_100017 = L2_100015.check_touch
L3_100016.check_touch = L4_100017
L4_100017 = L2_100015.set_hover
L3_100016.set_hover = L4_100017
L4_100017 = L2_100015.start_selection
L3_100016.start_selection = L4_100017
L4_100017 = L2_100015.build_outline
L3_100016.build_outline = L4_100017
L4_100017 = L2_100015.clear_hover
L3_100016.clear_hover = L4_100017
L4_100017 = L2_100015.on_up
L3_100016.on_up = L4_100017

function L4_100017(A0_100018, ...)
  L3_100016.baseclass._init(A0_100018, ...)
  local L1_100019, L2_100020 = L2_100015.init, L2_100015, A0_100018
  L1_100019(L2_100020, A0_100018)
  local L3_100021 = A0_100018
end

L3_100016._init = L4_100017

function L4_100017(A0_100022, A1_100023)
  L3_100016.baseclass.update(A0_100022, A1_100023)
  local L3_100024 = L2_100015.update, L2_100015, A0_100022
  local L4_100025 = L2_100015, A0_100022, A1_100023
  L3_100024(L4_100025, A0_100022, A1_100023)
  local L5_100026 = A0_100022
end

L3_100016.update = L4_100017

function L4_100017(A0_100027, A1_100028, A2_100029)
  local L3_100030, L6_100033 = L0_100013.call_delayed, A1_100028
  local L5_100032 = A2_100029 or 0, function()
    if A0_100027.skeleton then
      local L0_100034, L1_100035 = A0_100027.skeleton.controller.StartAnimation, A0_100027.skeleton.controller, "Crush"
      local L2_100036 = "Crush", 1
      L0_100034(L1_100035, L2_100036, 1)
      local L3_100037 = 1
      L0_100034 = A0_100027.skeleton
      L0_100034 = L0_100034.controller
      
      function L1_100035()
        A0_100027:destroy()
        local L1_100038 = A0_100027.destroy
      end
      
      L0_100034.OnEnd = L1_100035
    end
  end
  L3_100030(L6_100033, L5_100032, function()
    if A0_100027.skeleton then
      local L0_100034, L1_100035 = A0_100027.skeleton.controller.StartAnimation, A0_100027.skeleton.controller, "Crush"
      local L2_100036 = "Crush", 1
      L0_100034(L1_100035, L2_100036, 1)
      local L3_100037 = 1
      L0_100034 = A0_100027.skeleton
      L0_100034 = L0_100034.controller
      
      function L1_100035()
        A0_100027:destroy()
        local L1_100038 = A0_100027.destroy
      end
      
      L0_100034.OnEnd = L1_100035
    end
  end)
end

L3_100016.disapear = L4_100017

function L4_100017(A0_100039, A1_100040)
  L3_100016.baseclass.destroy(A0_100039, A1_100040)
  local L3_100041 = L2_100015.discard, L2_100015, A0_100039
  L3_100041(L2_100015, A0_100039)
  local L4_100042 = L2_100015
end

L3_100016.destroy = L4_100017
return L3_100016
