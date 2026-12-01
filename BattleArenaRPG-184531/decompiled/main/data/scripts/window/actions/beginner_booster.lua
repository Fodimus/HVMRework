local L0_195030, L13_195043 = require, "model.defs"
L0_195030 = L0_195030(L13_195043)
L13_195043 = require
local L13_195043, L2_195032 = L13_195043("utils.common"), "utils.common"
L2_195032 = require
local L2_195032, L3_195033 = L2_195032("ui.modal_base"), "ui.modal_base"
L3_195033 = require
local L3_195033, L4_195034 = L3_195033("client.context"), "client.context"
L4_195034 = require
local L4_195034, L5_195035 = L4_195034("ui.string"), "ui.string"
L5_195035 = require
local L5_195035, L6_195036 = L5_195035("client.utils"), "client.utils"
L6_195036 = require
local L6_195036, L7_195037 = L6_195036("utils.time"), "utils.time"
L7_195037 = require
local L7_195037, L8_195038 = L7_195037("client.iap"), "client.iap"
L8_195038 = require
local L8_195038, L9_195039 = L8_195038("ui.rewards_fill"), "ui.rewards_fill"
L9_195039 = require
local L9_195039, L10_195040 = L9_195039("ui.notification_popup"), "ui.notification_popup"
L10_195040 = require
L10_195040 = L10_195040("window.vip.vip_shop_modal")
local L11_195041 = L13_195043.class, L2_195032
local L11_195041, L12_195042 = L11_195041(L2_195032), L2_195032
L11_195041.name = "beginner_booster_wnd"
L12_195042 = {}
L12_195042.started = "started"
L12_195042.buy = "buy"
L12_195042.prolongate = "prolongate"

function L11_195041._init(A0_195044)
  L11_195041.baseclass._init(A0_195044)
  local L2_195045 = L11_195041.baseclass._init
  A0_195044.layout = "ui/actions/beginner_booster.layout"
  A0_195044._time = 0
end

function L11_195041.on_show(A0_195046)
  L11_195041.baseclass.on_show(A0_195046)
  local L4_195050 = L9_195039, MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/notification_popup.layout", ""
  local L5_195051 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/notification_popup.layout", "", A0_195046.root
  local L5_195051, L6_195052 = L5_195051(MyGUI.LayoutManager.getInstancePtr(), "ui/common/notification_popup.layout", "", A0_195046.root), MyGUI.LayoutManager.getInstancePtr()
  L5_195051 = L5_195051[1]
  L6_195052 = {}
  L6_195052.resizable = true
  L4_195050 = L4_195050(L5_195051, L6_195052)
  A0_195046.popup = L4_195050
  L5_195051 = A0_195046
  L4_195050 = A0_195046.update_state
  L4_195050(L5_195051)
end

function L11_195041.on_show_modal(A0_195053)
  L11_195041.baseclass.on_show_modal(A0_195053)
  A0_195053:update_state()
  local L2_195054 = A0_195053.update_state
end

