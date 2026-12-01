local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.load_ui"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.highlighter"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.campaign.battle_start_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.chest"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.notification_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.campaign.rewards_panel"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.constants"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.commands"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L16_1 = L16_1()
L17_1 = {}
L18_1 = "normal"
L19_1 = "hard"
L20_1 = "expert"
L17_1[1] = L18_1
L17_1[2] = L19_1
L17_1[3] = L20_1
L16_1.show_sound = "tap_gui"
L18_1 = L1_1.close_sound
L16_1.close_sound = L18_1
L18_1 = "[stages]"

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.root = A1_2
  L2_2 = Sandbox
  L2_2 = L2_2.ThreadsMgr
  L2_2 = L2_2()
  A0_2.thread = L2_2
  L2_2 = A0_2.thread
  L2_2.DropEmpty = false
  L2_2 = L5_1.bindEvents
  L3_2 = A0_2.root
  L4_2 = A0_2.__index
  L5_2 = A0_2
  L6_2 = nil
  L7_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = L5_1.bindWindowButtons
  L3_2 = A0_2.root
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L2_2.visible = false
  A0_2.closed = true
  L3_2 = A0_2
  L2_2 = A0_2.create_chest_cell
  L2_2(L3_2)
  A0_2.action = nil
end

L16_1._init = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = L4_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get_all
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = nil
  L6_2 = nil
  L7_2 = pairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.active
    if L12_2 then
      L12_2 = pairs
      L13_2 = L11_2.def
      L13_2 = L13_2.building
      if not L13_2 then
        L13_2 = {}
      end
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        if L16_2 == A1_2 then
          L5_2 = L11_2
          L17_2 = L5_2.name
          if L17_2 == "campaign_drop" then
            L6_2 = 1
          else
            L17_2 = L5_2.name
            if L17_2 == "campaign_hard_drop" then
              L6_2 = 2
            else
              L17_2 = L5_2.name
              if L17_2 == "campaign_expert_drop" then
                L6_2 = 3
              end
            end
          end
          L17_2 = true
          L18_2 = L5_2
          L19_2 = L6_2
          return L17_2, L18_2, L19_2
        end
      end
    end
  end
  L7_2 = false
  L8_2 = nil
  L9_2 = nil
  return L7_2, L8_2, L9_2
end

L16_1.check_action_in_gui = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L5_2 = "ui/campaign/chest_cell.layout"
  L6_2 = ""
  L7_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2.layout = L3_2
  A0_2._chest_cell = L2_2
  L2_2 = A0_2._chest_cell
  L3_2 = A0_2._chest_cell
  L3_2 = L3_2.layout
  L3_2 = L3_2.position
  L2_2.position = L3_2
end

L16_1.create_chest_cell = L19_1

function L19_1(A0_2, A1_2)
  local L2_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.stages
  L2_2 = L2_2[A1_2]
  return L2_2
end

L16_1.get_stage_info = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.stages
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.is_available
  return L2_2(L3_2)
end

L16_1.is_stage_available = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.stages
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.is_available
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_unlocked
    L3_2 = L3_2(L4_2)
  end
  return L3_2
end

L16_1.is_stage_unlocked = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = assert
  L2_2 = A0_2.chapter_id
  L1_2(L2_2)
  L1_2 = {}
  A0_2.stages = L1_2
  L1_2 = L2_1.chapters
  L1_2 = L1_2.by_id
  L2_2 = A0_2.chapter_id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.levels
  L2_2 = L2_2.by_level
  L3_2 = A0_2.hardness
  L2_2 = L2_2[L3_2]
  L3_2 = ipairs
  L4_2 = L2_2.stages
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_stage_info
    L10_2 = L7_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.is_stage_unlocked
    L11_2 = L7_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2.stars
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.stages
    L13_2 = {}
    L14_2 = L7_2.id
    L13_2.id = L14_2
    L13_2.def = L7_2
    L13_2.unlocked = L9_2
    L13_2.stars = L10_2
    L14_2 = L7_2.stage_num
    L13_2.num = L14_2
    L11_2(L12_2, L13_2)
  end
  L3_2 = A0_2.stages
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.stages
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.unlocked
    L9_2 = L7_2.stars
    if L8_2 and (L9_2 == nil or L9_2 == 0) then
      L7_2.last_available = true
      return
    end
  end
end

