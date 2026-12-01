local L0_84917, L3_84920 = require, "utils.common"
L0_84917 = L0_84917(L3_84920)
L3_84920 = require
local L3_84920, L2_84919 = L3_84920("client.context"), "client.context"
L2_84919 = L0_84917.class
local L4_84921 = require("client.actions.action_with_btn")
L2_84919 = L2_84919(L4_84921, require("client.actions.action_with_btn"))
L2_84919.main_btn_layout = "ui/main/action_icon.layout"
L2_84919.priority = 6.6

function L4_84921(A0_84922)
  local L2_84923 = L2_84919.baseclass._init, A0_84922, "start_offer_v2"
  L2_84923(A0_84922, "start_offer_v2")
  local L3_84924 = A0_84922
end

L2_84919._init = L4_84921

function L4_84921(A0_84925)
  local L1_84926 = L2_84919.baseclass.get, A0_84925
  local L1_84926, L2_84927 = L1_84926(A0_84925), A0_84925
  L2_84927 = TRSTR
  L2_84927 = L2_84927["start_offer_v2.title"]
  L1_84926.override_title = L2_84927
  L2_84927 = TRSTR
  L2_84927 = L2_84927["start_offer_v2.descr"]
  L1_84926.override_text = L2_84927
  L2_84927 = L1_84918.instance
  L2_84927 = L2_84927.model
  L2_84927 = L2_84927.actions
  L2_84927 = L2_84927.start_offer_v2
  local L3_84928, L4_84929 = L2_84927.have_pack, L2_84927, L1_84918.instance
  L3_84928 = L3_84928(L4_84929, L1_84918.instance)
  if not L3_84928 then
    L1_84926.active = false
  end
  return L1_84926
end

L2_84919.get = L4_84921

function L4_84921(A0_84930)
  local L1_84931 = A0_84930:get()
  if L1_84931.active then
    local L2_84932 = require("window.actions.start_offer_v2_window")()
    L2_84932:show()
    local L3_84933, L4_84934 = L2_84932.show, L2_84932
  end
end

L2_84919.on_click = L4_84921

function L4_84921(A0_84935)
  local L1_84936, L2_84937 = A0_84935:get(), A0_84935
  L2_84937 = L1_84936.active
  return L2_84937
end

L2_84919.need_show_btn = L4_84921
return L2_84919
