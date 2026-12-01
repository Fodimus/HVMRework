local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.time"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.modal_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_info_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.season_battle.reward_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.campaign.chest_opening_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.string"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.notification_popup"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L3_1
L14_1 = L14_1(L15_1)
L14_1.name = "ta_leagues_modal"

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/titans_arena/leagues_window.layout"
  A0_2._time = 1
  L1_2 = {}
  A0_2._leagues_w = L1_2
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "titans_arena"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L3_2 = L2_2.end_at
  L3_2 = L3_2 - L1_2
  A0_2._season_timer = L3_2
  L3_2 = L14_1.baseclass
  L3_2 = L3_2.on_show
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = L8_1
  L4_2 = A0_2.root
  L5_2 = "titans_arena"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.reward_popup = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_map
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.scroll_to_current
  L3_2(L4_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "titans_arena"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.end_at
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 - L2_2
  A0_2._season_timer = L4_2
end

L14_1.on_show_modal = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "titans_arena"
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.end_at
  if not L5_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 - L3_2
  A0_2._season_timer = L5_2
end

L14_1.process_events = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "area"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "progress_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "progress_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.width
  L7_2 = L4_1.titans_arena_leagues
  L7_2 = L7_2.by_id
  L7_2 = L7_2[1]
  L8_2 = 0
  L9_2 = A0_2._leagues_w
  L9_2 = L9_2[1]
  L9_2 = L9_2.width
  L10_2 = A0_2._leagues_w
  L10_2 = #L10_2
  L11_2 = L10_2
  L12_2 = 1
  L13_2 = -1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = L4_1.titans_arena_leagues
    L15_2 = L15_2.by_id
    L16_2 = L14_2 - 1
    L15_2 = L15_2[L16_2]
    if L15_2 then
      L16_2 = L15_2.rating
      if L16_2 then
        goto lbl_35
      end
    end
    L16_2 = L7_2.rating
    ::lbl_35::
    L16_2 = L16_2 - 1
    if A1_2 >= L16_2 then
      L17_2 = A0_2._leagues_w
      L18_2 = L14_2 - 1
      L17_2 = L17_2[L18_2]
      if L17_2 then
        L8_2 = L17_2.left
      else
        L18_2 = math
        L18_2 = L18_2.min
        L19_2 = A1_2 - L16_2
        L19_2 = L19_2 * 0.1
        L20_2 = 50
        L18_2 = L18_2(L19_2, L20_2)
        L18_2 = L18_2 * 0.01
        if A2_2 and 0 < A2_2 and L18_2 == 0.5 then
          L18_2 = L18_2 + 0.1
        end
        L19_2 = 1 - L18_2
        L19_2 = L9_2 * L19_2
        L8_2 = L6_2 - L19_2
      end
    else
      L17_2 = L4_1.titans_arena_leagues
      L17_2 = L17_2.by_id
      L17_2 = L17_2[L14_2]
      L18_2 = L17_2.rating
      L18_2 = A1_2 - L18_2
      L19_2 = L17_2.rating
      L19_2 = L16_2 - L19_2
      L20_2 = L18_2 / L19_2
      L21_2 = L9_2 * L20_2
      L8_2 = L8_2 + L21_2
      break
    end
  end
  L11_2 = L8_2 * 100
  L11_2 = L11_2 / L6_2
  return L11_2
end

L14_1.calc_progress = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans_arena
  L2_2 = L4_1.titans_arena_leagues
  L2_2 = L2_2.by_id
  L3_2 = L4_1.titans_arena_leagues
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.id
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "area"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.scrollBegin
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2.notification_popup
    if L0_3 then
      L0_3 = A0_2.notification_popup
      L1_3 = L0_3
      L0_3 = L0_3.hide
      L0_3(L1_3)
    end
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "progress_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L1_2
  L6_2 = L1_2.get_current_league
  L6_2 = L6_2(L7_2)
  L7_2 = 2
  L8_2 = L2_2
  L9_2 = 1
  L10_2 = -1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = A0_2
    L12_2 = A0_2.create_league
    L14_2 = L4_2
    L15_2 = L7_2
    L16_2 = L4_1.titans_arena_leagues
    L16_2 = L16_2.by_id
    L16_2 = L16_2[L11_2]
    L17_2 = L6_2
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
    L13_2 = L7_2 + 2
    L14_2 = L12_2.width
    L7_2 = L13_2 + L14_2
    L13_2 = A0_2._leagues_w
    L13_2[L11_2] = L12_2
    L13_2 = L4_1.titans_arena_leagues
    L13_2 = L13_2.by_id
    L14_2 = L11_2 - 1
    L13_2 = L13_2[L14_2]
    if L13_2 then
      L14_2 = MyGUI
      L14_2 = L14_2.LayoutManager
      L14_2 = L14_2.getInstancePtr
      L14_2 = L14_2()
      L15_2 = L14_2
      L14_2 = L14_2.loadLayout
      L16_2 = "ui/titans_arena/progress_rating.layout"
      L17_2 = ""
      L18_2 = L5_2
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
      L14_2 = L14_2[1]
      L16_2 = L14_2
      L15_2 = L14_2.findWidget
      L17_2 = "lb"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = L12_1.int_to_string
      L17_2 = L13_2.rating
      L17_2 = L17_2 - 1
      L16_2 = L16_2(L17_2)
      L17_2 = " "
      L18_2 = TRSTR
      L18_2 = L18_2.icon_sword
      L16_2 = L16_2 .. L17_2 .. L18_2
      L15_2.caption = L16_2
      L15_2 = MyGUI
      L15_2 = L15_2.IntPoint
      L16_2 = L7_2 - 2
      L16_2 = L16_2 - 18
      L17_2 = 0
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.position = L15_2
      L15_2 = 1
      L16_2 = 2
      L17_2 = 1
      for L18_2 = L15_2, L16_2, L17_2 do
        if L18_2 == 1 then
          L19_2 = L7_2 - 6
          if L19_2 then
            goto lbl_89
          end
        end
        L19_2 = L7_2 - 1
        ::lbl_89::
        L21_2 = L5_2
        L20_2 = L5_2.createWidget
        L22_2 = "Widget"
        L23_2 = "nx_common_progress_delimiter"
        L24_2 = MyGUI
        L24_2 = L24_2.IntCoord
        L25_2 = L19_2
        L26_2 = 16
        L27_2 = 3
        L28_2 = 14
        L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
        L25_2 = MyGUI
        L25_2 = L25_2.Align
        L25_2 = L25_2()
        L26_2 = ""
        L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
      end
    end
  end
  L8_2 = L7_2 - 2
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = L8_2
  L11_2 = L4_2.height
  L9_2 = L9_2(L10_2, L11_2)
  L4_2.size = L9_2
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = L8_2
  L11_2 = L3_2.canvasSize
  L11_2 = L11_2.height
  L9_2 = L9_2(L10_2, L11_2)
  L3_2.canvasSize = L9_2
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = L8_2 - 2
  L11_2 = L5_2.height
  L9_2 = L9_2(L10_2, L11_2)
  L5_2.size = L9_2
  L10_2 = L1_2
  L9_2 = L1_2.get_season_max_rating
  L9_2 = L9_2(L10_2)
  L11_2 = L1_2
  L10_2 = L1_2.get_current_rating
  L10_2 = L10_2(L11_2)
  L11_2 = L6_1.setup_progress_overlay_widget
  L12_2 = {}
  L14_2 = L5_2
  L13_2 = L5_2.findWidget
  L15_2 = "progress_bg"
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.widget = L13_2
  L14_2 = A0_2
  L13_2 = A0_2.calc_progress
  L15_2 = L10_2
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.total_progress = L13_2
  L14_2 = A0_2
  L13_2 = A0_2.calc_progress
  L15_2 = L9_2
  L16_2 = L9_2 - L10_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L12_2.old_progress = L13_2
  L11_2(L12_2)
end

L14_1.fill_map = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = "league_"
  L6_2 = A3_2.id
  L5_2 = L5_2 .. L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = "ui/titans_arena/league.layout"
  L9_2 = ""
  L10_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = A2_2
  L9_2 = 0
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.position = L7_2
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/titans_arena/leagues/"
  L11_2 = L5_2
  L12_2 = ".nxi"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.image = L8_2
  L10_2 = L6_2
  L9_2 = L6_2.findWidget
  L11_2 = "name"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = TRSTR
  L11_2 = "league."
  L12_2 = A3_2.id
  L13_2 = ".name"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2 = L10_2[L11_2]
  L9_2.caption = L10_2
  L11_2 = A0_2
  L10_2 = A0_2.fill_league_rewards
  L12_2 = L6_2
  L13_2 = A3_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L6_2
  L10_2 = L6_2.findWidget
  L12_2 = "take"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L6_1.setup_button_click
  L12_2 = L10_2
  
  function L13_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.take_league_reward
    L3_3 = A0_3
    L4_3 = A3_2.id
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L11_2(L12_2, L13_2)
  L11_2 = L6_1.setup_button_click
  L12_2 = L7_2
  
  function L13_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = TRSTR
    L1_3 = L1_3["titans_arena_info.max_h_level"]
    L2_3 = " #9ccffb"
    L3_3 = A3_2.max_h_level
    L4_3 = [[

#ffffff]]
    L5_3 = TRSTR
    L5_3 = L5_3["titans_arena_info.equip_avail"]
    L1_3 = L1_3 .. L2_3 .. L3_3 .. L4_3 .. L5_3
    L2_3 = A3_2.equip_avail
    if L2_3 then
      L2_3 = L1_3
      L3_3 = ": #9ccffb"
      L4_3 = TRSTR
      L4_3 = L4_3["event_params.available"]
      L1_3 = L2_3 .. L3_3 .. L4_3
    else
      L2_3 = L1_3
      L3_3 = ": #9ccffb"
      L4_3 = TRSTR
      L4_3 = L4_3["event_params.not_available"]
      L1_3 = L2_3 .. L3_3 .. L4_3
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_popup
    L4_3 = A0_3
    L5_3 = L1_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L11_2(L12_2, L13_2)
  L12_2 = L6_2
  L11_2 = L6_2.findWidget
  L13_2 = "current"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A3_2.id
  L12_2 = L12_2 == A4_2
  L11_2.visible = L12_2
  L12_2 = L11_2.visible
  if L12_2 then
    L12_2 = 2
    if L12_2 then
      goto lbl_73
    end
  end
  L12_2 = 1
  ::lbl_73::
  L6_2.multistate = L12_2
  return L6_2
end

L14_1.create_league = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.titans_arena
  L4_2 = A2_2.rewards
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.destroyAllChilds
  L6_2(L7_2)
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L4_2.by_num_sorted
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = MyGUI
    L12_2 = L12_2.LayoutManager
    L12_2 = L12_2.getInstancePtr
    L12_2 = L12_2()
    L13_2 = L12_2
    L12_2 = L12_2.loadLayout
    L14_2 = "ui/treasure/reward_empty.layout"
    L15_2 = ""
    L16_2 = L5_2
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = L12_2[1]
    L13_2 = L5_1.prepear_reward_data
    L14_2 = L11_2
    L13_2 = L13_2(L14_2)
    L14_2 = L5_1.fill_event_reward
    L15_2 = L12_2
    L16_2 = L13_2
    L17_2 = {}
    L17_2.is_small = true
    L19_2 = L3_2
    L18_2 = L3_2.league_reward_is_taken
    L20_2 = A2_2.id
    L18_2 = L18_2(L19_2, L20_2)
    L17_2.disabled = L18_2
    L14_2, L15_2 = L14_2(L15_2, L16_2, L17_2)
    if L14_2 then
      L16_2 = L6_1.setup_button_click
      L17_2 = L12_2
      
      function L18_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.on_reward_click
        L3_3 = L15_2
        L4_3 = L13_2
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L16_2(L17_2, L18_2)
    end
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L6_2
    L18_2 = L12_2
    L16_2(L17_2, L18_2)
  end
  L7_2 = L6_1.center_widgets_in_container_h
  L8_2 = L5_2
  L9_2 = L6_2
  L10_2 = nil
  L11_2 = nil
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = L3_2
  L7_2 = L3_2.league_reward_is_available
  L9_2 = A2_2.id
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "take"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = L7_2
end

L14_1.fill_league_rewards = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L7_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2.reward_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.reward_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L14_1.on_reward_click = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._season_timer
  if L2_2 then
    L2_2 = A0_2._season_timer
    L2_2 = L2_2 - A1_2
    A0_2._season_timer = L2_2
    L2_2 = A0_2._season_timer
    if 0 < L2_2 then
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "timer"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = L0_1.format
      L4_2 = {}
      L5_2 = "#9ccffb"
      L6_2 = TRSTR
      L6_2 = L6_2["titans_arena.league.timer"]
      L5_2 = L5_2 .. L6_2
      L6_2 = "#ffffff"
      L7_2 = L2_1.timediff_tostring
      L8_2 = A0_2._season_timer
      L7_2 = L7_2(L8_2)
      L8_2 = "#9ccffb"
      L6_2 = L6_2 .. L7_2 .. L8_2
      L4_2.timer = L6_2
      L4_2[1] = L5_2
      L3_2 = L3_2(L4_2)
      L2_2.caption = L3_2
      return
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "timer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L3_2 = L3_2["tournament.finished"]
  L2_2.caption = L3_2
  A0_2._need_close = true
end

L14_1.update_timer = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2.is_lock
    if not L2_2 then
      A0_2._need_close = nil
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
      return
    end
  end
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 < L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L4_2 = 1
    L2_2(L3_2, L4_2)
  end
end

L14_1.update = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.titans_arena
  L6_2 = L4_2
  L5_2 = L4_2.league_reward_is_available
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    A1_2.visible = L5_2
    return
  end
  L6_2 = L9_1.titans_arena_take_reward
  L7_2 = {}
  L7_2.type = "league"
  L7_2.reward_id = A2_2
  L6_2 = L6_2(L7_2)
  L8_2 = L3_2
  L7_2 = L3_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = {}
    L9_2 = "titans_arena"
    L11_2 = L4_2
    L10_2 = L4_2.get_current_league
    L10_2 = L10_2(L11_2)
    L8_2.k1 = L10_2
    L8_2.k2 = A2_2
    L8_2[1] = L9_2
    L9_2 = L10_1.stat_rewards
    L10_2 = L6_2.rewards
    L11_2 = L8_2
    L12_2 = {}
    L12_2.mechanics = "titans_arena"
    L9_2(L10_2, L11_2, L12_2)
    L10_2 = A0_2
    L9_2 = A0_2.start_thread
    
    function L11_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
      L0_3 = L6_2.drop_titan_fragment_rnd
      if L0_3 then
        L0_3 = {}
        L0_3.scale = 0.3
        L1_3 = L3_2.model
        L1_3 = L1_3.user
        L2_3 = L1_3
        L1_3 = L1_3.get_chest_level
        L3_3 = L3_2
        L1_3 = L1_3(L2_3, L3_3)
        L0_3.league = L1_3
        L0_3.type = "titans_advanced"
        L1_3 = require
        L2_3 = "window.titans.chest_opening_modal"
        L1_3 = L1_3(L2_3)
        L2_3 = L1_3
        L3_3 = L0_3
        L4_3 = {}
        L5_3 = L6_2.drop_titan_fragment_rnd
        L4_3[1] = L5_3
        L5_3 = L7_2
        L2_3 = L2_3(L3_3, L4_3, L5_3)
        L4_3 = L2_3
        L3_3 = L2_3.show
        L3_3(L4_3)
        L4_3 = L2_3
        L3_3 = L2_3.wait_close
        L3_3(L4_3)
      end
      L0_3 = A0_2._leagues_w
      L1_3 = A2_2
      L0_3 = L0_3[L1_3]
      if L0_3 then
        L2_3 = L0_3
        L1_3 = L0_3.findWidget
        L3_3 = "rewards_container"
        L1_3 = L1_3(L2_3, L3_3)
        L2_3 = ipairs
        L3_3 = L6_2.chests
        L2_3, L3_3, L4_3 = L2_3(L3_3)
        for L5_3, L6_3 in L2_3, L3_3, L4_3 do
          L7_3 = L6_3.rewards
          L8_3 = L7_2
          L9_3 = L8_3
          L8_3 = L8_3.extract
          L10_3 = L7_3
          L8_3 = L8_3(L9_3, L10_3)
          L9_3 = {}
          L10_3 = L1_3.absolutePosition
          L10_3 = L10_3.left
          L11_3 = L1_3.width
          L11_3 = L11_3 / 2
          L10_3 = L10_3 + L11_3
          L11_3 = L1_3.absolutePosition
          L11_3 = L11_3.top
          L12_3 = L1_3.height
          L12_3 = L12_3 / 2
          L11_3 = L11_3 + L12_3
          L9_3[1] = L10_3
          L9_3[2] = L11_3
          L10_3 = L11_1
          L11_3 = {}
          L12_3 = L6_3.type
          L11_3.type = L12_3
          L12_3 = L6_3.level
          L11_3.league = L12_3
          L11_3.chest_pos = L9_3
          L11_3.scale = 0.3
          L12_3 = {}
          L13_3 = L7_3
          L12_3[1] = L13_3
          L13_3 = L8_3
          L10_3 = L10_3(L11_3, L12_3, L13_3)
          L12_3 = L10_3
          L11_3 = L10_3.show
          L11_3(L12_3)
          L12_3 = L10_3
          L11_3 = L10_3.wait_close
          L11_3(L12_3)
        end
        L2_3 = L6_1.drop_rewards
        L3_3 = L1_3
        L4_3 = L7_2
        L2_3(L3_3, L4_3)
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.fill_league_rewards
        L4_3 = L0_3
        L5_3 = L4_1.titans_arena_leagues
        L5_3 = L5_3.by_id
        L6_3 = A2_2
        L5_3 = L5_3[L6_3]
        L2_3(L3_3, L4_3, L5_3)
      end
    end
    
    L9_2(L10_2, L11_2)
  end
end

L14_1.take_league_reward = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "area"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.titans_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._leagues_w
  L4_2 = L4_2[L3_2]
  if L4_2 then
    L5_2 = L4_2.position
    L5_2 = L5_2.left
    L5_2 = L5_2 - 2
    L2_2.scroll = L5_2
  end
end

L14_1.scroll_to_current = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L13_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.gui
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = {}
    L5_2.resizable = true
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_popup = L15_1
return L14_1