L16_1.build_stages_list = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2._chest_cell
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._chest_cell
  L2_2 = L2_2.layout
  L3_2 = {}
  L4_2 = A0_2._chest_cell
  L4_2 = L4_2.position
  L4_2 = L4_2.left
  L5_2 = A0_2._chest_cell
  L5_2 = L5_2.position
  L5_2 = L5_2.top
  L6_2 = A0_2.stages
  L6_2 = #L6_2
  L7_2 = L1_2.itemSize
  L6_2 = L6_2 * L7_2
  L5_2 = L5_2 + L6_2
  L6_2 = L1_2.contentMargins
  L6_2 = L6_2.top
  L5_2 = L5_2 + L6_2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
  L2_2 = L2_1.chapters
  L2_2 = L2_2.by_id
  L3_2 = A0_2.chapter_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.levels
  L3_2 = L3_2.by_level
  L4_2 = A0_2.hardness
  L3_2 = L3_2[L4_2]
  L4_2 = A0_2._chest_cell
  L4_2 = L4_2.layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "chest_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "chest."
  L7_2 = L3_2.chest_type
  L8_2 = ".name"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L4_2 = A0_2._chest_cell
  L5_2 = L10_1
  L5_2 = L5_2()
  L4_2.chest = L5_2
  L4_2 = A0_2._chest_cell
  L4_2 = L4_2.layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "chest"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._chest_cell
  L5_2 = L5_2.layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "progress"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2._chest_cell
  L6_2 = L6_2.chest
  L7_2 = L6_2
  L6_2 = L6_2.load
  L8_2 = {}
  L9_2 = assert
  L10_2 = L3_2.chest_type
  L9_2 = L9_2(L10_2)
  L8_2.type = L9_2
  L8_2.widget = L4_2
  L8_2.shadow = true
  L9_2 = {}
  L10_2 = L4_2.width
  L10_2 = L10_2 / 2
  L11_2 = L4_2.height
  L11_2 = L11_2 - 10
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.pos = L9_2
  L8_2.scale = 0.35
  L6_2(L7_2, L8_2)
  L6_2 = L4_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.stages
  L7_2 = L6_2
  L6_2 = L6_2.get_chest_collected
  L8_2 = A0_2.chapter_id
  L9_2 = A0_2.hardness
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L6_2 = A0_2._chest_cell
    L6_2 = L6_2.layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "cell_bg"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.enabled = false
    L5_2.visible = false
    L6_2 = A0_2._chest_cell
    L6_2 = L6_2.chest
    L7_2 = L6_2
    L6_2 = L6_2.play
    L8_2 = "disable"
    L9_2 = true
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A0_2._chest_cell
    L6_2 = L6_2.layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "taken_label"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
    L6_2 = A0_2._chest_cell
    L6_2 = L6_2.layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "text"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
    L6_2 = A0_2._chest_cell
    L6_2 = L6_2.layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "open"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
    L6_2 = A0_2._chest_cell
    L6_2 = L6_2.layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "chest_name"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
    L6_2 = A0_2._chest_cell
    L6_2 = L6_2.layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "cell_bg"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.selected = false
    L6_2 = A0_2._chest_cell
    L6_2 = L6_2.layout
    L7_2 = L6_2
    L6_2 = L6_2.eventMouseButtonClick
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2.chest_popup
      L1_3 = L0_3
      L0_3 = L0_3.show_on_widget
      L2_3 = A0_2._chest_cell
      L2_3 = L2_3.layout
      L3_3 = TRSTR
      L3_3 = L3_3["campaign_chest.already_opened"]
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L6_2(L7_2, L8_2)
    L6_2 = A0_2._chest_cell
    L6_2.ready = false
  else
    L6_2 = A0_2._chest_cell
    L6_2 = L6_2.layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "cell_bg"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.enabled = true
    L6_2 = L4_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.stages
    L7_2 = L6_2
    L6_2 = L6_2.get_stars_progress
    L8_2 = A0_2.chapter_id
    L9_2 = A0_2.hardness
    L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 < L7_2 then
      L5_2.visible = true
      L5_2.progressRange = L7_2
      L5_2.progressPosition = L6_2
      L9_2 = L5_2
      L8_2 = L5_2.findWidget
      L10_2 = "label"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = tostring
      L10_2 = L6_2
      L9_2 = L9_2(L10_2)
      L10_2 = "/"
      L11_2 = tostring
      L12_2 = L7_2
      L11_2 = L11_2(L12_2)
      L9_2 = L9_2 .. L10_2 .. L11_2
      L8_2.caption = L9_2
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "cell_bg"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.selected = false
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.chest
      L9_2 = L8_2
      L8_2 = L8_2.play
      L10_2 = "static"
      L11_2 = true
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "chest_name"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = true
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "text"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = true
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "open"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "taken_label"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "text"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L11_2 = L11_2["stageselect.chest_info"]
      L10_2.total_stars = L7_2
      L12_2 = L0_1.format
      L13_2 = {}
      L14_2 = TRSTR
      L14_2 = L14_2["stageselect.chapter.num_format"]
      L15_2 = A0_2.chapter_id
      L13_2.num = L15_2
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L10_2.chapter_name = L12_2
      L12_2 = TRSTR
      L13_2 = "battle.hardness."
      L14_2 = A0_2.hardness
      L13_2 = L13_2 .. L14_2
      L12_2 = L12_2[L13_2]
      L10_2.hardness_name = L12_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L8_2.caption = L9_2
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "cell_bg"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.selected = false
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.eventMouseButtonClick
      
      function L10_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2.chest_popup
        L1_3 = L0_3
        L0_3 = L0_3.show_on_widget
        L2_3 = A0_2._chest_cell
        L2_3 = L2_3.layout
        L3_3 = TRSTR
        L3_3 = L3_3["campaign_chest.not_all_stars"]
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L8_2(L9_2, L10_2)
      L8_2 = A0_2._chest_cell
      L8_2.ready = false
    else
      L5_2.visible = false
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.chest
      L9_2 = L8_2
      L8_2 = L8_2.play
      L10_2 = "chest_ready"
      L11_2 = true
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "text"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "chest_name"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "open"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = true
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "taken_label"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "cell_bg"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.selected = true
      L8_2 = A0_2._chest_cell
      L8_2 = L8_2.layout
      L9_2 = L8_2
      L8_2 = L8_2.eventMouseButtonClick
      
      function L10_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.take_chest
        L0_3(L1_3)
      end
      
      L8_2(L9_2, L10_2)
      L8_2 = A0_2._chest_cell
      L8_2.ready = true
    end
  end
end

