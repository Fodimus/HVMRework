local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.glow_star"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.mr_stat"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.season_battle.reward_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.commands"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.notification_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.money_get"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "platform.social"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.anim.icon"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "utils.animation"
L17_1 = L17_1(L18_1)
L18_1 = L1_1.class
L19_1 = L2_1
L18_1 = L18_1(L19_1)
L18_1.name = "team_level_up"
L18_1.show_sound = "level_up"
L18_1.parent_visible = true
L18_1.video_ad_tag = "level_up"

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/alerts/team_level_up.layout"
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.team
  L1_2 = L1_2.level
  A0_2.prev_level = L1_2
  L1_2 = A0_2.prev_level
  L1_2 = L1_2 + 1
  A0_2.new_level = L1_2
  A0_2._time = 0
  A0_2._energy_lable = nil
  A0_2._energy_reward_layout = nil
end

L18_1._init = L19_1
L19_1 = {}
L19_1.market = "OPENED_M"
L19_1.pvp = "OPENED_F"
L19_1.island_items = "OPENED_Pl"
L19_1.island_guardian = "OPENED_Pl"
L19_1.enhance = "OPENED_M"
L19_1.island_resources = "OPENED_F"
L19_1.spaceport = "OPENED_M"
L19_1.guild = "OPENED_M"
L19_1.tower = "OPENED_F"
L19_1.relic = "OPENED_F"
L19_1.islands = "OPENED_Pl"
L19_1.tournament = "OPENED_F"
L19_1.dungeon = "OPENED_F"
L19_1.assignments = "OPENED_F"
L19_1.bastion = "OPENED_F"
L19_1.titans = "OPENED_F"

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = ""
  if A2_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["alert.max_energy"]
    if L4_2 then
      goto lbl_10
    end
  end
  L4_2 = TRSTR
  L4_2 = L4_2["settings.max_unit_level"]
  ::lbl_10::
  if A2_2 then
    L5_2 = TRSTR
    L5_2 = L5_2.icon_energy
    if L5_2 then
      goto lbl_17
    end
  end
  L5_2 = ""
  ::lbl_17::
  L6_2 = L4_2
  L7_2 = " "
  L8_2 = L7_1.int_to_string
  L9_2 = A0_2
  L8_2 = L8_2(L9_2)
  L9_2 = L5_2
  L3_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
  L6_2 = A1_2 - A0_2
  if 0 < L6_2 then
    L6_2 = L3_2
    L7_2 = TRSTR
    L7_2 = L7_2.icon_arrow_right
    L8_2 = "#24D540"
    L9_2 = L7_1.int_to_string
    L10_2 = A1_2
    L9_2 = L9_2(L10_2)
    L10_2 = "#ffffff"
    L11_2 = L5_2
    L3_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
  end
  return L3_2