function L11_195041.update_state(A0_195055)
  local L1_195056
  L1_195056 = L3_195033.instance
  local L2_195057 = L1_195056:server_time()
  local L3_195058, L4_195059 = A0_195055:get_model(), A0_195055
  L4_195059 = nil
  if L3_195058:is_active(L2_195057) then
    L4_195059 = L12_195042.started
  elseif L3_195058:bonus_is_active(L2_195057) then
    if L3_195058:is_prolongate() then
      L4_195059 = L12_195042.prolongate
      A0_195055._need_close = true
    else
      L4_195059 = L12_195042.buy
    end
  end
  if A0_195055.state ~= L4_195059 then
    local L5_195060, L6_195061 = A0_195055.root.findWidget, A0_195055.root, "base_info"
    L5_195060 = L5_195060(L6_195061, "base_info")
    L6_195061 = ""
    local L7_195062, L8_195063 = A0_195055.root.findWidget, A0_195055.root, "bonus_lb"
    L7_195062 = L7_195062(L8_195063, "bonus_lb")
    L7_195062.visible = true
    L8_195063 = ""
    A0_195055.root:findWidget("buy_bnt").visible = true
    local L9_195064 = A0_195055.root.findWidget, A0_195055.root, "vip_points_tb"
    L9_195064 = L9_195064(A0_195055.root, "vip_points_tb")
    L9_195064.visible = true
    L9_195064 = {}
    if L4_195059 == L12_195042.started then
      A0_195055.donate_def = L0_195030.beginner_booster.by_id[1].donate
      L9_195064 = L0_195030.beginner_booster.by_id[1].rewards
      L6_195061 = L1_195031.format({
        TRSTR["beginner_booster.started_info"],
        days = "#ffb11b" .. L0_195030.beginner_booster.by_id[1].length / 86400 .. "#ffffff"
      })
      L8_195063 = TRSTR["beginner_booster.bonus_buy"]
    elseif L4_195059 == L12_195042.buy then
      A0_195055.donate_def = L0_195030.beginner_booster.by_id[2].donate
      L9_195064 = L0_195030.beginner_booster.by_id[2].rewards
      local L16_195071 = L0_195030.beginner_booster.by_id[2], L0_195030.beginner_booster.by_id[2].length / 86400, L1_195031.format, {
        TRSTR["beginner_booster.buy_info"],
        days = "#ffb11b" .. L0_195030.beginner_booster.by_id[2].length / 86400 .. "#ffffff"
      }, TRSTR["beginner_booster.buy_info"], "#ffb11b", L0_195030.beginner_booster.by_id[2].length / 86400, "#ffffff"
      local L17_195072 = L0_195030.beginner_booster.by_id[2].length / 86400, L1_195031.format, {
        TRSTR["beginner_booster.buy_info"],
        days = "#ffb11b" .. L0_195030.beginner_booster.by_id[2].length / 86400 .. "#ffffff"
      }, TRSTR["beginner_booster.buy_info"], "#ffb11b" .. L0_195030.beginner_booster.by_id[2].length / 86400 .. "#ffffff"
      repeat
        L6_195061 = L1_195031.format({
          TRSTR["beginner_booster.buy_info"],
          days = "#ffb11b" .. L0_195030.beginner_booster.by_id[2].length / 86400 .. "#ffffff"
        })
        L8_195063 = TRSTR["beginner_booster.bonus_prolongate"]
        do break end -- pseudo-goto
        L16_195071 = L12_195042.prolongate
        if L4_195059 == L16_195071 then
          L16_195071 = L0_195030.beginner_booster
          L16_195071 = L16_195071.by_id
          L16_195071 = L16_195071[1]
          L9_195064 = L16_195071.rewards
          L17_195072 = TRSTR
          L6_195061 = L17_195072["beginner_booster.all_buy"]
          L17_195072 = A0_195055.root
          L17_195072 = L17_195072.findWidget
          L17_195072 = L17_195072(L17_195072, "buy_bnt")
          L17_195072.visible = false
          L17_195072 = A0_195055.root
          L17_195072 = L17_195072.findWidget
          L17_195072 = L17_195072(L17_195072, "vip_points_tb")
          L17_195072.visible = false
          L7_195062.visible = false
        end
      until true
    end
    L5_195060.caption = L6_195061
    L7_195062.caption = L8_195063
    L17_195072 = A0_195055
    L16_195071 = A0_195055.setup_button
    L16_195071(L17_195072)
    L16_195071 = A0_195055.root
    L17_195072 = L16_195071
    L16_195071 = L16_195071.findWidget
    L16_195071 = L16_195071(L17_195072, "mail_rewards")
    L17_195072 = L16_195071.destroyAllChilds
    L17_195072(L16_195071)
    L17_195072 = L8_195038.fill_mixed
    local L15_195070 = L16_195071
    L17_195072(L15_195070, L9_195064, {
      scale = 1.3,
      x = 0,
      y = 3,
      step = 50,
      popup = A0_195055.popup
    })
    L15_195070 = A0_195055
    L17_195072 = A0_195055.set_exp_bonus
    L17_195072(L15_195070)
    L15_195070 = A0_195055
    L17_195072 = A0_195055.set_skillpoint_bonus
    L17_195072(L15_195070)
  end
  A0_195055.state = L4_195059
end

function L11_195041.get_model(A0_195073)
  local L1_195074
  L1_195074 = L3_195033.instance
  L1_195074 = L1_195074.model
  L1_195074 = L1_195074.actions
  L1_195074 = L1_195074.beginner_booster
  return L1_195074
end

function L11_195041.setup_button(A0_195075)
  if not A0_195075.donate_def then
    return
  end
  local L1_195076 = L7_195037.get_localized_price, L7_195037, A0_195075.donate_def
  L1_195076 = L1_195076(L7_195037, A0_195075.donate_def)
  A0_195075.root:findWidget("buy_bnt"):findSkinWidget("purchase_bnt_lb").caption = L1_195076
  local L2_195077, L3_195078 = A0_195075.root.findWidget, A0_195075.root, "vip_points_tb"
  L2_195077 = L2_195077(L3_195078, "vip_points_tb")
  L3_195078 = L1_195031.format
  local L5_195080 = {L7_195082}, TRSTR["vip_shop.base_gems_format"], L4_195034.int_to_string
  local L7_195082 = TRSTR["vip_shop.base_gems_format"], L4_195034.int_to_string(A0_195075.donate_def.vip_points or A0_195075.donate_def.gems)
  L5_195080.points = L4_195034.int_to_string(A0_195075.donate_def.vip_points or A0_195075.donate_def.gems)
  L3_195078 = L3_195078(L5_195080)
  L2_195077.caption = L3_195078
end

function L11_195041.set_exp_bonus(A0_195083)
  local L1_195084 = A0_195083.root.findWidget, A0_195083.root, "bonus_exp"
  L1_195084 = L1_195084(A0_195083.root, "bonus_exp")
  local L2_195085 = L1_195084.findWidget, L1_195084, "icon"
  L2_195085 = L2_195085(L1_195084, "icon")
  local L3_195086, L4_195087 = application.resources.GetDelayedImage, application.resources, "gamedata/art/actions/big_exp_icon.nxi"
  local L3_195086, L5_195088 = L3_195086(L4_195087, "gamedata/art/actions/big_exp_icon.nxi"), "gamedata/art/actions/big_exp_icon.nxi"
  L2_195085.image = L3_195086