L16_1.update_chest = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = require
  L2_2 = "model.commands"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.open_campaign_chest
  L2_2 = {}
  L3_2 = A0_2.chapter_id
  L2_2.chapter_id = L3_2
  L3_2 = A0_2.hardness
  L2_2.level = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2.drop_list
  if not L3_2 then
    L3_2 = {}
  end
  A0_2.drop_list = L3_2
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2.drop_list
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L1_2.chest
  L4_2 = L2_1.chapters
  L4_2 = L4_2.by_id
  L5_2 = A0_2.chapter_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.levels
  L5_2 = L5_2.by_level
  L6_2 = A0_2.hardness
  L5_2 = L5_2[L6_2]
  L6_2 = A0_2._chest_cell
  L6_2 = L6_2.chest
  L7_2 = {}
  L9_2 = L6_2
  L8_2 = L6_2.get_scale
  L8_2 = L8_2(L9_2)
  L7_2.scale = L8_2
  L9_2 = L6_2
  L8_2 = L6_2.get_absolute_position
  L8_2 = L8_2(L9_2)
  L7_2.chest_pos = L8_2
  L8_2 = L3_2.type
  L7_2.type = L8_2
  L8_2 = L3_2.level
  L7_2.league = L8_2
  L9_2 = L6_2
  L8_2 = L6_2.destroy
  L8_2(L9_2)
  L8_2 = require
  L9_2 = "window.campaign.chest_opening_modal"
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2
  L10_2 = L7_2
  L11_2 = L1_2.rewards
  L12_2 = L2_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.show
  L10_2(L11_2)
  L10_2 = A0_2.thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  
  function L12_2()
    local L0_3, L1_3
    L0_3 = L9_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L11_1.mark_positive_review_case
    L1_3 = "chapter_open_win_chest"
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_chest
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_tabs
    L0_3(L1_3)
    L0_3 = A0_2.scene
    L0_3 = L0_3.map
    L0_3 = L0_3._buildings
    L1_3 = A0_2.chapter_id
    L0_3 = L0_3[L1_3]
    L1_3 = L0_3
    L0_3 = L0_3.update_visual
    L0_3(L1_3)
  end
  
  L10_2(L11_2, L12_2)
end

L16_1.take_chest = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L17_1
  L3_2 = #L3_2
  if A1_2 <= L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "image_hardness_"
    L6_2 = A1_2
    L5_2 = L5_2 .. L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "action_notification_text"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L9_1.get_action_notification_text
    L6_2 = A2_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
    L3_2.visible = true
  else
    return
  end
end

L16_1.show_action_tab = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = assert
  L2_2 = A0_2.hardness
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = A0_2.stages
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = A0_2.chapter_id
  L1_2(L2_2)
  A0_2.closed = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.setVisibleSmooth
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = ui_event_sound
  L2_2 = A0_2.show_sound
  L1_2(L2_2)
  L1_2 = 1
  L3_2 = A0_2
  L2_2 = A0_2.check_action_in_gui
  L4_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_action_tab
    L7_2 = L4_2
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = A0_2.chest_popup
  if not L5_2 then
    L5_2 = L12_1
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/common/baloon_title.layout"
    L9_2 = ""
    L10_2 = A0_2.root
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L6_2[1]
    L5_2 = L5_2(L6_2)
    A0_2.chest_popup = L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.create_rewards_panel
  L5_2(L6_2)
end

L16_1.show = L19_1

function L19_1(A0_2)
  local L1_2
  while true do
    L1_2 = A0_2.root
    if L1_2 then
      L1_2 = A0_2.root
      L1_2 = L1_2.alpha
      if not (L1_2 < 1) then
        break
      end
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L16_1.wait_show_animation = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A1_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2.stages
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    if L7_2 == A1_2 then
      return L5_2
    end
  end
end

L16_1._get_stage_index = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.stages
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.last_available
    if L6_2 then
      return L4_2
    end
  end
end

L16_1.get_last_available_index = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2._get_stage_index
  L3_2 = A0_2.selected_stage_id
  return L1_2(L2_2, L3_2)
end

L16_1.get_selected_stage_index = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = pairs
  L3_2 = A0_2.stages
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    if L7_2 == A1_2 then
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "scroll_w"
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = L7_2
      L8_2 = L7_2.getWidgetByIndex
      L10_2 = L5_2 - 1
      return L8_2(L9_2, L10_2)
    end
  end
  L2_2 = nil
  return L2_2
end

L16_1.get_stage_layout = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_w"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.manualScroll = A1_2
end

L16_1.allow_manual_scroll = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = L17_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "tabs_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.enabled = A1_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWindowButtonWidget
  L4_2 = "close"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = A1_2
end

L16_1.allow_controls = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.id
  L6_2 = A0_2.selected_stage_id
  L5_2 = L5_2 == L6_2
  L6_2 = A2_2.unlocked
  L8_2 = L4_2
  L7_2 = L4_2.findSkinWidget
  L9_2 = "cell_bg"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.selected_stage_id
  if L8_2 then
    L7_2.selected = L5_2
  else
    L8_2 = A2_2.last_available
    L7_2.selected = L8_2
  end
  L8_2 = L4_1.instance
  L8_2 = L8_2.available
  L9_2 = L8_2
  L8_2 = L8_2.get_campaign_task
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = L2_1.campaign_tasks
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = L9_2.stage_id
      L11_2 = A2_2.def
      L11_2 = L11_2.id
      if L10_2 == L11_2 then
        L7_2.multistate = 1
    end
    else
      L7_2.multistate = 0
    end
  end
  L7_2.enabled = L6_2
  L10_2 = L4_2
  L9_2 = L4_2.findWidget
  L11_2 = "next"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.enabled = L6_2
  L10_2 = L7_2.selected
  if not L10_2 then
    L11_2 = L7_2
    L10_2 = L7_2.findSkinWidget
    L12_2 = "highligt"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = false
  end
  L11_2 = A0_2
  L10_2 = A0_2.fill_info
  L12_2 = L4_2
  L13_2 = A2_2
  L14_2 = A3_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = A0_2
  L10_2 = A0_2.fill_boss_info
  L12_2 = L4_2
  L13_2 = A2_2
  L14_2 = A3_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
end

