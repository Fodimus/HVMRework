local L0_268752 = require, "utils.common"
local L0_268752, L1_268753 = L0_268752("utils.common"), "utils.common"
L1_268753 = require
local L1_268753, L2_268754 = L1_268753("ui.utils"), "ui.utils"
L2_268754 = require
local L2_268754, L3_268755 = L2_268754("window.mail.letter"), "window.mail.letter"
L3_268755 = require
local L3_268755, L4_268756 = L3_268755("client.context"), "client.context"
L4_268756 = require
local L4_268756, L5_268757 = L4_268756("ui.rewards_fill"), "ui.rewards_fill"
L5_268757 = require
L5_268757 = L5_268757("model.constants")
local L6_268758 = L0_268752.class, L2_268754
local L6_268758, L7_268759 = L6_268758(L2_268754), L2_268754

function L7_268759(A0_268760, A1_268761)
  local L2_268762 = L6_268758.baseclass._init, A0_268760
  L2_268762(A0_268760, A1_268761)
  A0_268760._layout_name = "daily_rewards_mail_cell.layout"
  L2_268762 = L3_268755.instance
  L2_268762 = L2_268762.model
  L2_268762 = L2_268762.actions
  L2_268762 = L2_268762.daily_inbox_rewards
  local L3_268763, L4_268764 = L2_268762:get_bg_art(), L2_268762
  if not L3_268763 or L3_268763 == "" then
    A0_268760._layout_name = "daily_rewards_default_mail_cell.layout"
  end
end

L6_268758._init = L7_268759

function L7_268759(A0_268765)
  local L1_268766, L2_268767
  L1_268766 = L3_268755.instance
  L1_268766 = L1_268766.model
  L1_268766 = L1_268766.actions
  L2_268767 = L1_268766
  L1_268766 = L1_268766.get
  L1_268766 = L1_268766(L2_268767, A0_268765.is_action, L3_268755.instance:server_time())
  L2_268767 = L1_268766.def
  L2_268767 = L2_268767.icon
  local L3_268768 = application.resources.GetDelayedImage, application.resources, "gamedata/art/"
  L3_268768 = L3_268768(application.resources, "gamedata/art/" .. L2_268767)
  if L3_268768 then
    local L4_268769, L5_268770 = A0_268765.layout:findWidget("action_icon").findSkinWidget, A0_268765.layout:findWidget("action_icon"), "icon"
    local L4_268769, L6_268771 = L4_268769(L5_268770, "icon"), "icon"
    L4_268769.image = L3_268768
  end
end

L6_268758.build_icon = L7_268759

function L7_268759(A0_268772)
  local L1_268773
  L1_268773 = L3_268755.instance
  L1_268773 = L1_268773.model
  L1_268773 = L1_268773.actions
  L1_268773 = L1_268773.daily_inbox_rewards
  local L2_268774 = L1_268773:get_bg_art()
  local L3_268775 = application.resources.GetDelayedImage, application.resources, "gamedata/art/"
  local L7_268779 = application.resources, "gamedata/art/" .. L2_268774 .. "_bg.nxi"
  L3_268775 = L3_268775(L7_268779, "gamedata/art/" .. L2_268774 .. "_bg.nxi")
  if L3_268775 then
    L7_268779 = A0_268772.layout
    L7_268779 = L7_268779.findWidget
    local L5_268777 = L7_268779, "bg_art"
    local L7_268779, L6_268778 = L7_268779(L5_268777, "bg_art"), "bg_art"
    L7_268779.image = L3_268775
  end
end

L6_268758.setup_bg = L7_268759

function L7_268759(A0_268780)
  local L1_268781, L2_268782
  L1_268781 = A0_268780.text_params
  if L1_268781 then
    L1_268781 = A0_268780.text_params
    L1_268781 = L1_268781.chest_type
    if L1_268781 then
      L1_268781 = A0_268780.text_params
      L1_268781 = L1_268781.chest_type
      if L1_268781 ~= "" then
        L1_268781 = {L2_268782}
        L2_268782 = {}
        L2_268782.type = L5_268757.extra_reward_type.none
        L2_268782.chest_type = A0_268780.text_params.chest_type
        return L1_268781
      end
    end
  end
  L1_268781 = A0_268780.options
  L1_268781 = L1_268781.rewards
  return L1_268781
end

L6_268758.get_rewards = L7_268759