end

function L11_195041.set_skillpoint_bonus(A0_195089)
  local L1_195090 = A0_195089.root.findWidget, A0_195089.root, "bonus_skillpoints"
  L1_195090 = L1_195090(A0_195089.root, "bonus_skillpoints")
  local L2_195091, L3_195092 = L1_195090.findWidget, L1_195090, "icon"
  L2_195091 = L2_195091(L3_195092, "icon")
  L2_195091.is_stone = false
  L2_195091.frame_color = "#969696"
  L3_195092 = L5_195035.get_ressources_image
  local L3_195092, L4_195093 = L3_195092("skillpoints"), "skillpoints"
  L2_195091.image = L3_195092
end

function L11_195041.update_timer(A0_195094)
  local L1_195095
  L1_195095 = L3_195033.instance
  local L2_195096 = L1_195095:server_time()
  local L3_195097 = A0_195094:get_model()
  local L4_195098 = L3_195097.get_info, L3_195097, L2_195096
  L4_195098 = L4_195098(L3_195097, L2_195096)
  if not L4_195098.active then
    A0_195094._need_close = true
    return
  end
  local L5_195099, L6_195100 = A0_195094.root.findWidget, A0_195094.root, "timer"
  local L5_195099, L7_195101 = L5_195099(L6_195100, "timer"), "timer"
  L6_195100 = L4_195098.end_at
  L6_195100 = L6_195100 - L2_195096
  if L6_195100 < 0 then
    L6_195100 = 0
    A0_195094._need_close = true
  end
  L7_195101 = L1_195031.format
  local L9_195103 = {L11_195105}, TRSTR["beginner_booster.timer.caption"], L6_195036.timediff_tostring
  local L11_195105 = TRSTR["beginner_booster.timer.caption"], L6_195036.timediff_tostring(L6_195100)
  L9_195103.timer = L6_195036.timediff_tostring(L6_195100)
  L7_195101 = L7_195101(L9_195103)
  L5_195099.caption = L7_195101
end

function L11_195041.update(A0_195106, A1_195107)
  L11_195041.baseclass.update(A0_195106, A1_195107)
  local L4_195109 = L11_195041.baseclass.update
  L4_195109 = A0_195106._time
  L4_195109 = L4_195109 - A1_195107
  A0_195106._time = L4_195109
  L4_195109 = A0_195106._time
  if L4_195109 <= 0 then
    L4_195109 = A0_195106._time
    L4_195109 = L4_195109 + 1
    A0_195106._time = L4_195109
    L4_195109 = A0_195106.update_timer
    L4_195109(A0_195106)
  end
  L4_195109 = A0_195106._need_close
  if L4_195109 then
    L4_195109 = A0_195106._lock
    if not L4_195109 then
      L4_195109 = A0_195106.close
      L4_195109(A0_195106)
    end
  end
end

function L11_195041.on_buy_bnt_MouseButtonClick(A0_195110)
  local L3_195113 = A0_195110.donate_def
  if not A0_195110.donate_def then
    return
  end
  L3_195113 = A0_195110.start_thread
  local L2_195112 = A0_195110, function()
    A0_195110._lock_close = true
    local L2_195114 = L10_195040.purchas_item_select, A0_195110.donate_def, A0_195110, nil
    local L3_195115 = A0_195110.donate_def, A0_195110, nil, true
    local L2_195114, L4_195116 = L2_195114(L3_195115, A0_195110, nil, true), A0_195110
    if L2_195114 then
      A0_195110.donate_def = nil
      L2_195114 = A0_195110
      L3_195115 = L2_195114
      L2_195114 = L2_195114.update_state
      L2_195114(L3_195115)
    end
    A0_195110._lock_close = false
  end
  L3_195113(L2_195112, function()
    A0_195110._lock_close = true
    local L2_195114 = L10_195040.purchas_item_select, A0_195110.donate_def, A0_195110, nil
    local L3_195115 = A0_195110.donate_def, A0_195110, nil, true
    local L2_195114, L4_195116 = L2_195114(L3_195115, A0_195110, nil, true), A0_195110
    if L2_195114 then
      A0_195110.donate_def = nil
      L2_195114 = A0_195110
      L3_195115 = L2_195114
      L2_195114 = L2_195114.update_state
      L2_195114(L3_195115)
    end
    A0_195110._lock_close = false
  end)
end

function L11_195041.on_close(A0_195117, ...)
  local L1_195118, L2_195119, L3_195120
  L1_195118 = L11_195041.baseclass
  L1_195118 = L1_195118.on_close
  L2_195119 = A0_195117
  L3_195120 = ...
  L1_195118(L2_195119, L3_195120)
end

function L11_195041.on_close_MouseButtonClick(A0_195121)
  A0_195121:close()
end

return L11_195041