L16_1.fill_item_layout = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  A0_2.has_boss = false
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "boss_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "loot_list"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.instance
  L6_2 = L6_2.available
  L7_2 = L6_2
  L6_2 = L6_2.get_campaign_task
  L6_2 = L6_2(L7_2)
  L7_2 = L2_1.campaign_tasks
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  if L7_2 then
    L8_2 = A2_2.def
    L8_2 = L8_2.id
    L9_2 = L7_2.stage_id
    if L8_2 == L9_2 then
      goto lbl_30
    end
  end
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = 177
  L10_2 = L5_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.size = L8_2
  do return end
  ::lbl_30::
  L8_2 = nil
  L9_2 = L2_1.battles
  L9_2 = L9_2.by_id
  L10_2 = A2_2.id
  L9_2 = L9_2[L10_2]
  L10_2 = ipairs
  L11_2 = L9_2.waves
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = ipairs
    L16_2 = L14_2.monsters
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = L19_2.is_gui_boss
      if L20_2 then
        L8_2 = L19_2.id
        break
      end
    end
  end
  L11_2 = L4_2
  L10_2 = L4_2.eventMouseButtonClick
  
  function L12_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_boss_panel_click
    L2_3 = L4_2
    L3_3 = L8_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L10_2(L11_2, L12_2)
  if L8_2 then
    L4_2.visible = true
    L10_2 = L2_1.units
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L8_2]
    L10_2 = L10_2.name
    L11_2 = L2_1
    L12_2 = L11_2
    L11_2 = L11_2.get_unit_icon
    L13_2 = L8_2
    L14_2 = nil
    L15_2 = nil
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L13_2 = L4_2
    L12_2 = L4_2.findWidget
    L14_2 = "boss_icon"
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L4_2
    L13_2 = L4_2.getUserString
    L15_2 = "mirror"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2 = L13_2 == "true" or L13_2
    L14_2 = L6_1.get_avatar_image
    L15_2 = L11_2
    L14_2 = L14_2(L15_2)
    if L14_2 and L13_2 then
      L15_2 = L6_1.image_mirror
      L16_2 = L14_2
      L15_2(L16_2)
    end
    L12_2.image = L14_2
    L15_2 = MyGUI
    L15_2 = L15_2.IntSize
    L16_2 = 117
    L17_2 = L5_2.height
    L15_2 = L15_2(L16_2, L17_2)
    L5_2.size = L15_2
    L15_2 = A2_2.stars
    if L15_2 then
      L15_2 = A2_2.stars
      L15_2 = 0 < L15_2
    end
    L17_2 = L4_2
    L16_2 = L4_2.findWidget
    L18_2 = "is_complete"
    L16_2 = L16_2(L17_2, L18_2)
    L16_2.visible = L15_2
    L17_2 = L4_2
    L16_2 = L4_2.findWidget
    L18_2 = "boss_frame"
    L16_2 = L16_2(L17_2, L18_2)
    L18_2 = L4_2
    L17_2 = L4_2.findWidget
    L19_2 = "boss_name"
    L17_2 = L17_2(L18_2, L19_2)
    if L15_2 then
      L18_2 = shaders
      L18_2 = L18_2.grayscaled
      if L18_2 then
        goto lbl_121
      end
    end
    L18_2 = nil
    ::lbl_121::
    L12_2.shader = L18_2
    if L15_2 then
      L18_2 = 3
      if L18_2 then
        goto lbl_128
      end
    end
    L18_2 = 2
    ::lbl_128::
    L16_2.multistate = L18_2
    if L15_2 then
      L18_2 = "#555555"
      if L18_2 then
        goto lbl_135
      end
    end
    L18_2 = "#FFFFFF"
    ::lbl_135::
    L17_2.textColour = L18_2
  else
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 177
    L12_2 = L5_2.height
    L10_2 = L10_2(L11_2, L12_2)
    L5_2.size = L10_2
  end
end

L16_1.fill_boss_info = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.create_item_popup
  L3_2(L4_2)
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = TRSTR
  L7_2 = "hero."
  L8_2 = A2_2
  L9_2 = ".name"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2 = L6_2[L7_2]
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.on_boss_panel_click = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.window
    L1_3 = L1_3.stages
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.stages
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/campaign/stage_info_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    L5_3 = L3_3
    L4_3 = L3_3.findWidget
    L6_3 = "next"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L4_3
    L4_3 = L4_3.eventMouseButtonClick
    
    function L6_3()
      local L0_4, L1_4, L2_4
      L0_4 = L2_2
      L1_4 = L0_4
      L0_4 = L0_4.on_next_clicked
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L4_3(L5_3, L6_3)
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = A0_3.window
    L5_3 = L4_3
    L4_3 = L4_3.fill_item_layout
    L6_3 = A1_3
    L7_3 = A2_3
    L8_3 = A3_3.index
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.getIndexByWidget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L4_3 = A0_3
    L3_3 = A0_3.getItemData
    L5_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = A0_3.window
    L5_3 = L4_3
    L4_3 = L4_3.show_detail
    L6_3 = L3_3
    L4_3(L5_3, L6_3)
  end
  
  L2_2.on_next_clicked = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.show_detail
    L5_3 = A1_3
    L3_3(L4_3, L5_3)
  end
  
  L2_2.onItemClick = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.window
    L2_3 = L1_3
    L1_3 = L1_3.on_begin_scroll
    L1_3(L2_3)
  end
  
  L2_2.onBeginScroll = L3_2
  A0_2._list_delegate = L2_2
  L1_2.delegate = L2_2
  L4_2 = L1_2
  L3_2 = L1_2.moveToPage
  L5_2 = 0
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.first_item
  if not L3_2 then
    L4_2 = L1_2
    L3_2 = L1_2.findSkinWidget
    L5_2 = "Client"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2 = L3_2.height
    L4_2 = L1_2.itemSize
    L3_2 = L3_2 / L4_2
    L4_2 = math
    L4_2 = L4_2.floor
    L5_2 = L3_2 + 1.5
    L5_2 = L5_2 / 2
    L4_2 = L4_2(L5_2)
    A0_2.first_item = L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_chest
  L3_2(L4_2)
end

L16_1.fill_items = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to_selected
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to_last_available
  L1_2(L2_2)
end

