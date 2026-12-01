local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.season_battle.reward_popup"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L5_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.is_fake
  if L1_2 then
    L1_2 = L1_1.instance
    L2_2 = L1_2.model
    L2_2 = L2_2.season_battle_safe
    L3_2 = L2_2
    L2_2 = L2_2.get_progress_target
    L2_2 = L2_2(L3_2)
    L3_2 = {}
    L4_2 = TRSTR
    L5_2 = "perks."
    L6_2 = A0_2.name
    L7_2 = ".title"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L4_2 = L4_2[L5_2]
    L3_2.title = L4_2
    L3_2.color = "#a64deb"
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L7_2 = "perks."
    L8_2 = A0_2.name
    L9_2 = ".description"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2 = L6_2[L7_2]
    L7_2 = L2_1.int_to_string
    L8_2 = L2_2
    L7_2 = L7_2(L8_2)
    L5_2.progress_count = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L3_2.description = L4_2
    return L3_2
  else
    L1_2 = L1_1.instance
    L2_2 = L1_2.model
    L2_2 = L2_2.season_battle_safe
    L3_2 = L2_2
    L2_2 = L2_2.get_progress_target
    L2_2 = L2_2(L3_2)
    L3_2 = nil
    L4_2 = L1_2.model
    L4_2 = L4_2.season_battle
    L5_2 = L4_2
    L4_2 = L4_2.get_season_info
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L4_2.end_at
      if L5_2 then
        goto lbl_52
      end
    end
    L3_2 = "---"
    goto lbl_59
    ::lbl_52::
    L5_2 = L3_1.timediff_tostring
    L6_2 = L4_2.end_at
    L8_2 = L1_2
    L7_2 = L1_2.server_time
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 - L7_2
    L5_2 = L5_2(L6_2)
    L3_2 = L5_2
    ::lbl_59::
    L5_2 = {}
    L6_2 = TRSTR
    L7_2 = "season_battle."
    L8_2 = A0_2.name
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L5_2.title = L6_2
    L5_2.color = "#efd955"
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L9_2 = "season_battle."
    L10_2 = A0_2.name
    L11_2 = ".description"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L8_2 = L8_2[L9_2]
    L9_2 = L2_1.int_to_string
    L10_2 = L2_2
    L9_2 = L9_2(L10_2)
    L7_2.progress_count = L9_2
    L9_2 = L4_1.season_battle_settings
    L9_2 = L9_2.battle_pass_safe_coef
    L7_2.stone_count = L9_2
    L7_2.timer = L3_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.description = L6_2
    return L5_2
  end
end

L6_1.get_reward_info = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  if not A3_2 then
    L4_2 = {}
    A3_2 = L4_2
  end
  L4_2 = L6_1.get_reward_info
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = L1_1.instance
  L6_2 = L5_2.model
  L6_2 = L6_2.season_battle
  L6_2 = L6_2.state
  L6_2 = L6_2.progress
  L7_2 = A3_2.show_status
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.is_pay_pass
    L9_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = A2_2.progress_target
      if L6_2 < L7_2 then
        L7_2 = "#f2db22"
        L8_2 = L0_1.format
        L9_2 = {}
        L10_2 = TRSTR
        L10_2 = L10_2["season_reward.need_pass_and_progress"]
        L11_2 = "#ffffff"
        L12_2 = TRSTR
        L12_2 = L12_2.icon_season_progress
        L13_2 = L2_1.int_to_string
        L14_2 = A2_2.progress_target
        L14_2 = L14_2 - L6_2
        L13_2 = L13_2(L14_2)
        L14_2 = "#f2db22"
        L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
        L9_2.progress_amount = L11_2
        L11_2 = TRSTR
        L12_2 = "season_battle."
        L13_2 = A2_2.level_name
        L12_2 = L12_2 .. L13_2
        L11_2 = L11_2[L12_2]
        L9_2.pass = L11_2
        L9_2[1] = L10_2
        L8_2 = L8_2(L9_2)
        L7_2 = L7_2 .. L8_2
        L4_2.status = L7_2
      else
        L7_2 = "#f2db22"
        L8_2 = L0_1.format
        L9_2 = {}
        L10_2 = TRSTR
        L10_2 = L10_2["season_reward.need_pass"]
        L11_2 = TRSTR
        L12_2 = "season_battle."
        L13_2 = A2_2.level_name
        L12_2 = L12_2 .. L13_2
        L11_2 = L11_2[L12_2]
        L9_2.pass = L11_2
        L9_2[1] = L10_2
        L8_2 = L8_2(L9_2)
        L7_2 = L7_2 .. L8_2
        L4_2.status = L7_2
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.update_info
  L9_2 = L4_2
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.show_on_widget
  L9_2 = A1_2
  L7_2(L8_2, L9_2)
end

L6_1.show = L7_1
return L6_1
