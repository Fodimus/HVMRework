local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = require
L7_1 = "window.guild.festive_event.quest_item"
L6_1, L7_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1)

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A2_2.id
  A0_2._id = L3_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos_quests
  L2_2 = L1_2
  L1_2 = L1_2.get
  L3_2 = A0_2._id
  return L1_2(L2_2, L3_2)
end

L5_1.get_model = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L3_2.state
  L5_2 = L3_2.progress_target
  L6_2 = L3_2.progress
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "bg_root"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "progress"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "status"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L7_2
  L10_2 = L7_2.findWidget
  L12_2 = "take_button"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "restart_button"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = math
  L12_2 = L12_2.min
  L13_2 = L6_2
  L14_2 = L5_2
  L12_2 = L12_2(L13_2, L14_2)
  L8_2.progressPosition = L12_2
  L8_2.progressRange = L5_2
  L13_2 = L8_2
  L12_2 = L8_2.findWidget
  L14_2 = "progress_label"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L3_1.int_to_string
  L14_2 = math
  L14_2 = L14_2.min
  L15_2 = L6_2
  L16_2 = L5_2
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2 = L14_2(L15_2, L16_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
  L14_2 = "/"
  L15_2 = L3_1.int_to_string
  L16_2 = L5_2
  L15_2 = L15_2(L16_2)
  L13_2 = L13_2 .. L14_2 .. L15_2
  L12_2.caption = L13_2
  L12_2 = L2_1.quest_state
  L12_2 = L12_2.active
  L12_2 = L4_2 == L12_2
  L8_2.visible = L12_2
  L12_2 = L2_1.quest_state
  L12_2 = L12_2.taken
  L12_2 = L4_2 == L12_2
  L9_2.visible = L12_2
  L12_2 = L2_1.quest_state
  L12_2 = L12_2.complete
  L12_2 = L4_2 == L12_2
  L10_2.visible = L12_2
  L12_2 = L2_1.quest_state
  L12_2 = L12_2.taken
  L12_2 = L4_2 == L12_2
  L11_2.visible = L12_2
  L12_2 = L2_1.quest_state
  L12_2 = L12_2.taken
  L12_2 = L4_2 == L12_2
  L13_2 = not L12_2
  L7_2.enabled = L13_2
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "tick"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.visible = L12_2
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "image"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L13_2
  L13_2 = L13_2.findSkinWidget
  L15_2 = "icon"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = application
  L14_2 = L14_2.resources
  L15_2 = L14_2
  L14_2 = L14_2.GetDelayedImage
  L16_2 = L3_2.icon
  if L16_2 then
    L16_2 = L3_2.icon
    if L16_2 ~= "" then
      L16_2 = "gamedata/art/"
      L17_2 = L3_2.icon
      L16_2 = L16_2 .. L17_2
      if L16_2 then
        goto lbl_113
      end
    end
  end
  L16_2 = "gamedata/art/depths_chaos_quests/scores.nxi"
  ::lbl_113::
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.image = L14_2
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "reward_container"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = not L12_2
  L14_2.visible = L15_2
  L16_2 = L14_2
  L15_2 = L14_2.findWidget
  L17_2 = "cards_icon"
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L14_2
  L16_2 = L14_2.findWidget
  L18_2 = "cards_amount"
  L16_2 = L16_2(L17_2, L18_2)
  L18_2 = L14_2
  L17_2 = L14_2.findWidget
  L19_2 = "scores_icon"
  L17_2 = L17_2(L18_2, L19_2)
  L19_2 = L14_2
  L18_2 = L14_2.findWidget
  L20_2 = "scores_amount"
  L18_2 = L18_2(L19_2, L20_2)
  L15_2.visible = false
  L16_2.visible = false
  L17_2.visible = false
  L18_2.visible = false
  L19_2 = {}
  L20_2 = L1_1.instance
  L21_2 = L20_2
  L20_2 = L20_2.server_time
  L20_2 = L20_2(L21_2)
  L21_2 = L1_1.instance
  L21_2 = L21_2.model
  L21_2 = L21_2.depths_chaos_quests_trophy_road
  L22_2 = L21_2
  L21_2 = L21_2.get_modifier
  L23_2 = L20_2
  L21_2 = L21_2(L22_2, L23_2)
  if 1 < L21_2 then
    L22_2 = "#67EF54"
    if L22_2 then
      goto lbl_152
    end
  end
  L22_2 = "#ffffff"
  ::lbl_152::
  if L12_2 then
    L22_2 = "#969696"
  end
  L23_2 = ipairs
  L24_2 = L3_2.rewards
  L23_2, L24_2, L25_2 = L23_2(L24_2)
  for L26_2, L27_2 in L23_2, L24_2, L25_2 do
    L28_2 = math
    L28_2 = L28_2.ceil
    L29_2 = L27_2.amount
    L29_2 = L29_2 * L21_2
    L28_2 = L28_2(L29_2)
    L29_2 = L27_2.type
    L30_2 = L2_1.extra_reward_type
    L30_2 = L30_2.none
    if L29_2 == L30_2 then
      L29_2 = L27_2.tag
      if L29_2 == "trophy" then
        L29_2 = application
        L29_2 = L29_2.resources
        L30_2 = L29_2
        L29_2 = L29_2.GetDelayedImage
        L31_2 = "gamedata/art/depths_chaos_quests/scores.nxi"
        L29_2 = L29_2(L30_2, L31_2)
        L17_2.image = L29_2
        L17_2.visible = true
        L29_2 = L22_2
        L30_2 = "x"
        L31_2 = L3_1.int_to_string
        L32_2 = L28_2
        L31_2 = L31_2(L32_2)
        L29_2 = L29_2 .. L30_2 .. L31_2
        L18_2.caption = L29_2
        L18_2.visible = true
        L29_2 = table
        L29_2 = L29_2.insert
        L30_2 = L19_2
        L31_2 = L17_2
        L29_2(L30_2, L31_2)
        L29_2 = table
        L29_2 = L29_2.insert
        L30_2 = L19_2
        L31_2 = L18_2
        L29_2(L30_2, L31_2)
      else
        L29_2 = L27_2.tag
        if L29_2 ~= "soul" then
          L29_2 = L27_2.tag
          if L29_2 ~= "souls" then
            goto lbl_229
          end
        end
        L29_2 = application
        L29_2 = L29_2.resources
        L30_2 = L29_2
        L29_2 = L29_2.GetDelayedImage
        L31_2 = "gamedata/art/depths_chaos_quests/souls.nxi"
        L29_2 = L29_2(L30_2, L31_2)
        L15_2.image = L29_2
        L15_2.visible = true
        L29_2 = L22_2
        L30_2 = "x"
        L31_2 = L3_1.int_to_string
        L32_2 = L28_2
        L31_2 = L31_2(L32_2)
        L29_2 = L29_2 .. L30_2 .. L31_2
        L16_2.caption = L29_2
        L16_2.visible = true
        L29_2 = table
        L29_2 = L29_2.insert
        L30_2 = L19_2
        L31_2 = L15_2
        L29_2(L30_2, L31_2)
        L29_2 = table
        L29_2 = L29_2.insert
        L30_2 = L19_2
        L31_2 = L16_2
        L29_2(L30_2, L31_2)
      end
    end
    ::lbl_229::
  end
  L23_2 = L4_1.center_widgets_in_container_h
  L24_2 = L14_2
  L25_2 = L19_2
  L26_2 = nil
  L27_2 = {}
  L27_2[2] = true
  L27_2[4] = true
  L23_2(L24_2, L25_2, L26_2, L27_2)
end

L5_1.updateWidget = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = nil
    return L5_2
  end
  L5_2 = L4_2.state
  L6_2 = L4_2.progress_target
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L10_2 = "depths_chaos_quest."
  L11_2 = L4_2.id
  L12_2 = ".descr"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L10_2 = L3_1.int_to_string
  L11_2 = L6_2
  L10_2 = L10_2(L11_2)
  L8_2.progress_target = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L2_2.title = L7_2
  L7_2 = L2_1.quest_state
  L7_2 = L7_2.active
  if L5_2 ~= L7_2 then
    L7_2 = L2_1.quest_state
    L7_2 = L7_2.complete
    if L5_2 ~= L7_2 then
      goto lbl_113
    end
  end
  L7_2 = "#0FE7FF"
  L8_2 = TRSTR
  L8_2 = L8_2["season_battle.reward_label"]
  L9_2 = "#FFFFFF"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L2_2.description = L7_2
  L7_2 = L1_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = L1_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.depths_chaos_quests_trophy_road
  L9_2 = L8_2
  L8_2 = L8_2.get_modifier
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  if 1 < L8_2 then
    L9_2 = "#67EF54"
    if L9_2 then
      goto lbl_60
    end
  end
  L9_2 = "#ffffff"
  ::lbl_60::
  L10_2 = ipairs
  L11_2 = L4_2.rewards
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = math
    L15_2 = L15_2.ceil
    L16_2 = L14_2.amount
    L16_2 = L16_2 * L8_2
    L15_2 = L15_2(L16_2)
    L16_2 = L14_2.type
    L17_2 = L2_1.extra_reward_type
    L17_2 = L17_2.none
    if L16_2 == L17_2 then
      L16_2 = L14_2.tag
      if L16_2 == "trophy" then
        L16_2 = L9_2
        L17_2 = "x"
        L18_2 = L3_1.int_to_string
        L19_2 = L15_2
        L18_2 = L18_2(L19_2)
        L16_2 = L16_2 .. L17_2 .. L18_2
        L2_2.scores_amount = L16_2
        L16_2 = application
        L16_2 = L16_2.resources
        L17_2 = L16_2
        L16_2 = L16_2.GetDelayedImage
        L18_2 = "gamedata/art/depths_chaos_quests/scores.nxi"
        L16_2 = L16_2(L17_2, L18_2)
        L2_2.scores_image = L16_2
      else
        L16_2 = L14_2.tag
        if L16_2 ~= "soul" then
          L16_2 = L14_2.tag
          if L16_2 ~= "souls" then
            goto lbl_110
          end
        end
        L16_2 = L9_2
        L17_2 = "x"
        L18_2 = L3_1.int_to_string
        L19_2 = L15_2
        L18_2 = L18_2(L19_2)
        L16_2 = L16_2 .. L17_2 .. L18_2
        L2_2.cards_amount = L16_2
        L16_2 = application
        L16_2 = L16_2.resources
        L17_2 = L16_2
        L16_2 = L16_2.GetDelayedImage
        L18_2 = "gamedata/art/depths_chaos_quests/souls.nxi"
        L16_2 = L16_2(L17_2, L18_2)
        L2_2.cards_image = L16_2
      end
    end
    ::lbl_110::
  end
  goto lbl_125
  ::lbl_113::
  L7_2 = L2_1.quest_state
  L7_2 = L7_2.taken
  if L5_2 == L7_2 then
    L7_2 = "#0FE7FF"
    L8_2 = TRSTR
    L8_2 = L8_2["season_battle.reward_taken"]
    L7_2 = L7_2 .. L8_2
    L2_2.complete = L7_2
  else
    L7_2 = nil
    return L7_2
  end
  ::lbl_125::
  return L2_2
end

L5_1.get_popup_data = L6_1
return L5_1