L16_1.update_items_position = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "battle_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["stageselect.name_format"]
  L8_2 = A2_2.num
  L6_2.idx = L8_2
  L8_2 = TRSTR
  L9_2 = "stage."
  L10_2 = A2_2.id
  L11_2 = ".name"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L6_2.name = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L9_1.fill_stage_loot
  L5_2 = A2_2.id
  L6_2 = "campaign"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L0_1.filter
  L7_2 = L4_2
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_3.id
    L1_3 = L5_2[L1_3]
    L1_3 = rawset
    L2_3 = L5_2
    L3_3 = A0_3.id
    L4_3 = true
    L1_3 = not L1_3 and L1_3
    return L1_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = L8_1.fill_loot_container
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "loot_list"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L8_2.items = L4_2
  L8_2.cell_layout = "ui/items/item_small.layout"
  L8_2.spacing = -5
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L3_3 = A0_3
    L2_3 = A0_3.eventMouseButtonPressed
    
    function L4_3(A0_4, A1_4, A2_4, A3_4)
      local L4_4, L5_4, L6_4, L7_4, L8_4
      L4_4 = A0_2
      L5_4 = L4_4
      L4_4 = L4_4.create_item_popup
      L4_4(L5_4)
      L4_4 = L9_1.get_item_full_descr
      L5_4 = A1_3.id
      L4_4 = L4_4(L5_4)
      L5_4 = A0_2.item_popup
      L6_4 = L5_4
      L5_4 = L5_4.show_on_widget
      L7_4 = A0_4
      L8_4 = L4_4
      L5_4(L6_4, L7_4, L8_4)
    end
    
    L2_3(L3_3, L4_3)
  end
  
  L8_2.setup_popup = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = A2_2.stars
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = 1
  L8_2 = 3
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "star_"
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L10_2 <= L6_2
    L11_2.enabled = L12_2
  end
end

L16_1.fill_info = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.item_popup
  if not L1_2 then
    L1_2 = L12_1
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/common/baloon_title.layout"
    L5_2 = ""
    L6_2 = A0_2.root
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L1_2 = L1_2(L2_2)
    A0_2.item_popup = L1_2
  end
end

L16_1.create_item_popup = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
end

L16_1.on_begin_scroll = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_stage_layout
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  if L2_2 then
    L4_2 = 1
    L5_2 = 3
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L9_2 = L2_2
      L8_2 = L2_2.findWidget
      L10_2 = "star_"
      L11_2 = L7_2
      L10_2 = L10_2 .. L11_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  else
    L4_2 = nil
    return L4_2
  end
  return L3_2
end

L16_1.get_stage_stars = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.reset_animation
  L2_2(L3_2)
  L2_2 = L4_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.is_stage_available
  L5_2 = A1_2.id
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = L3_1.show
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["stageselect.stage_not_available"]
    L6_2.caption = L7_2
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["stageselect.available_on_level"]
    L8_2.level = L4_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.text = L7_2
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.is_stage_unlocked
  L7_2 = A1_2.id
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = L2_2.tutorial
    L6_2 = L5_2
    L5_2 = L5_2.lock
    L5_2(L6_2)
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "chapter_stages_popup"
    L7_2 = "schedule show_detail thread"
    L5_2(L6_2, L7_2)
    L5_2 = L1_1.start_thread
    L6_2 = A0_2
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = log
      L0_3 = L0_3.info
      L1_3 = "chapter_stages_popup"
      L2_3 = "started show_detail thread"
      L0_3(L1_3, L2_3)
      L0_3 = A0_2.scene
      L1_3 = L0_3
      L0_3 = L0_3.start_battle
      L2_3 = A1_2.id
      L3_3 = nil
      L0_3(L1_3, L2_3, L3_3)
      L0_3 = L2_2.tutorial
      L1_3 = L0_3
      L0_3 = L0_3.unlock
      L0_3(L1_3)
    end
    
    L5_2(L6_2, L7_2)
  else
    L5_2 = A1_2.def
    L5_2 = L5_2.required_stage
    L6_2 = A1_2.def
    L6_2 = L6_2.level
    L7_2 = L2_1.stages
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L5_2]
    L7_2 = L7_2.level
    if L6_2 == L7_2 then
      L6_2 = L3_1.show
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["stageselect.stage_not_available"]
      L7_2.caption = L8_2
      L8_2 = TRSTR
      L8_2 = L8_2["stageselect.finish_previous"]
      L7_2.text = L8_2
      L6_2(L7_2)
    else
      L6_2 = L3_1.show
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["stageselect.stage_not_available"]
      L7_2.caption = L8_2
      L8_2 = TRSTR
      L8_2 = L8_2["stageselect.finish_previous_level"]
      L7_2.text = L8_2
      L6_2(L7_2)
    end
  end
end

L16_1.show_detail = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.hardness
  L1_2 = L17_1[L1_2]
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "tabs_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L17_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2 == L1_2
    L10_2 = L2_2
    L9_2 = L2_2.findWidget
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.stateSelected = L8_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_dots
  L3_2(L4_2)
end

L16_1.update_tabs = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.hardness = 1
  L2_2 = A0_2
  L1_2 = A0_2.reset_animation
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.build_stages_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_tabs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_items_position
  L1_2(L2_2)
end

L16_1.on_normal_MouseButtonClick = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.hardness = 2
  L2_2 = A0_2
  L1_2 = A0_2.reset_animation
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.build_stages_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_tabs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_items_position
  L1_2(L2_2)
end

L16_1.on_hard_MouseButtonClick = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.hardness = 3
  L2_2 = A0_2
  L1_2 = A0_2.reset_animation
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.build_stages_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_tabs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_items_position
  L1_2(L2_2)
end