function L7_268759(A0_268783, A1_268784)
  local L2_268785, L3_268786 = A0_268783:get_rewards(), A0_268783
  if L2_268785 then
    L3_268786 = #L2_268785
    if L3_268786 ~= 0 then
      L3_268786 = A0_268783.text_params
      L3_268786 = A0_268783.text_params
      L3_268786 = L3_268786.always_hide_reward
    end
  end
  L3_268786 = not L3_268786 or false
  A0_268783.layout = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/mail_events/" .. A0_268783._layout_name, "", A1_268784)[1]
  A0_268783.layout:findWidget("header").caption = A0_268783.header
  A0_268783.layout:findWidget("content_text").caption = A0_268783.text
  log.debug("[mail]", A0_268783.type, "text:", A0_268783.text)
  A0_268783.layout:findWidget("dot").visible = A0_268783.unreaded
  A0_268783.layout:findWidget("letter_icon").selected = not A0_268783.unreaded
  A0_268783:build_icon()
  A0_268783:setup_bg()
  local L4_268787, L5_268788 = A0_268783.layout.findWidget, A0_268783.layout, "get_button"
  L4_268787 = L4_268787(L5_268788, "get_button")
  L4_268787.visible = true
  L4_268787.enabled = true
  
  function L5_268788(A0_268801)
    local L2_268802 = A0_268783.on_btn_click, A0_268783, A0_268801
    L2_268802(A0_268783, A0_268801)
    local L3_268803 = A0_268783
  end
  
  L1_268753.change_button_skin(L4_268787, "nx_common_gold_button")
  L4_268787.caption = TRSTR.take
  L1_268753.setup_button_click(L4_268787, L5_268788)
  local L6_268789 = A0_268783.layout.findWidget, A0_268783.layout, "content_text"
  L6_268789 = L6_268789(A0_268783.layout, "content_text")
  L6_268789 = L6_268789.size
  local L7_268790 = A0_268783.layout.findWidget, A0_268783.layout, "content_text"
  L7_268790 = L7_268790(A0_268783.layout, "content_text")
  L7_268790 = L7_268790.textSize
  local L8_268791 = A0_268783.layout.findWidget, A0_268783.layout, "content_text"
  L8_268791 = L8_268791(A0_268783.layout, "content_text")
  L8_268791.size = L7_268790
  L8_268791 = L7_268790.height
  L8_268791 = L8_268791 - L6_268789.height
  local L9_268792, L10_268793 = A0_268783.layout.findWidget, A0_268783.layout, "life_period"
  L9_268792 = L9_268792(L10_268793, "life_period")
  L10_268793 = L9_268792.position
  L10_268793.top = L10_268793.top + L8_268791
  A0_268783.layout:findWidget("rewards").visible = L3_268786
  if L3_268786 then
    if A0_268783.text_params and A0_268783.text_params.chest_type and A0_268783.text_params.chest_type ~= "" then
      A0_268783.chest_drop_pos = L1_268753.get_childs((A0_268783.layout:findWidget("rewards_label")))[1] and {
        L1_268753.get_childs((A0_268783.layout:findWidget("rewards_label")))[1].absolutePosition.left,
        L1_268753.get_childs((A0_268783.layout:findWidget("rewards_label")))[1].absolutePosition.top
      } or nil
    end
  end
  L9_268792.position = L10_268793
  local L15_268798, L16_268799 = A0_268783.layout:findWidget("main_hex").size, math.max, A0_268783.layout:findWidget("main_hex").size.height + L8_268791, tonumber, A0_268783.layout.getUserString, A0_268783.layout, "MinHeight"
  local L17_268800 = A0_268783.layout:findWidget("main_hex").size.height + L8_268791
  L16_268799 = L16_268799(L17_268800, tonumber(A0_268783.layout:getUserString("MinHeight")))
  L15_268798.height = L16_268799
  L16_268799 = A0_268783.layout
  L17_268800 = L16_268799
  L16_268799 = L16_268799.findWidget
  L16_268799 = L16_268799(L17_268800, "main_hex")
  L16_268799.size = L15_268798
  L16_268799 = A0_268783.layout
  L17_268800 = L16_268799
  L16_268799 = L16_268799.findWidget
  L16_268799 = L16_268799(L17_268800, "default_bg")
  L16_268799.size = L15_268798
  L15_268798 = A0_268783.layout
  L15_268798 = L15_268798.height
  L16_268799 = A0_268783.border
  L16_268799 = L16_268799 * 2
  L15_268798 = L15_268798 + L16_268799
  A0_268783.height = L15_268798
  L16_268799 = A0_268783
  L15_268798 = A0_268783.update_content
  L15_268798(L16_268799)
end

L6_268758.setup = L7_268759
return L6_268758
