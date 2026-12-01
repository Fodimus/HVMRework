local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = require
L6_1 = "client.actions.action_with_btn"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)
L4_1.main_btn_layout = "ui/main/action_icon.layout"
L4_1.priority = 0.34

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "login_quest"
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = require
    L3_2 = "window.actions.login_quest.login_quest_modal"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L3_2 = L3_2()
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  end
end

L4_1.on_click = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.get
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.login_quest
  L6_2 = L4_2
  L5_2 = L4_2.get_reward_def
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L5_2.rewards
    if L6_2 then
      L6_2 = ipairs
      L7_2 = L5_2.rewards
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = L10_2.type
        L12_2 = L2_1.reward_type
        L12_2 = L12_2.skin
        if L11_2 == L12_2 then
          L11_2 = L3_1.skins
          L11_2 = L11_2.by_id
          L12_2 = L10_2.id
          L11_2 = L11_2[L12_2]
          if L11_2 then
            L12_2 = "avatar/"
            L13_2 = L11_2.icon
            L14_2 = ".jpg"
            L12_2 = L12_2 .. L13_2 .. L14_2
            L3_2.icon = L12_2
            break
          end
        end
      end
    end
  end
  L6_2 = L3_2.icon
  if not L6_2 then
    L6_2 = "actions/icons/icon_rewards_road.nxi"
  end
  L3_2.icon = L6_2
  L6_2 = TRSTR
  L6_2 = L6_2["login_quest.title"]
  L3_2.override_title = L6_2
  L6_2 = TRSTR
  L6_2 = L6_2["level_up.login"]
  L3_2.override_text = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.has_rewards
  L9_2 = L1_2
  L8_2 = L1_2.is_user_registered_on_portal
  L8_2 = L8_2(L9_2)
  L9_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L3_2.need_notification = L6_2
  return L3_2
end

L4_1.get = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.active
  return L1_2
end

L4_1.need_show_btn = L5_1
return L4_1