L16_1.on_expert_MouseButtonClick = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L16_1.on_window_close_pressed = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ui_event_sound
  L2_2 = A0_2.close_sound
  L1_2(L2_2)
  L1_2 = A0_2.drop_list
  if L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2.drop_list
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.free
      L6_2(L7_2)
    end
    L1_2 = {}
    A0_2.drop_list = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.reset_animation
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.setVisibleSmooth
  L3_2 = false
  L1_2(L2_2, L3_2)
  A0_2.closed = true
  A0_2.selected_stage_id = nil
  L1_2 = A0_2.scene
  L2_2 = L1_2
  L1_2 = L1_2.on_select_stage_gui_closed
  L1_2(L2_2)
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2.item_popup = nil
  end
  L1_2 = A0_2.chest_popup
  if L1_2 then
    L1_2 = A0_2.chest_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2.chest_popup = nil
  end
  L1_2 = A0_2.rewards_panel
  if L1_2 then
    L1_2 = A0_2.rewards_panel
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
end

L16_1.close = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.closed
  if L2_2 then
    return
  end
  L2_2 = A0_2.hardness
  A1_2.hardness = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_w"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.scroll
  A1_2.scroll_pos = L2_2
  L2_2 = A0_2.stages
  A1_2.stages = L2_2
  L2_2 = A0_2.chapter_id
  A1_2.chapter_id = L2_2
  L2_2 = A0_2.selected_stage_id
  A1_2.selected_stage_id = L2_2
end

