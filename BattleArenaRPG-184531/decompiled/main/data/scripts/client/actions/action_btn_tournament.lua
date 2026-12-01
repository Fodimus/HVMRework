local L0_82926, L6_82932 = require, "client.context"
L0_82926 = L0_82926(L6_82932)
L6_82932 = require
local L6_82932, L2_82928 = L6_82932("utils.animation"), "utils.animation"
L2_82928 = require
local L2_82928, L3_82929 = L2_82928("utils.common"), "utils.common"
L3_82929 = require
local L3_82929, L4_82930 = L3_82929("model.defs"), "model.defs"
L4_82930 = require
local L4_82930, L5_82931 = L4_82930("utils.time"), "utils.time"
L5_82931 = L2_82928.class
local L7_82933 = require("client.actions.action_btn")
L5_82931 = L5_82931(L7_82933, require("client.actions.action_btn"))

function L7_82933(A0_82934, A1_82935)
  local L5_82939 = L5_82931.baseclass.set_pos
  local L3_82937 = A0_82934, A1_82935
  L5_82939(L3_82937, A1_82935)
  local L4_82938 = A1_82935
  L5_82939 = A0_82934._status_bubble
  if L5_82939 then
    L5_82939 = A0_82934._status_bubble
    L3_82937 = {
      L4_82938,
      A0_82934._layout.position.top - 1
    }
    L4_82938 = A0_82934._layout
    L4_82938 = L4_82938.position
    L4_82938 = L4_82938.left
    L4_82938 = L4_82938 - 4
    L5_82939.position = L3_82937
  end
end

L5_82931.set_pos = L7_82933

function L7_82933(A0_82940, A1_82941, A2_82942)
  local L3_82943, L4_82944
  L3_82943 = L0_82926.instance
  local L3_82943, L13_82953 = L3_82943.tournament, nil
  L4_82944 = A0_82940._layout
  L13_82953 = L4_82944.findWidget
  L13_82953 = L13_82953(L4_82944, "image")
  L13_82953 = L13_82953.findSkinWidget
  L13_82953 = L13_82953(L13_82953, "icon")
  local L6_82946, L7_82947 = L4_82944.findWidget, L4_82944, "notification"
  L6_82946 = L6_82946(L7_82947, "notification")
  L7_82947 = A0_82940._progress_label
  local L8_82948, L9_82949 = L3_82943.get_current_season_id, L3_82943, A2_82942
  local L8_82948, L9_82949, L10_82950 = L8_82948(L9_82949, A2_82942)
  L10_82950 = images
  L10_82950 = L10_82950.icons
  local L11_82951 = L9_82949, "tournament_icon"
  local L11_82951, L12_82952 = L11_82951 .. "tournament_icon", "tournament_icon"
  L10_82950 = L10_82950[L11_82951]
  L13_82953.image = L10_82950
  L11_82951 = false
  L12_82952 = ""
  L7_82947.caption = ""
  if L3_82943:is_active() then
    if L3_82943:is_completed() then
      L7_82947.caption = TRSTR["action.tournament.get_reward"]
      A1_82941.need_notification = true
    elseif L3_82943:get_active_phase() and L3_82929.tournament_settings.phase_battle_time - (A2_82942 - L3_82943:get_active_phase()) >= 0 then
      L7_82947.caption = L4_82930.timediff_tostring(L3_82929.tournament_settings.phase_battle_time - (A2_82942 - L3_82943:get_active_phase()))
      local L19_82958 = nil, L3_82943:get_active_phase()
      local L20_82959 = L3_82943:get_active_phase()
      repeat
        if L3_82943:get_model():get_phase_battle(L3_82943:get_active_phase()) then
          L11_82951 = true
          L12_82952 = "already_attacked"
        else
          L11_82951 = true
          L12_82952 = "can_attack"
          L19_82958 = L20_82959
          A1_82941.need_notification = true
        end
        if not (not (L20_82959 and A0_82940._last_forced_update_time) or A2_82942 - A0_82940._last_forced_update_time > 1) then
          goto lbl_110
        end
        A0_82940._last_forced_update_time = A2_82942
        do break end -- pseudo-goto
        L20_82959 = L3_82943.is_requested
        L20_82959 = L20_82959(L3_82943)
        if L20_82959 then
          L20_82959 = TRSTR
          L20_82959 = L20_82959["action.tournament.searching_for_opponent"]
          L7_82947.caption = L20_82959
        else
          L20_82959 = A1_82941.end_at
          if L20_82959 then
            L20_82959 = A1_82941.end_at
            L20_82959 = A1_82941.end_at
            L20_82959 = A2_82942 < L20_82959 and L20_82959 - A2_82942
          end
          L7_82947.caption = L20_82959 and L4_82930.timediff_tostring(L20_82959) or ""
        end
      until true
    end
  end
  ::lbl_110::
  L20_82959 = A1_82941.need_notification
  L6_82946.visible = L20_82959
  L20_82959 = A0_82940.show_status_bubble
  local L16_82956 = A0_82940, L11_82951, L12_82952
  local L17_82957 = L11_82951, L12_82952, L19_82958
  L20_82959(L16_82956, L17_82957, L12_82952, L19_82958)
end

L5_82931.update = L7_82933

function L7_82933(A0_82960, A1_82961, A2_82962, A3_82963)
  local L4_82964
  L4_82964 = A0_82960._status_bubble
  L4_82964.visible = A1_82961
  if A2_82962 == A0_82960._status_prev and A3_82963 == A0_82960._args_prev then
    return
  else
    A0_82960._status_prev = A2_82962
    A0_82960._args_prev = A3_82963
  end
  if A1_82961 then
    local L5_82965 = L4_82964.findWidget, L4_82964, "check_mark"
    L5_82965 = L5_82965(L4_82964, "check_mark")
    local L6_82966, L7_82967 = L4_82964.findWidget, L4_82964, "status_text"
    local L6_82966, L8_82968 = L6_82966(L7_82967, "status_text"), "status_text"
    if A2_82962 == "can_attack" then
      L6_82966.caption = A3_82963
      L5_82965.visible = false
    elseif A2_82962 == "already_attacked" then
      L6_82966.caption = ""
      L5_82965.visible = true
    end
  end
end

L5_82931.show_status_bubble = L7_82933
return L5_82931
