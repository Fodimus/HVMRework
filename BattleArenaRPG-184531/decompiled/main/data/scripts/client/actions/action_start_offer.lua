local L0_84899, L3_84902 = require, "utils.common"
L0_84899 = L0_84899(L3_84902)
L3_84902 = require
local L3_84902, L2_84901 = L3_84902("client.context"), "client.context"
L2_84901 = L0_84899.class
local L4_84903 = require("client.actions.action_base")
L2_84901 = L2_84901(L4_84903, require("client.actions.action_base"))

function L4_84903(A0_84904)
  local L2_84905 = L2_84901.baseclass._init, A0_84904, "start_offer"
  L2_84905(A0_84904, "start_offer")
  local L3_84906 = A0_84904
end

L2_84901._init = L4_84903

function L4_84903(A0_84907)
  local L1_84908 = L2_84901.baseclass.get, A0_84907
  local L1_84908, L2_84909 = L1_84908(A0_84907), A0_84907
  L2_84909 = TRSTR
  L2_84909 = L2_84909["start_offer.title"]
  L1_84908.override_title = L2_84909
  L2_84909 = TRSTR
  L2_84909 = L2_84909["start_offer.descr"]
  L1_84908.override_text = L2_84909
  L2_84909 = L1_84900.instance
  L2_84909 = L2_84909.model
  L2_84909 = L2_84909.actions
  L2_84909 = L2_84909.start_offer
  local L3_84910, L4_84911 = L2_84909.have_pack, L2_84909, L1_84900.instance
  L3_84910 = L3_84910(L4_84911, L1_84900.instance)
  if not L3_84910 then
    L1_84908.active = false
  end
  return L1_84908
end

L2_84901.get = L4_84903

function L4_84903(A0_84912)
  local L1_84913 = A0_84912:get()
  if L1_84913.active then
    local L2_84914 = require("window.actions.start_offer_modal")()
    L2_84914:show()
    local L3_84915, L4_84916 = L2_84914.show, L2_84914
  end
end

L2_84901.on_click = L4_84903
return L2_84901