L16_1.store_state = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.hardness
  A0_2.hardness = L3_2
  L3_2 = A1_2.chapter_id
  A0_2.chapter_id = L3_2
  L3_2 = A1_2.selected_stage_id
  A0_2.selected_stage_id = L3_2
  if A2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.build_stages_list
    L3_2(L4_2)
  else
    L3_2 = A1_2.stages
    A0_2.stages = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_items
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_tabs
  L3_2(L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "scroll_w"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.scroll_pos
  L3_2.scroll = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.show
  L3_2(L4_2)
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.stages
  L4_2 = L3_2
  L3_2 = L3_2.get_chest_collected
  L5_2 = A0_2.chapter_id
  L6_2 = A0_2.hardness
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L3_2 = L4_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.stages
    L4_2 = L3_2
    L3_2 = L3_2.get_stars_progress
    L5_2 = A0_2.chapter_id
    L6_2 = A0_2.hardness
    L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
    if L4_2 <= L3_2 then
      L6_2 = A0_2
      L5_2 = A0_2.move_to_chest
      L7_2 = A1_2.scroll_pos
      L5_2(L6_2, L7_2)
    end
  end
end

L16_1.restore_state = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_last_available_index
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "scroll_w"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.moveToPage
    L5_2 = A0_2.first_item
    L5_2 = L1_2 - L5_2
    L3_2(L4_2, L5_2)
    L3_2 = true
    return L3_2
  else
    L2_2 = A0_2._chest_cell
    if L2_2 then
      L2_2 = A0_2._chest_cell
      L2_2 = L2_2.ready
      if L2_2 then
        L2_2 = A0_2.root
        L3_2 = L2_2
        L2_2 = L2_2.findWidget
        L4_2 = "scroll_w"
        L2_2 = L2_2(L3_2, L4_2)
        L4_2 = L2_2
        L3_2 = L2_2.moveToPage
        L5_2 = A0_2.stages
        L5_2 = #L5_2
        L3_2(L4_2, L5_2)
        L3_2 = true
        return L3_2
      end
    end
  end
end

L16_1.scroll_to_last_available = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_last_available_index
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L7_1.animate_scroll_item
    L4_2 = A0_2
    L5_2 = L1_2
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L16_1.highlight_last_available = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_selected_stage_index
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "scroll_w"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.moveToPage
    L5_2 = A0_2.first_item
    L5_2 = L1_2 - L5_2
    L3_2(L4_2, L5_2)
    L3_2 = true
    return L3_2
  end
end

L16_1.scroll_to_selected = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.stages
  L3_2 = L2_2
  L2_2 = L2_2.get_stars_progress
  L4_2 = A0_2.chapter_id
  L5_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 == L3_2 then
    L4_2 = L4_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.stages
    L5_2 = L4_2
    L4_2 = L4_2.get_chest_collected
    L6_2 = A0_2.chapter_id
    L7_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if not L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = false
  return L4_2
end

L16_1.check_chest = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "tabs_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findSkinWidget
  L6_2 = "notification"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = A2_2
end

L16_1.change_state = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = ipairs
  L2_2 = L17_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.check_chest
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = A0_2
    L7_2 = A0_2.change_state
    L9_2 = L5_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L16_1.update_dots = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.closed
  if not L2_2 then
    L2_2 = A0_2.chapter_id
    if L2_2 == A1_2 then
      goto lbl_18
    end
  end
  A0_2.selected_stage_id = nil
  A0_2.chapter_id = A1_2
  A0_2.hardness = 1
  L3_2 = A0_2
  L2_2 = A0_2.build_stages_list
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_items
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_tabs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.scroll_to_last_available
  L2_2(L3_2)
  ::lbl_18::
  L3_2 = A0_2
  L2_2 = A0_2.show
  L2_2(L3_2)
end

L16_1.show_chapter = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L2_1.stages
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.chapter_id
  A0_2.chapter_id = L3_2
  L3_2 = L2_2.level
  A0_2.hardness = L3_2
  A0_2.selected_stage_id = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.build_stages_list
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_items
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_tabs
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.scroll_to_selected
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.show
  L3_2(L4_2)
end

L16_1.show_stage = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_selected_stage_index
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L7_1.animate_scroll_item
    L4_2 = A0_2
    L5_2 = L1_2
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L16_1.highlight_selected = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_w"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.scroll
  L5_2 = A0_2
  L4_2 = A0_2._get_stage_index
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = A0_2.stages
    L5_2 = L5_2[L4_2]
  end
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.last_available
  end
  L7_2 = A0_2.stages
  L9_2 = A0_2
  L8_2 = A0_2.build_stages_list
  L8_2(L9_2)
  L8_2 = A0_2.rewards_panel
  if L8_2 then
    L8_2 = A0_2.rewards_panel
    L9_2 = L8_2
    L8_2 = L8_2.animated_progress_from_stars
    L8_2(L9_2)
  end
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L8_2 = A0_2.stages
    L5_2 = L8_2[L4_2]
  end
  if L6_2 and A1_2 and L5_2 then
    L8_2 = L5_2.last_available
    if not L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.get_last_available_index
      L8_2 = L8_2(L9_2)
      L10_2 = A0_2
      L9_2 = A0_2.animate_open_stage
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
      return
    end
  end
  L9_2 = A0_2
  L8_2 = A0_2.fill_items
  L8_2(L9_2)
  L2_2.scroll = L3_2
end

L16_1.update_current = L19_1
L19_1 = 200

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_w"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.scroll
  L5_2 = A0_2
  L4_2 = A0_2.scroll_to_last_available
  L4_2(L5_2)
  L4_2 = L2_2.scroll
  L2_2.scroll = L3_2
  A0_2.stages = A1_2
  
  function L5_2(A0_3)
    local L1_3, L2_3
    L1_3 = L4_2
    L2_3 = L3_2
    if L1_3 < L2_3 then
      L1_3 = L3_2
      L2_3 = L19_1
      L2_3 = L2_3 * A0_3
      L1_3 = L1_3 - L2_3
      L3_2 = L1_3
      L1_3 = L3_2
      L2_3 = L4_2
      if L1_3 < L2_3 then
        L1_3 = L4_2
        L3_2 = L1_3
      end
    else
      L1_3 = L4_2
      L2_3 = L3_2
      if L1_3 > L2_3 then
        L1_3 = L3_2
        L2_3 = L19_1
        L2_3 = L2_3 * A0_3
        L1_3 = L1_3 + L2_3
        L3_2 = L1_3
        L1_3 = L3_2
        L2_3 = L4_2
        if L1_3 > L2_3 then
          L1_3 = L4_2
          L3_2 = L1_3
        end
      end
    end
    L1_3 = L3_2
    L2_2.scroll = L1_3
    L1_3 = L3_2
    L2_3 = L4_2
    if L1_3 == L2_3 then
      L1_3 = true
      return L1_3
    end
  end
  
  A0_2.animate_open_stage_updater = L5_2
end

L16_1.animate_open_stage = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.animate_open_stage_updater
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "scroll_w"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2.scroll
    L4_2 = A0_2
    L3_2 = A0_2.build_stages_list
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.fill_items
    L3_2(L4_2)
    L1_2.scroll = L2_2
    A0_2.animate_open_stage_updater = nil
    L4_2 = A0_2
    L3_2 = A0_2.highlight_last_available
    L3_2(L4_2)
  end
end

L16_1.reset_animation = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.closed
  if L2_2 then
    return
  end
  L2_2 = A0_2.animate_open_stage_updater
  if L2_2 then
    L2_2 = A0_2.animate_open_stage_updater
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.reset_animation
      L2_2(L3_2)
    end
  end
  L2_2 = A0_2.rewards_panel
  if L2_2 then
    L2_2 = A0_2.rewards_panel
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L16_1.update = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_w"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.moveToPage
  L5_2 = A0_2.stages
  L5_2 = #L5_2
  L5_2 = L5_2 + 1
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.scroll
  target_scroll_pos = L3_2
  L2_2.scroll = A1_2
  L3_2 = math
  L3_2 = L3_2.abs
  L4_2 = target_scroll_pos
  L4_2 = L4_2 - A1_2
  L3_2 = L3_2(L4_2)
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = target_scroll_pos
    L2_3 = A1_2
    if L1_3 < L2_3 then
      L1_3 = A1_2
      L2_3 = L3_2
      L2_3 = L2_3 * A0_3
      L1_3 = L1_3 - L2_3
      A1_2 = L1_3
      L1_3 = A1_2
      L2_3 = target_scroll_pos
      if L1_3 < L2_3 then
        L1_3 = target_scroll_pos
        A1_2 = L1_3
      end
    else
      L1_3 = target_scroll_pos
      L2_3 = A1_2
      if L1_3 > L2_3 then
        L1_3 = A1_2
        L2_3 = L3_2
        L2_3 = L2_3 * A0_3
        L1_3 = L1_3 + L2_3
        A1_2 = L1_3
        L1_3 = A1_2
        L2_3 = target_scroll_pos
        if L1_3 > L2_3 then
          L1_3 = target_scroll_pos
          A1_2 = L1_3
        end
      end
    end
    L1_3 = A1_2
    L2_2.scroll = L1_3
    L1_3 = A1_2
    L2_3 = target_scroll_pos
    if L1_3 == L2_3 then
      L1_3 = true
      return L1_3
    end
  end
  
  A0_2.animate_open_stage_updater = L4_2
end

L16_1.move_to_chest = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2.closed
  L1_2 = not L1_2
  return L1_2
end

L16_1.is_opened = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.campaign_trophy_road
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_w"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "trophy_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "client_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.parent
  L7_2 = L1_2
  L6_2 = L1_2.is_unlocked
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L3_2.visible = true
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = L2_2.width
    L8_2 = L5_2.height
    L8_2 = L8_2 - 51
    L8_2 = L8_2 - 37
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.size = L6_2
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = L4_2.width
    L8_2 = L5_2.height
    L8_2 = L8_2 - 51
    L8_2 = L8_2 - 35
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.size = L6_2
    L6_2 = A0_2.rewards_panel
    if not L6_2 then
      L6_2 = MyGUI
      L6_2 = L6_2.LayoutManager
      L6_2 = L6_2.getInstancePtr
      L6_2 = L6_2()
      L7_2 = L6_2
      L6_2 = L6_2.loadLayout
      L8_2 = "ui/campaign/trophy_rewards_panel.layout"
      L9_2 = ""
      L10_2 = L3_2
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = L6_2[1]
      L8_2 = L6_2
      L7_2 = L6_2.findWidget
      L9_2 = "reward_panel"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L13_1
      L9_2 = L7_2
      L10_2 = A0_2
      L8_2 = L8_2(L9_2, L10_2)
      A0_2.rewards_panel = L8_2
      L8_2 = A0_2.thread
      L9_2 = L8_2
      L8_2 = L8_2.AddThread
      L10_2 = A0_2.rewards_panel
      L10_2 = L10_2.thread
      L8_2(L9_2, L10_2)
      L8_2 = A0_2.rewards_panel
      L9_2 = L8_2
      L8_2 = L8_2.setup
      L8_2(L9_2)
    else
      L6_2 = A0_2.rewards_panel
      L7_2 = L6_2
      L6_2 = L6_2.restore_gui
      L6_2(L7_2)
    end
  else
    L3_2.visible = false
  end
end

L16_1.create_rewards_panel = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A2_2.def
  L4_2 = {}
  L5_2 = L3_2.id
  L4_2.reward_id = L5_2
  L5_2 = L15_1.take_campaign_trophy_road_reward
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L4_1.instance
  L8_2 = L6_2
  L7_2 = L6_2.execute_drop
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = L4_1.instance
    L8_2 = L8_2.available
    L9_2 = L8_2
    L8_2 = L8_2.get_user_campaign_stars
    L8_2 = L8_2(L9_2)
    L9_2 = L3_2.reward_type
    L10_2 = L14_1.extra_reward_type
    L10_2 = L10_2.pair_chest
    if L9_2 == L10_2 then
      L9_2 = {}
      L10_2 = "campaign_trophy_road"
      L11_2 = L3_2.stars_target
      L9_2.k1 = L11_2
      L9_2.k2 = L8_2
      L9_2.type = "chest"
      L9_2.sub_type = "pair_chest"
      L11_2 = L3_2.reward_id
      L9_2.item = L11_2
      L9_2.count = 1
      L9_2[1] = L10_2
      L10_2 = application
      L10_2 = L10_2.stat
      L11_2 = L10_2
      L10_2 = L10_2.send_event
      L12_2 = "gain"
      L13_2 = L9_2
      L10_2(L11_2, L12_2, L13_2)
    else
      L9_2 = next
      L10_2 = L5_2.rewards
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L9_2 = {}
        L10_2 = "campaign_trophy_road"
        L11_2 = L3_2.stars_target
        L9_2.k1 = L11_2
        L9_2.k2 = L8_2
        L9_2[1] = L10_2
        L10_2 = L9_1.stat_rewards
        L11_2 = L5_2.rewards
        L12_2 = L9_2
        L13_2 = {}
        L13_2.mechanics = "campaign_trophy_road"
        L10_2(L11_2, L12_2, L13_2)
      end
    end
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "reward"
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.findWidget
    L12_2 = "reward_container"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = A0_2.thread
    L12_2 = L11_2
    L11_2 = L11_2.AddThread
    
    function L13_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = L5_2.chest
      if L0_3 then
        L0_3 = L5_2.chest
        L1_3 = L5_2.rewards
        L2_3 = {}
        L3_3 = L10_2.absolutePosition
        L3_3 = L3_3.left
        L4_3 = L10_2.width
        L4_3 = L4_3 / 2
        L3_3 = L3_3 + L4_3
        L4_3 = L10_2.absolutePosition
        L4_3 = L4_3.top
        L5_3 = L10_2.height
        L5_3 = L5_3 / 2
        L4_3 = L4_3 + L5_3
        L2_3[1] = L3_3
        L2_3[2] = L4_3
        L3_3 = require
        L4_3 = "window.campaign.chest_opening_modal"
        L3_3 = L3_3(L4_3)
        L4_3 = L3_3
        L5_3 = {}
        L6_3 = L0_3.type
        L5_3.type = L6_3
        L6_3 = L0_3.level
        L5_3.league = L6_3
        L5_3.chest_pos = L2_3
        L5_3.scale = 0.3
        L6_3 = {}
        L7_3 = L1_3
        L6_3[1] = L7_3
        L7_3 = L7_2
        L4_3 = L4_3(L5_3, L6_3, L7_3)
        L6_3 = L4_3
        L5_3 = L4_3.show
        L5_3(L6_3)
        L6_3 = L4_3
        L5_3 = L4_3.wait_close
        L5_3(L6_3)
      else
        L0_3 = L6_1.drop_rewards
        L1_3 = L10_2
        L2_3 = L7_2
        L0_3(L1_3, L2_3)
      end
      L0_3 = L7_2
      L1_3 = L0_3
      L0_3 = L0_3.free
      L0_3(L1_3)
      L0_3 = A0_2.rewards_panel
      L1_3 = L0_3
      L0_3 = L0_3.update_panel
      L2_3 = A1_2
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L11_2(L12_2, L13_2)
  end
end

L16_1.take_progress_reward = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.rewards_panel
  if L1_2 then
    L1_2 = A0_2.rewards_panel
    L2_2 = L1_2
    L1_2 = L1_2.prepare_anim_ui
    L1_2(L2_2)
  end
end

L16_1.prepare_anim_ui = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2._get_stage_index
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "scroll_w"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.scroll = 0
    L5_2 = L3_2
    L4_2 = L3_2.getWidgetByIndex
    L6_2 = L2_2 - 1
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.findWidget
      L7_2 = "boss_panel"
      return L5_2(L6_2, L7_2)
    end
  end
end

L16_1.find_stage_element = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_w"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2._get_stage_index
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L7_1.animate_scroll_item
    L5_2 = A0_2
    L6_2 = L2_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L16_1.highlight_by_stage_id = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._chest_cell
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._chest_cell
  L2_2 = L2_2.layout
  L2_2 = L2_2.position
  L2_2 = L2_2.top
  L1_2.scroll = L2_2
end

L16_1.scroll_to_chest = L20_1
return L16_1
