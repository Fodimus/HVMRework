local L0_106934 = require, "utils.common"
local L0_106934, L1_106935 = L0_106934("utils.common"), "utils.common"
L1_106935 = require
local L1_106935, L2_106936 = L1_106935("map.game_building"), "map.game_building"
L2_106936 = require
L2_106936 = L2_106936("client.context")
local L3_106937 = L0_106934.class, L1_106935
local L3_106937, L4_106938 = L3_106937(L1_106935), L1_106935

function L4_106938(A0_106939, ...)
  local L1_106940, L2_106941, L3_106942
  L1_106940 = L3_106937.baseclass
  L1_106940 = L1_106940._init
  L2_106941 = A0_106939
  L3_106942 = ...
  L1_106940(L2_106941, L3_106942)
end

L3_106937._init = L4_106938

function L4_106938(A0_106943, ...)
  L3_106937.baseclass.update_visual(A0_106943)
  local L2_106944 = L3_106937.baseclass.update_visual
end

L3_106937.update_visual = L4_106938

function L4_106938(A0_106945)
  local L1_106946
  L1_106946 = L2_106936.instance
  local L2_106947 = L1_106946:server_time()
  local L3_106948 = L1_106946.model.actions.tournament:season_is_active(L2_106947) or L1_106946.tournament:is_active() or L1_106946.tournament:is_completed()
  local L4_106949, L5_106950 = L1_106946.model.shop_tournament.need_refresh, L1_106946.model.shop_tournament, L2_106947
  local L4_106949, L6_106951 = L3_106948 and L4_106949(L5_106950, L2_106947), L2_106947
  return L4_106949
end

L3_106937.check_need_notifications = L4_106938

function L4_106938(A0_106952)
  local L1_106953, L2_106954, L3_106955 = A0_106952:is_unlocked(), A0_106952, nil
  if not L1_106953 then
    return
  end
  L3_106955 = A0_106952
  L2_106954 = A0_106952.set_notification
  local L4_106956, L5_106957 = A0_106952:check_need_notifications()
  L2_106954(L3_106955, L4_106956, L5_106957)
end

L3_106937.check_update_state = L4_106938
return L3_106937