end

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = A0_2.prev_level
  if L2_2 < 10 then
    L2_2 = A0_2.new_level
    if 10 <= L2_2 then
      L2_2 = L9_1
      L3_2 = L2_2
      L2_2 = L2_2.stat_guild_achieved
      L2_2(L3_2)
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "new_level_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.new_level
  L2_2.caption = L3_2
  L2_2 = L0_1.team_levels
  L2_2 = L2_2.by_level
  L3_2 = A0_2.prev_level
  L2_2 = L2_2[L3_2]
  L3_2 = L0_1.team_levels
  L3_2 = L3_2.by_level
  L4_2 = A0_2.new_level
  L3_2 = L3_2[L4_2]
  L4_2 = L2_2.max_energy
  L5_2 = L3_2.max_energy
  L6_2 = L2_2.max_hero_level
  L7_2 = L3_2.max_hero_level
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "max_energy"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L20_1
  L10_2 = L4_2
  L11_2 = L5_2
  L12_2 = true
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L8_2.caption = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "max_hero"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L20_1
  L10_2 = L6_2
  L11_2 = L7_2
  L12_2 = false
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L8_2.caption = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "rewards_back"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = application
  L9_2 = L9_2.resources
  L10_2 = L9_2
  L9_2 = L9_2.GetDelayedImage
  L11_2 = "gamedata/art/bingo_titans/back_shadow.nxi"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.image = L9_2
  L8_2 = L15_1.platform
  if L8_2 == "web" then
    L8_2 = L1_2.model
    L8_2 = L8_2.actions
    L8_2 = L8_2.login_quest
    L9_2 = L8_2
    L8_2 = L8_2.is_active
    L11_2 = L1_2
    L10_2 = L1_2.server_time
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2 = L10_2(L11_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
    L10_2 = L1_2
    L9_2 = L1_2.is_user_registered_on_portal
    L9_2 = L9_2(L10_2)
    if not L9_2 or L8_2 then
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "login"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = true
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "login_text"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = true
      L9_2 = L16_1.pulse_widget
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "login_pulse"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = nil
      L12_2 = 1.1
      L13_2 = 2
      L9_2(L10_2, L11_2, L12_2, L13_2)
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "login_animation"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L17_1.load_skeleton_animation
      L11_2 = {}
      L11_2.scale = 0.06666666666666667
      L11_2.skelet = "/images/animations/green_glow.nxa"
      L11_2.shared = true
      L10_2 = L10_2(L11_2)
      L11_2 = Sandbox
      L11_2 = L11_2.Container
      L11_2 = L11_2()
      L13_2 = L11_2
      L12_2 = L11_2.GetTransformModificator
      L12_2 = L12_2(L13_2)
      L13_2 = Sandbox
      L13_2 = L13_2.Vector2f
      L14_2 = L9_2.width
      L14_2 = L14_2 * 0.5
      L15_2 = L9_2.height
      L15_2 = L15_2 * 0.5
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.Translate = L13_2
      L12_2 = A0_2.thread
      L13_2 = L12_2
      L12_2 = L12_2.AddThread
      L14_2 = L10_2.controller
      L12_2(L13_2, L14_2)
      L12_2 = L10_2.controller
      L13_2 = L12_2
      L12_2 = L12_2.StartAnimation
      L14_2 = "Start"
      L15_2 = 0
      L12_2(L13_2, L14_2, L15_2)
      L9_2.object = L11_2
      L13_2 = L11_2
      L12_2 = L11_2.AddObject
      L14_2 = L10_2.container
      L12_2(L13_2, L14_2)
      if L8_2 then
        L12_2 = A0_2.root
        L13_2 = L12_2
        L12_2 = L12_2.findWidget
        L14_2 = "login_text"
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = TRSTR
        L13_2 = L13_2["level_up.login"]
        L12_2.caption = L13_2
      end
    end
  end
  L8_2 = L11_1
  L9_2 = A0_2.root
  L10_2 = "team_level_up"
  L8_2 = L8_2(L9_2, L10_2)
  A0_2.sb_popup = L8_2
  L8_2 = {}
  L9_2 = A0_2.prev_level
  L9_2 = L9_2 + 1
  L10_2 = A0_2.new_level
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L0_1.team_levels
    L13_2 = L13_2.by_level
    L13_2 = L13_2[L12_2]
    L14_2 = L13_2.unlocks
    if L14_2 then
      L14_2 = ipairs
      L15_2 = L13_2.unlocks
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      for L17_2, L18_2 in L14_2, L15_2, L16_2 do
        if L18_2 == "chapter" then
          L19_2 = L1_2.model
          L19_2 = L19_2.stages
          L20_2 = 0
          L21_2 = ipairs
          L22_2 = L0_1.chapters
          L22_2 = L22_2.by_id_sorted
          L21_2, L22_2, L23_2 = L21_2(L22_2)
          for L24_2, L25_2 in L21_2, L22_2, L23_2 do
            L26_2 = L25_2.levels
            L26_2 = L26_2[1]
            L27_2 = L26_2.unlock_level
            if L27_2 == L12_2 then
              L27_2 = L26_2.required_stage
              if L27_2 then
                L27_2 = L26_2.required_stage
                if L27_2 ~= 0 then
                  L27_2 = L26_2.required_stage
                  L27_2 = L19_2[L27_2]
                  L28_2 = L27_2
                  L27_2 = L27_2.is_completed
                  L27_2 = L27_2(L28_2)
                  if not L27_2 then
                    goto lbl_208
                  end
                end
              end
              L20_2 = L25_2.id
              L27_2 = table
              L27_2 = L27_2.insert
              L28_2 = L8_2
              L29_2 = {}
              L30_2 = L12_2 * 100
              L30_2 = L30_2 + L20_2
              L29_2.p = L30_2
              L30_2 = L1_1.format
              L31_2 = {}
              L32_2 = TRSTR
              L32_2 = L32_2["chapter.chapter_num_format"]
              L31_2.num = L20_2
              L31_2[1] = L32_2
              L30_2 = L30_2(L31_2)
              L29_2.t = L30_2
              L27_2(L28_2, L29_2)
            end
            ::lbl_208::
          end
        else
          L19_2 = L19_1[L18_2]
          if L19_2 then
            L20_2 = table
            L20_2 = L20_2.insert
            L21_2 = L8_2
            L22_2 = {}
            L23_2 = 1000000 + L12_2
            L22_2.p = L23_2
            L23_2 = TRSTR
            L24_2 = tostring
            L25_2 = "mechanics."
            L26_2 = L18_2
            L25_2 = L25_2 .. L26_2
            L24_2 = L24_2(L25_2)
            L23_2 = L23_2[L24_2]
            L22_2.t = L23_2
            L20_2(L21_2, L22_2)
          end
        end
      end
    end
  end
  L9_2 = L1_2.model
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.get_team_level_rewards
  L11_2 = L1_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.rewards_path
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  L9_2 = L10_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "container"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = {}
  L12_2 = ipairs
  L13_2 = L9_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = MyGUI
    L17_2 = L17_2.LayoutManager
    L17_2 = L17_2.getInstancePtr
    L17_2 = L17_2()
    L18_2 = L17_2
    L17_2 = L17_2.loadLayout
    L19_2 = "ui/treasure/reward_empty.layout"
    L20_2 = ""
    L21_2 = L10_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L17_2 = L17_2[1]
    L18_2 = MyGUI
    L18_2 = L18_2.IntSize
    L19_2 = 40
    L20_2 = 40
    L18_2 = L18_2(L19_2, L20_2)
    L17_2.size = L18_2
    L18_2 = MyGUI
    L18_2 = L18_2.IntPoint
    L19_2 = 0
    L20_2 = 2
    L18_2 = L18_2(L19_2, L20_2)
    L17_2.position = L18_2
    L18_2 = L10_1.prepear_reward_data
    L19_2 = L16_2
    L18_2 = L18_2(L19_2)
    L19_2 = L10_1.fill_event_reward
    L20_2 = L17_2
    L21_2 = L18_2
    L22_2 = {}
    L22_2.is_small = true
    L19_2, L20_2 = L19_2(L20_2, L21_2, L22_2)
    if L19_2 then
      L21_2 = L8_1.setup_button_click
      L22_2 = L17_2
      
      function L23_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_reward_popup
        L2_3 = L16_2
        L3_3 = L17_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L21_2(L22_2, L23_2)
      L21_2 = table
      L21_2 = L21_2.insert
      L22_2 = L11_2
      L23_2 = L17_2
      L21_2(L22_2, L23_2)
      L21_2 = L16_2.type
      L22_2 = L5_1.reward_type
      L22_2 = L22_2.energy
      if L21_2 == L22_2 then
        L22_2 = L19_2
        L21_2 = L19_2.findWidget
        L23_2 = "x_value"
        L21_2 = L21_2(L22_2, L23_2)
        A0_2._energy_lable = L21_2
        A0_2._energy_item_layout = L20_2
        A0_2._energy_reward_layout = L17_2
      end
    end
  end
  L12_2 = L8_1.center_widgets_in_container_h
  L13_2 = L10_2
  L14_2 = L11_2
  L15_2 = nil
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = next
  L13_2 = L8_2
  L12_2 = L12_2(L13_2)
  if L12_2 then
    L12_2 = table
    L12_2 = L12_2.sort
    L13_2 = L8_2
    
    function L14_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.p
      L3_3 = A1_3.p
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L12_2(L13_2, L14_2)
    L12_2 = {}
    L13_2 = ipairs
    L14_2 = L8_2
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L12_2
      L20_2 = L17_2.t
      L18_2(L19_2, L20_2)
    end
    L13_2 = A0_2.root
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "available"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = TRSTR
    L14_2 = L14_2["alert.new_available"]
    L15_2 = " #0fe7ff"
    L16_2 = table
    L16_2 = L16_2.concat
    L17_2 = L12_2
    L18_2 = ", "
    L16_2 = L16_2(L17_2, L18_2)
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2.caption = L14_2
  else
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "available"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = false
  end
  L13_2 = A0_2
  L12_2 = A0_2.setup_video
  L12_2(L13_2)
  L13_2 = A0_2
  L12_2 = A0_2.center_root
  L12_2(L13_2)
  L13_2 = A0_2
  L12_2 = A0_2.prepare_star
  L12_2(L13_2)
end

L18_1.on_show = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.star_data
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 <= L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L2_2 = A0_2._need_check_video_available
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_video_state
      L2_2(L3_2)
    end
  end
end

L18_1.update = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = L6_1
  L3_2 = {}
  L4_2 = A0_2.thread
  L3_2.thread = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_effects_scene
  L4_2 = L4_2(L5_2)
  L3_2.scene = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.star = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "star_rect"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.absoluteRect
  L1_2.rect = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = math
    L1_3 = L1_3.random
    L1_3 = L1_3()
    L2_3 = math
    L2_3 = L2_3.random
    L2_3 = L2_3()
    L3_3 = {}
    L4_3 = A0_3.rect
    L4_3 = L4_3.left
    L5_3 = A0_3.rect
    L5_3 = L5_3.width
    L5_3 = L1_3 * L5_3
    L4_3 = L4_3 + L5_3
    L5_3 = A0_3.rect
    L5_3 = L5_3.top
    L6_3 = A0_3.rect
    L6_3 = L6_3.height
    L6_3 = L2_3 * L6_3
    L5_3 = L5_3 + L6_3
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    return L3_3
  end
  
  L1_2.get_new_pos = L2_2
  
  function L2_2(A0_3)
    local L1_3
    L1_3 = math
    L1_3 = L1_3.random
    L1_3 = L1_3()
    L1_3 = 1.8 * L1_3
    L1_3 = 1.4 + L1_3
    return L1_3
  end
  
  L1_2.get_new_time = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3.lost_time
    L2_3 = L2_3 - A1_3
    A0_3.lost_time = L2_3
    L2_3 = A0_3.lost_time
    if 0 < L2_3 then
      return
    end
    L3_3 = A0_3
    L2_3 = A0_3.get_new_time
    L2_3 = L2_3(L3_3)
    A0_3.lost_time = L2_3
    L2_3 = A0_3.star
    L3_3 = L2_3
    L2_3 = L2_3.move
    L5_3 = A0_3
    L4_3 = A0_3.get_new_pos
    L4_3, L5_3 = L4_3(L5_3)
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L1_2.update = L2_2
  L3_2 = L1_2
  L2_2 = L1_2.get_new_time
  L2_2 = L2_2(L3_2)
  L1_2.lost_time = L2_2
  L2_2 = L1_2.star
  L3_2 = L2_2
  L2_2 = L2_2.start
  L5_2 = L1_2
  L4_2 = L1_2.get_new_pos
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
  A0_2.star_data = L1_2
end

L18_1.prepare_star = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L12_1.team_level_up
  L2_2 = {}
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L4_1.stat_rewards
    L4_2 = L1_2.rewards
    L5_2 = {}
    L6_2 = "team_level_up"
    L5_2[1] = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = L8_1.drop_rewards
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "container"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = L4_1.stat_state
    L4_2 = "level_up"
    L3_2(L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.free
    L3_2(L4_2)
  end
  L3_2 = A0_2.scene
  if L3_2 then
    L3_2 = A0_2.scene
    L4_2 = L3_2
    L3_2 = L3_2.on_spent_resource
    L5_2 = "exp"
    L3_2(L4_2, L5_2)
  end
  L3_2 = L15_1.level_up
  if L3_2 then
    L3_2 = L15_1.level_up
    L4_2 = A0_2.new_level
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L18_1.on_window_accept_pressed = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L4_2 = A1_2.type
  L3_2.reward_type = L4_2
  L4_2 = A1_2.type
  L5_2 = L5_1.extra_reward_type
  L5_2 = L5_2.none
  L4_2 = L4_2 ~= L5_2 and L4_2
  L3_2.amount = L4_2
  L4_2 = A1_2.tag
  L3_2.chest_type = L4_2
  L4_2 = A1_2.tag
  L3_2.chest = L4_2
  L4_2 = A1_2.tag
  L3_2.reward_tag = L4_2
  L4_2 = A1_2.id
  L3_2.reward_id = L4_2
  L4_2 = A1_2.amount
  L3_2.reward_amount = L4_2
  L4_2 = A1_2.variants
  L3_2.reward_variants = L4_2
  L4_2 = A0_2.sb_popup
  L5_2 = L4_2
  L4_2 = L4_2.update_info
  L6_2 = L11_1.get_reward_info
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = L10_1.get_popup_reward_info
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
  end
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.sb_popup
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L18_1.show_reward_popup = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_accept_pressed
  L1_2(L2_2)
end

L18_1.on_accept_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.do_login
  L1_2(L2_2)
end

L18_1.on_login_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.do_login
  L1_2(L2_2)
end

L18_1.on_login_text_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L15_1.platform
  if L2_2 == "web" then
    L3_2 = L1_2
    L2_2 = L1_2.is_user_registered_on_portal
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = L15_1.login
      L3_2 = true
      L2_2(L3_2)
    else
      L2_2 = L1_2.model
      L2_2 = L2_2.actions
      L2_2 = L2_2.login_quest
      L3_2 = L2_2
      L2_2 = L2_2.is_active
      L5_2 = L1_2
      L4_2 = L1_2.server_time
      L4_2, L5_2 = L4_2(L5_2)
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      if L2_2 then
        L2_2 = require
        L3_2 = "window.actions.login_quest.login_quest_modal"
        L2_2 = L2_2(L3_2)
        L2_2 = L2_2()
        L4_2 = L2_2
        L3_2 = L2_2.show
        L3_2(L4_2)
      end
    end
  end
end

L18_1.do_login = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.video_ad
  L3_2 = A0_2.video_ad_tag
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.count
  if 0 < L3_2 then
    L3_2 = L0_1.team_levels
    L3_2 = L3_2.by_level
    L4_2 = A0_2.new_level
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L4_2 = L3_2.video_energy
      if L4_2 then
        goto lbl_19
      end
    end
    L4_2 = 0
    ::lbl_19::
    return L4_2
  end
  L3_2 = 0
  return L3_2
end

L18_1.get_bonus_energy = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.video_ad
  L3_2 = A0_2.video_ad_tag
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.count
  if 0 < L3_2 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = L0_1.team_levels
  L3_2 = L3_2.by_level
  L4_2 = A0_2.new_level
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = L3_2.video_energy
    if L4_2 then
      goto lbl_21
    end
  end
  L4_2 = nil
  ::lbl_21::
  if L4_2 and 0 < L4_2 then
    return L4_2
  end
  L5_2 = 0
  return L5_2
end

L18_1.get_video_energy = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "video"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_video_energy
  L3_2 = L3_2(L4_2)
  if 0 < L3_2 then
    L4_2 = L1_2.video_ad
    L5_2 = L4_2
    L4_2 = L4_2.is_enabled
    L6_2 = A0_2.video_ad_tag
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = A0_2.new_level
      if 30 < L4_2 then
        L2_2.visible = true
        L5_2 = A0_2
        L4_2 = A0_2.update_video_state
        L4_2(L5_2)
        L4_2 = L1_1.format
        L5_2 = {}
        L6_2 = "#{icon_camera}"
        L7_2 = " +"
        L8_2 = L3_2
        L9_2 = TRSTR
        L9_2 = L9_2.icon_energy
        L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
        L5_2[1] = L6_2
        L4_2 = L4_2(L5_2)
        L2_2.caption = L4_2
    end
  end
  else
    L2_2.visible = false
  end
end

L18_1.setup_video = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "video"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = A0_2.video_ad_tag
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L2_2.stateSelected = true
    A0_2._need_check_video_available = nil
  else
    L2_2.stateSelected = false
    A0_2._need_check_video_available = true
  end
end

L18_1.update_video_state = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.get_bonus_energy
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  if 0 < L2_2 then
    L4_2 = false
    L5_2 = ipairs
    L6_2 = A1_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = {}
      L11_2 = pairs
      L12_2 = L9_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L10_2[L14_2] = L15_2
      end
      L11_2 = L10_2.type
      L12_2 = L5_1.reward_type
      L12_2 = L12_2.energy
      if L11_2 == L12_2 then
        L4_2 = true
        L11_2 = L10_2.amount
        L11_2 = L11_2 + L2_2
        L10_2.amount = L11_2
      end
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
    if not L4_2 then
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = L3_2
      L7_2 = {}
      L8_2 = L5_1.reward_type
      L8_2 = L8_2.energy
      L7_2.type = L8_2
      L7_2.amount = L2_2
      L5_2(L6_2, L7_2)
    end
    return L3_2
  end
  return A1_2
end

L18_1.rewards_path = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = A0_2.video_ad_tag
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "option_click"
    L7_2 = {}
    L7_2.mechanics = "video_adv"
    L8_2 = A0_2.video_ad_tag
    L7_2.k1 = L8_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L2_2.video_ad
    L5_2 = L4_2
    L4_2 = L4_2.show_ad
    L6_2 = A0_2.video_ad_tag
    L7_2 = {}
    L4_2(L5_2, L6_2, L7_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.update_video_state
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.show_poppup
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["video_offer.not_available"]
    L4_2(L5_2, L6_2, L7_2)
  end
end

L18_1.on_video_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.video_ad_level_up_reward
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.setup_video
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.center_root
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.accept_video_ad_reward
    L4_2 = A1_2.video_ad_level_up_reward
    L2_2(L3_2, L4_2)
  else
    L2_2 = A1_2.video_ad_event
    if L2_2 then
      L2_2 = A1_2.video_ad_event
      if L2_2 == "video_did_close" then
        L3_2 = A0_2
        L2_2 = A0_2.setup_video
        L2_2(L3_2)
        L3_2 = A0_2
        L2_2 = A0_2.center_root
        L2_2(L3_2)
      end
    end
  end
end

L18_1.process_events = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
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
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = {}
    L5_2.resizable = true
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.popup = L3_2
    L3_2 = MyGUI
    L3_2 = L3_2.LayerManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.attachToLayerNode
    L5_2 = "TutorialPopups"
    L6_2 = A0_2.popup
    L6_2 = L6_2.widget
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L18_1.show_poppup = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L18_1.on_close = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.cmd
  L3_2 = A1_2.drop
  L4_2 = L2_2.level_up_energy
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.start_thread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.findWidget
      L2_3 = "video"
      L0_3 = L0_3(L1_3, L2_3)
      if L0_3 then
        L1_3 = A0_2._energy_lable
        if L1_3 then
          L1_3 = L14_1.play
          L2_3 = {}
          L3_3 = A0_2
          L2_3.modal = L3_3
          L3_3 = images
          L3_3 = L3_3.icons
          L3_3 = L3_3.currency
          L3_3 = L3_3.energy
          L2_3.icon = L3_3
          L3_3 = L8_1.absolute_center
          L4_3 = L0_3
          L3_3 = L3_3(L4_3)
          L2_3.start_pos = L3_3
          L3_3 = L8_1.absolute_center
          L4_3 = A0_2._energy_lable
          L3_3 = L3_3(L4_3)
          L2_3.end_pos = L3_3
          L2_3.time = 0.8
          L2_3.start_scale = 1.5
          L2_3.end_scale = 1.1
          L1_3(L2_3)
        end
      end
      L1_3 = L3_2
      L2_3 = L1_3
      L1_3 = L1_3.free
      L1_3(L2_3)
      L1_3 = L1_1.pause
      L2_3 = 0.4
      L1_3(L2_3)
      L1_3 = tonumber
      L2_3 = string
      L2_3 = L2_3.match
      L3_3 = A0_2._energy_lable
      L3_3 = L3_3.caption
      L4_3 = "(%d+)$"
      L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L2_3(L3_3, L4_3)
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
      if not L1_3 then
        L1_3 = 0
      end
      L2_3 = L4_2
      L2_3 = L1_3 + L2_3
      L3_3 = L1_3
      L4_3 = 0.5
      L5_3 = A0_2._energy_item_layout
      if L5_3 then
        L5_3 = A0_2._energy_item_layout
        L6_3 = L5_3
        L5_3 = L5_3.setUserString
        L7_3 = "item_amount"
        L8_3 = L2_3
        L5_3(L6_3, L7_3, L8_3)
      end
      L5_3 = A0_2._energy_reward_layout
      if L5_3 then
        L5_3 = A0_2._energy_reward_layout
        L6_3 = L5_3
        L5_3 = L5_3.setUserString
        L7_3 = "item_amount"
        L8_3 = L2_3
        L5_3(L6_3, L7_3, L8_3)
      end
      L5_3 = math
      L5_3 = L5_3.ceil
      L6_3 = L4_2
      L6_3 = L6_3 / L4_3
      L5_3 = L5_3(L6_3)
      while 0 < L4_3 do
        L6_3 = coroutine
        L6_3 = L6_3.yield
        L6_3 = L6_3()
        L4_3 = L4_3 - L6_3
        L7_3 = L5_3 * L6_3
        L3_3 = L3_3 + L7_3
        L7_3 = A0_2._energy_lable
        L8_3 = "x"
        L9_3 = L7_1.int_to_string
        L10_3 = L3_3
        L9_3 = L9_3(L10_3)
        L8_3 = L8_3 .. L9_3
        L7_3.caption = L8_3
      end
      L6_3 = A0_2._energy_lable
      L7_3 = "x"
      L8_3 = L7_1.int_to_string
      L9_3 = L2_3
      L8_3 = L8_3(L9_3)
      L7_3 = L7_3 .. L8_3
      L6_3.caption = L7_3
    end
    
    L5_2(L6_2, L7_2)
  end
end

L18_1.accept_video_ad_reward = L21_1
return L18_1
