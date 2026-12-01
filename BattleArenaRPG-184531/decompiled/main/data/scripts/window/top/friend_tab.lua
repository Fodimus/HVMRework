local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.top.player_tab"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.player_info_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.social"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.friends_request"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "loader.version"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "friend"

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/top/friend_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2._time = 0
  A0_2._login = nil
  A0_2._login_fb = nil
  L2_2 = L3_1.get_active_additional_social
  L2_2 = L2_2()
  L3_2 = platform
  L3_2 = L3_2.os
  if L3_2 == "emscripten" then
    L3_2 = L3_1.is_connect_hidden
    L3_2 = L3_2()
    if L3_2 then
      L3_2 = L3_1.get_social
      L3_2 = L3_2()
      A0_2._social = L3_2
  end
  elseif L2_2 then
    A0_2._social = L2_2
    L3_2 = A0_2._social
    L3_2 = L3_2.is_empty
    if L3_2 then
      L3_2 = L3_1.get_social
      L3_2 = L3_2()
      A0_2._social = L3_2
    end
  end
  L3_2 = L3_1.drop_friends_cache
  L3_2()
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.configure_tabs = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2._time = 0
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "fb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = false
  L3_2 = platform
  L3_2 = L3_2.os
  if L3_2 == "emscripten" then
    L3_2 = A0_2._social
    if L3_2 then
      L3_2 = A0_2._social
      L3_2 = L3_2.show_invite_friends_ui
      if L3_2 then
        L3_2 = A0_2._social
        L3_2 = L3_2.prefix
        if L3_2 ~= "fb" then
          goto lbl_33
        end
      end
    end
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "hide invite and social ui"
    L3_2(L4_2)
    A0_2._social = nil
    L2_2 = true
    goto lbl_39
    ::lbl_33::
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "keep invite visible for"
    L5_2 = A0_2._social
    L5_2 = L5_2.name
    L3_2(L4_2, L5_2)
  end
  ::lbl_39::
  L3_2 = A0_2._social
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.configure_social_status
    L3_2(L4_2)
    L4_2 = L1_2
    L3_2 = L1_2.eventMouseButtonClick
    
    function L5_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_social_button_action
      L0_3(L1_3)
    end
    
    L3_2(L4_2, L5_2)
  else
    L1_2.visible = false
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "scores"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.is_connected
  L4_2 = L4_2()
  if L4_2 then
    L4_2 = L3_1.not_show_scores
    L4_2 = L4_2()
    L4_2 = not L4_2
  end
  if L4_2 then
    L3_2.visible = true
    L6_2 = L3_2
    L5_2 = L3_2.eventMouseButtonClick
    
    function L7_2()
      local L0_3, L1_3
      L0_3 = L3_1.show_scrores_ui
      L0_3()
    end
    
    L5_2(L6_2, L7_2)
  else
    L3_2.visible = false
  end
  if not L2_2 then
    L6_2 = A0_2
    L5_2 = A0_2.create_invite_cell
    L5_2(L6_2)
  end
end

L7_1.on_show = L8_1

function L8_1(A0_2, ...)
  local L1_2
end

L7_1.setup_header = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._invite_cell
  if L1_2 then
    return
  end
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "create_invite_cell"
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/top/invite_cell.layout"
  L6_2 = ""
  L7_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2.layout = L3_2
  A0_2._invite_cell = L2_2
  L2_2 = A0_2._invite_cell
  L2_2 = L2_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "player_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "_level"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = "?"
  L2_2 = A0_2._invite_cell
  L2_2 = L2_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "player_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = images
  L3_2 = L3_2.icons
  L3_2 = L3_2.invite_avatar
  L2_2.image = L3_2
  L2_2 = A0_2._invite_cell
  L2_2 = L2_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "invite"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonClick
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_invite_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = L1_2.contentMargins
  L3_2 = A0_2._invite_cell
  L3_2 = L3_2.layout
  L4_2 = {}
  L5_2 = A0_2._invite_cell
  L5_2 = L5_2.layout
  L5_2 = L5_2.position
  L5_2 = L5_2.left
  L6_2 = A0_2._invite_cell
  L6_2 = L6_2.layout
  L6_2 = L6_2.position
  L6_2 = L6_2.top
  L7_2 = L2_2.top
  L6_2 = L6_2 + L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.position = L4_2
  L3_2 = L2_2.top
  L4_2 = A0_2._invite_cell
  L4_2 = L4_2.layout
  L4_2 = L4_2.height
  L3_2 = L3_2 + L4_2
  L2_2.top = L3_2
  L1_2.contentMargins = L2_2
