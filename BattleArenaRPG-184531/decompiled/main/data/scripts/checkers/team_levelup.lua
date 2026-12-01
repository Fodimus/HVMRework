local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.scene_manager"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = L0_1
L5_1 = L5_1(L6_1)
L5_1.name = "team_level_up"

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.need_level_up
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "team_level_up triggered"
    L3_2(L4_2)
    A0_2.triggered = true
  else
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "team_level_up triggered clear"
    L3_2(L4_2)
    A0_2.triggered = false
  end
end

L5_1.process = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.current_scene
  if L1_2 then
    L1_2 = L3_1.current_scene
    L1_2 = L1_2.top_modal
    if L1_2 then
      L2_2 = L1_2.skip_checker_present
      if L2_2 then
        L2_2 = log
        L2_2 = L2_2.info
        L3_2 = "team_level_up present skip"
        L2_2(L3_2)
        return
      end
    end
    L2_2 = L3_1.current_scene
    L2_2 = L2_2.name
    if L2_2 == "MinigameTowerScene" then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "team_level_up skipped in MinigameTowerScene"
      L2_2(L3_2)
      return
    end
  end
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "team_level_up present "
  L1_2(L2_2)
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "client.context"
  L1_2 = L1_2(L2_2)
  L2_2 = require
  L3_2 = "alerts.team_level_up"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.wait_close
  L3_2(L4_2)
  L3_2 = L1_2.instance
  L5_2 = L3_2
  L4_2 = L3_2.request_average_level
  L4_2(L5_2)
  L4_2 = L3_2.video_ad
  L5_2 = L4_2
  L4_2 = L4_2.on_team_level_up
  L4_2(L5_2)
  L4_2 = require
  L5_2 = "platform.social"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.platform
  L6_2 = log
  L6_2 = L6_2.info
  L7_2 = "level up on platform:"
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L4_2.force_login_level
  if L6_2 then
    L6_2 = log
    L6_2 = L6_2.info
    L7_2 = "check social login"
    L6_2(L7_2)
    L7_2 = L3_2
    L6_2 = L3_2.is_socail_assigned
    L8_2 = L4_2.prefix
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L6_2 = L3_2.model
      L6_2 = L6_2.user
      L6_2 = L6_2.team
      L6_2 = L6_2.level
      L7_2 = L4_2.force_login_level
      if L6_2 >= L7_2 then
        L6_2 = L4_2.login_levels
        if L6_2 then
          L7_2 = false
          L8_2 = ipairs
          L9_2 = L6_2
          L8_2, L9_2, L10_2 = L8_2(L9_2)
          for L11_2, L12_2 in L8_2, L9_2, L10_2 do
            L13_2 = L3_2.model
            L13_2 = L13_2.user
            L13_2 = L13_2.team
            L13_2 = L13_2.level
            if L12_2 == L13_2 then
              L7_2 = true
            end
          end
          if not L7_2 then
            L8_2 = log
            L8_2 = L8_2.info
            L9_2 = "skip request login, level not exist in login_levels"
            L8_2(L9_2)
            return
          end
        end
        L7_2 = log
        L7_2 = L7_2.info
        L8_2 = "request login"
        L7_2(L8_2)
        L7_2 = L2_1.show
        L8_2 = {}
        L9_2 = TRSTR
        L9_2 = L9_2["web.force_login_alert"]
        L8_2.text = L9_2
        L9_2 = {}
        
        function L10_2()
          local L0_3, L1_3
          L0_3 = L4_2.login
          L1_3 = true
          L0_3(L1_3)
        end
        
        L9_2.on = L10_2
        L8_2.ok = L9_2
        L7_2(L8_2)
    end
    else
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "already logged in"
      L6_2(L7_2)
    end
  end
  if L5_2 == "web" then
    L6_2 = L3_2.model
    L6_2 = L6_2.actions
    L6_2 = L6_2.login_quest
    L8_2 = L6_2
    L7_2 = L6_2.need_start
    L9_2 = now
    L11_2 = L3_2
    L10_2 = L3_2.is_user_registered_on_portal
    L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    if L7_2 then
      L8_2 = L4_1.start_action
      L9_2 = {}
      L9_2.action = "login_quest"
      L8_2 = L8_2(L9_2)
      L10_2 = L3_2
      L9_2 = L3_2.execute
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L9_2 = log
        L9_2 = L9_2.info
        L10_2 = "login_quest"
        L11_2 = "action started"
        L9_2(L10_2, L11_2)
        L9_2 = require
        L10_2 = "window.actions.login_quest.login_quest_modal"
        L9_2 = L9_2(L10_2)
        L9_2 = L9_2()
        L11_2 = L9_2
        L10_2 = L9_2.show
        L10_2(L11_2)
      else
        L9_2 = log
        L9_2 = L9_2.error
        L10_2 = "login_quest"
        L11_2 = "failed start action"
        L9_2(L10_2, L11_2)
      end
    end
  end
end

L5_1.present = L6_1
return L5_1