end

L7_1.create_invite_cell = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._social
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.configure_social_status
    L1_2(L2_2)
  end
  L1_2 = L3_1.is_connected
  L1_2 = L1_2()
  L1_2 = not L1_2
  L1_2 = not L1_2
  L2_2 = A0_2._social
  L2_2 = A0_2._social
  L2_2 = L2_2.is_connected
  L2_2 = L2_2()
  L2_2 = not L2_2
  L2_2 = L2_2 and L2_2
  L3_2 = A0_2._login
  if L3_2 == L1_2 then
    L3_2 = A0_2._login_fb
    if L3_2 == L2_2 then
      goto lbl_50
    end
  end
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "friend_tab: login changed:"
  L5_2 = L1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._social
  if L3_2 then
    L3_2 = A0_2._login_fb
    if L3_2 ~= L2_2 then
      L3_2 = A0_2._social
      L3_2 = L3_2.drop_friends_cache
      L3_2()
    end
  end
  L3_2 = A0_2._login
  if L3_2 ~= L1_2 then
    L3_2 = L3_1.drop_friends_cache
    L3_2()
  end
  A0_2._force_reload = true
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
  ::lbl_50::
end

L7_1.on_show_modal = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._social
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "fb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._social
  L2_2 = L2_2.is_connected
  L2_2 = L2_2()
  if not L2_2 then
    L2_2 = A0_2._social
    L2_2 = L2_2.is_hidden
    if not L2_2 then
      L2_2 = A0_2._social
      L2_2 = L2_2.dnt_show_login
      if not L2_2 then
        goto lbl_24
      end
    end
  end
  L1_2.visible = false
  goto lbl_46
  ::lbl_24::
  L1_2.visible = true
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "image"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = images
  L3_2 = L3_2.icons
  L4_2 = A0_2._social
  L4_2 = L4_2.icon
  L3_2 = L3_2[L4_2]
  L2_2.image = L3_2
  L2_2 = A0_2._social
  L2_2 = L2_2.get_connect_string
  if L2_2 then
    L2_2 = A0_2._social
    L3_2 = L2_2
    L2_2 = L2_2.get_connect_string
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  else
    L2_2 = TRSTR
    L2_2 = L2_2["social.connect"]
    L1_2.caption = L2_2
  end
  ::lbl_46::
end

L7_1.configure_social_status = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "on_social_button_action"
  L1_2(L2_2)
  L1_2 = A0_2._social
  L1_2 = L1_2.is_connected
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = A0_2._social
    L1_2 = L1_2.show_invite_friends_ui
    L1_2()
  else
    L1_2 = A0_2._social
    L1_2 = L1_2.show_login_ui
    L1_2()
  end
end

L7_1.on_social_button_action = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.fill_data = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L7_1.baseclass
  L4_2 = L4_2.fill_element_layout
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L7_1.fill_element_layout = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.load_and_show
  L3_2 = A1_2.uid
  L4_2 = {}
  L4_2.can_invite = true
  L2_2(L3_2, L4_2)
end

L7_1.on_element_click = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.setup_bottom_heroes
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_data_loaded = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L3_1.is_connected
  L2_2 = L2_2()
  L2_2 = not L2_2
  L2_2 = not L2_2
  A0_2._login = L2_2
  L2_2 = A0_2._social
  L2_2 = A0_2._social
  L2_2 = L2_2.is_connected
  L2_2 = L2_2()
  L2_2 = not L2_2
  L2_2 = L2_2 and L2_2
  A0_2._login_fb = L2_2
  L2_2 = A0_2.top_data
  if L2_2 then
    L2_2 = A0_2._force_reload
    if not L2_2 then
      goto lbl_71
    end
  end
  L2_2 = L5_1
  L3_2 = L3_1.get_social
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L3_2 = L3_1.get_active_additional_social
  L3_2 = L3_2()
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = L3_2.platform
  end
  L5_2 = L5_1
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  while true do
    L7_2 = L2_2
    L6_2 = L2_2.is_complete
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.is_complete
      L6_2 = L6_2(L7_2)
      if L6_2 then
        break
      end
    end
    L6_2 = A1_2
    L6_2 = L6_2()
    if L6_2 then
      L6_2 = false
      return L6_2
    end
    L6_2 = coroutine
    L6_2 = L6_2.yield
    L6_2()
    L7_2 = L2_2
    L6_2 = L2_2.update
    L6_2(L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.update
    L6_2(L7_2)
  end
  L7_2 = L2_2
  L6_2 = L2_2.result
  L6_2 = L6_2(L7_2)
  L2_2 = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.result
  L6_2 = L6_2(L7_2)
  L5_2 = L6_2
  L6_2 = L4_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.get_friends_top
  L8_2 = L2_2
  L9_2 = L5_2
  L10_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  A0_2.top_data = L6_2
  ::lbl_71::
  L2_2 = A0_2.top_data
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  A0_2._force_reload = false
  L2_2 = 0
  L3_2 = {}
  A0_2.elements = L3_2
  L3_2 = ipairs
  L4_2 = A0_2.top_data
  L4_2 = L4_2.top100
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L2_2 = L2_2 + 1
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.elements
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = A0_2.top_data
  L3_2 = L3_2.top_excerpt
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A0_2.top_data
    L4_2 = L4_2.top_excerpt
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L2_2 = L2_2 + 1
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.elements
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L3_2 = {}
  A0_2._avatar_loading = L3_2
  L3_2 = A0_2._social
  if L3_2 then
    L3_2 = A0_2._social
    L3_2 = L3_2.get_player
    L3_2 = L3_2()
  end
  A0_2.self_index = -1
  L4_2 = ipairs
  L5_2 = A0_2.elements
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._social
    if L9_2 then
      L9_2 = A0_2._social
      L9_2 = L9_2.prefix
      if not L9_2 then
        L9_2 = "fb"
      end
      L10_2 = "_id"
      L9_2 = L9_2 .. L10_2
      L10_2 = L8_2[L9_2]
      if L3_2 and L10_2 then
        L11_2 = A0_2._social
        if L11_2 then
          L11_2 = A0_2._social
          L11_2 = L11_2.get_avatar
          L12_2 = L10_2
          L11_2 = L11_2(L12_2)
        end
        L8_2._avatar_url = L11_2
        L11_2 = L8_2._avatar_url
        if L11_2 then
          L8_2.index = L7_2
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = A0_2._avatar_loading
          L13_2 = L8_2
          L11_2(L12_2, L13_2)
        end
      end
    end
    L9_2 = L8_2.uid
    L10_2 = L4_1.instance
    L10_2 = L10_2.user_id
    if L9_2 == L10_2 then
      A0_2.self_index = L7_2
      if L3_2 then
        L9_2 = L8_2._avatar_url
        if not L9_2 then
          L9_2 = A0_2._social
          if L9_2 then
            L9_2 = A0_2._social
            L9_2 = L9_2.get_avatar
            L10_2 = L3_2.id
            L9_2 = L9_2(L10_2)
          end
          L8_2._avatar_url = L9_2
          L9_2 = L8_2._avatar_url
          if L9_2 then
            L8_2.index = L7_2
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = A0_2._avatar_loading
            L11_2 = L8_2
            L9_2(L10_2, L11_2)
          end
        end
      end
    end
  end
  L4_2 = true
  return L4_2
end

L7_1.load_data = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 < 0 then
    A0_2._time = 1
  end
  L2_2 = A0_2._avatar_loading
  if not L2_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2._avatar_loading
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2._avatar_request
    if not L7_2 then
      L7_2 = L6_2._avatar_url
      if L7_2 then
        L7_2 = L6_2._avatar_url
        if L7_2 ~= "" then
          goto lbl_36
        end
      end
      L7_2 = table
      L7_2 = L7_2.remove
      L8_2 = A0_2._avatar_loading
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
      do break end
      ::lbl_36::
      L7_2 = application
      L7_2 = L7_2.network
      L8_2 = L7_2
      L7_2 = L7_2.GETImage
      L9_2 = L6_2._avatar_url
      L7_2 = L7_2(L8_2, L9_2)
      L6_2._avatar_request = L7_2
    else
      L7_2 = L6_2._avatar_request
      L7_2 = L7_2.Completed
      if L7_2 then
        L7_2 = L6_2._avatar_request
        L7_2 = L7_2.Image
        L6_2._avatar_image = L7_2
        L7_2 = L6_2._avatar_image
        if L7_2 then
          L7_2 = L6_2._avatar_image
          L6_2.a = L7_2
          L7_2 = log
          L7_2 = L7_2.debug
          L8_2 = "loaded avatar"
          L9_2 = L6_2._avatar_url
          L10_2 = L6_2.a
          L7_2(L8_2, L9_2, L10_2)
        else
          L7_2 = log
          L7_2 = L7_2.error
          L8_2 = "failed loading avatar"
          L9_2 = L6_2._avatar_url
          L10_2 = L6_2._avatar_request
          L10_2 = L10_2.StatusCode
          L11_2 = L6_2._avatar_request
          L11_2 = L11_2.ErrorText
          L7_2(L8_2, L9_2, L10_2, L11_2)
        end
        L8_2 = A0_2
        L7_2 = A0_2.update_element
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
        L7_2 = table
        L7_2 = L7_2.remove
        L8_2 = A0_2._avatar_loading
        L9_2 = L5_2
        L7_2(L8_2, L9_2)
        break
      end
    end
  end
end

L7_1.update = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "on_invite_click"
  L2_2(L3_2)
  L2_2 = platform
  L2_2 = L2_2.os
  if L2_2 == "emscripten" then
    L2_2 = L3_1.show_invite_friends_ui
    L2_2()
    return
  end
  L2_2 = require
  L3_2 = "client.invite"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "invite"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = false
  L3_2 = A0_2.window
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L2_2.share
    L1_3 = {}
    L1_3.landing = "/invite/friend"
    L2_3 = {}
    L2_3.cmd = "friend_invite"
    L3_3 = localization
    L3_3 = L3_3.language
    L2_3.language = L3_3
    L3_3 = {}
    L4_3 = L4_1.instance
    L4_3 = L4_3.user_id
    L3_3.uid = L4_3
    L4_3 = L4_1.instance
    L5_3 = L4_3
    L4_3 = L4_3.get_user_name
    L4_3 = L4_3(L5_3)
    L3_3.name = L4_3
    L4_3 = L4_1.instance
    L4_3 = L4_3.model
    L4_3 = L4_3.user
    L4_3 = L4_3.level
    L3_3.level = L4_3
    L2_3.sender = L3_3
    L1_3.data = L2_3
    L2_3 = L0_1.format
    L3_3 = {}
    L4_3 = TRSTR
    L4_3 = L4_3["social.invite_friends_message"]
    L5_3 = L4_1.instance
    L6_3 = L5_3
    L5_3 = L5_3.get_user_name
    L5_3 = L5_3(L6_3)
    L3_3.name = L5_3
    L3_3[1] = L4_3
    L2_3 = L2_3(L3_3)
    L1_3.text = L2_3
    L2_3 = A1_2.absoluteRect
    L1_3.src_rect = L2_3
    L0_3(L1_3)
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.hide
    L0_3(L1_3)
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "invite"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.enabled = true
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "window"
  L6_2 = {}
  L7_2 = "button_click"
  L6_2.k1 = "invite_friends"
  L6_2.k2 = "rating"
  L6_2[1] = L7_2
  L3_2(L4_2, L5_2, L6_2)
end

L7_1.on_invite_click = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.resize_tab = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.update_timer = L8_1
return L7_1
