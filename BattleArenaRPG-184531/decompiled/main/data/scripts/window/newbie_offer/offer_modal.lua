local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.time"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.actions.special_actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.vip.vip_shop_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.notification_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.iap"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "utils.unit_utils"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "offer_modal"

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/newbie_offer/window.layout"
  L1_2 = L11_1.newbie_offer
  L2_2 = L1_2
  L1_2 = L1_2.get
  L1_2 = L1_2(L2_2)
  A0_2.action = L1_2
  L1_2 = {}
  A0_2.elements = L1_2
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L14_1
  L2_2 = L1_2
  L1_2 = L1_2.load_all_products
  L1_2(L2_2)
  L1_2 = L13_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/calendar/day_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.info_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_hero
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_skills
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.send_open_stat
  L1_2(L2_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = "window_show"
  L2_2.k1 = "gems_purchase"
  L4_2 = A0_2.action
  L4_2 = L4_2.name
  L2_2.k2 = L4_2
  L4_2 = L1_2.level
  L2_2.type = L4_2
  L4_2 = A0_2.action
  L4_2 = L4_2.unit_id
  L2_2.item = L4_2
  L2_2[1] = L3_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "window"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.send_open_stat = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = L3_1.units
  L2_2 = L2_2.by_id
  L3_2 = A0_2.action
  L3_2 = L3_2.unit_id
  L2_2 = L2_2[L3_2]
  L3_2 = assert
  L4_2 = L3_1.skill_slots
  L4_2 = L4_2.by_id
  L5_2 = L2_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.groups
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = #L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = {}
    L8_2.idx = L7_2
    L9_2 = L3_2[L7_2]
    L9_2 = L9_2.skill_id
    L8_2.id = L9_2
    L9_2 = L3_2[L7_2]
    L9_2 = L9_2.icon
    L8_2.icon = L9_2
    L9_2 = L3_1.skills
    L9_2 = L9_2.by_id
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L8_2.def = L9_2
    L10_2 = L8_2.id
    L11_2 = L2_2.basic_skill
    L11_2 = L11_2.id
    if L10_2 ~= L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L1_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
  L4_2 = L13_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/notification_popup2.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = {}
  L6_2.resizable = true
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.skill_popup = L4_2
  L4_2 = L8_1.setup_skill_panel
  L5_2 = L1_2
  L4_2(L5_2)
end

L16_1.fill_skills = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L3_1.newbie_offer
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L4_2 = L3_2.quantum_count
  L5_2 = ipairs
  L6_2 = L3_2.rewards
  L6_2 = L6_2.by_day_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L2_1.newbie_offer_reward
    L11_2 = L11_2.action_quantum
    if L10_2 == L11_2 then
      L10_2 = L9_2.count
      L4_2 = L4_2 + L10_2
    end
  end
  L5_2 = 1
  L6_2 = L3_1.evolve_levels
  L6_2 = L6_2.by_id
  L6_2 = L6_2[1]
  L6_2 = L6_2.summon_fragments
  L4_2 = L4_2 - L6_2
  L6_2 = 2
  L7_2 = L3_1.evolve_levels
  L7_2 = L7_2.by_id_sorted
  L7_2 = #L7_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L3_1.evolve_levels
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    L10_2 = L10_2.upgrade_fragments
    L4_2 = L4_2 - L10_2
    if L4_2 < 0 then
      break
    end
    L5_2 = L9_2
  end
  L6_2 = 1
  L7_2 = 5
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = A1_2
    L10_2 = A1_2.findWidget
    L12_2 = "star_"
    L13_2 = tostring
    L14_2 = L9_2
    L13_2 = L13_2(L14_2)
    L12_2 = L12_2 .. L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L9_2 <= L5_2
    L10_2.enabled = L11_2
  end
end

L16_1.fill_stars = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = 1.5
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_scene"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.width
  L6_2 = L4_2.height
  L7_2 = Sandbox
  L7_2 = L7_2.Vector2f
  L8_2 = L5_2 * 0.5
  L9_2 = L6_2 * 0.85
  L7_2 = L7_2(L8_2, L9_2)
  L3_2.Translate = L7_2
  L7_2 = L3_1.units
  L7_2 = L7_2.by_id
  L8_2 = A0_2.action
  L8_2 = L8_2.unit_id
  L7_2 = L7_2[L8_2]
  L8_2 = L4_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L3_1
  L10_2 = L9_2
  L9_2 = L9_2.get_unit_skelet
  L11_2 = L7_2.id
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = L6_1.load_skeleton_animation
  L11_2 = {}
  L11_2.skelet = L9_2
  L11_2.shared = true
  L12_2 = L3_1
  L13_2 = L12_2
  L12_2 = L12_2.get_animations_info
  L14_2 = L9_2
  L12_2 = L12_2(L13_2, L14_2)
  L12_2 = L12_2.scale
  L12_2 = L12_2 * L1_2
  L11_2.scale = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = A0_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  L13_2 = L10_2.controller
  L11_2(L12_2, L13_2)
  A0_2.skeleton = L10_2
  L11_2 = A0_2.skeleton
  L11_2 = L11_2.controller
  L12_2 = L11_2
  L11_2 = L11_2.StartAnimation
  L13_2 = "Idle"
  L14_2 = true
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = L15_1.is_premium
  L12_2 = A0_2.hero_def
  L12_2 = L12_2.id
  L11_2 = L11_2(L12_2)
  if L11_2 then
    L12_2 = images
    L12_2 = L12_2.scenes
    L12_2 = L12_2.hero_info
    L12_2 = L12_2.stand_gold
    if L12_2 then
      goto lbl_71
    end
  end
  L12_2 = images
  L12_2 = L12_2.scenes
  L12_2 = L12_2.hero_info
  L12_2 = L12_2.stand
  ::lbl_71::
  L4_2.object = L2_2
  L14_2 = L2_2
  L13_2 = L2_2.AddObject
  L15_2 = L0_1.new
  L16_2 = {}
  L17_2 = Sandbox
  L17_2 = L17_2.Sprite
  L17_2 = L17_2()
  L16_2.Image = L12_2
  L18_2 = {}
  L19_2 = 0
  L20_2 = 0
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L16_2.Pos = L18_2
  L16_2[1] = L17_2
  L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L15_2(L16_2)
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L14_2 = L2_2
  L13_2 = L2_2.AddObject
  L15_2 = L10_2.container
  L13_2(L14_2, L15_2)
end

L16_1.load_hero = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.StartAnimation
  L3_2 = "Cheer"
  L4_2 = 1
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.AddAnimation
  L3_2 = "Cheer"
  L4_2 = 1
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.AddAnimation
  L3_2 = "Cheer"
  L4_2 = 1
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.AddAnimation
  L3_2 = "Idle"
  L4_2 = 0
  L1_2(L2_2, L3_2, L4_2)
end

L16_1.on_hero_scene_click_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L12_1.drop_rewards
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L8_1.drop_widget
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
end

L16_1.drop_rewards = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = {}
  A0_2.elements = L1_2
  L1_2 = L3_1.actions
  L1_2 = L1_2.by_name
  L1_2 = L1_2.newbie_offer
  if not L1_2 then
    return
  end
  L2_2 = L3_1.newbie_offer
  L2_2 = L2_2.by_id
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.enable
    if L8_2 then
      L8_2 = {}
      L9_2 = L7_2.id
      L8_2.offer_id = L9_2
      L9_2 = L8_2.offer_id
      L9_2 = L2_2[L9_2]
      L10_2 = L3_1.donate
      L10_2 = L10_2.by_id
      L11_2 = L9_2.product_id
      L10_2 = L10_2[L11_2]
      L11_2 = A0_2.action
      L11_2 = L11_2.unit_id
      L12_2 = {}
      L13_2 = L10_2.id
      L12_2.id = L13_2
      L12_2.def = L10_2
      L13_2 = L14_1
      L14_2 = L13_2
      L13_2 = L13_2.get_localized_price
      L15_2 = L10_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.localized_price = L13_2
      L13_2 = L10_2.gems
      L12_2.vip_points = L13_2
      L8_2.donate = L12_2
      L12_2 = L9_2.benefit
      L8_2.benefit = L12_2
      L12_2 = {}
      L13_2 = L3_1.units
      L13_2 = L13_2.by_id
      L13_2 = L13_2[L11_2]
      L13_2 = L13_2.soul_stone_id
      L12_2.id = L13_2
      L12_2.soul_id = L11_2
      L13_2 = L9_2.quantum_count
      L12_2.amount = L13_2
      L13_2 = L2_1.reward_type
      L13_2 = L13_2.item
      L12_2.type = L13_2
      L8_2.item = L12_2
      L12_2 = L8_2.offer_id
      L12_2 = L2_2[L12_2]
      L12_2 = L12_2.rewards
      L12_2 = L12_2.by_day_sorted
      L13_2 = {}
      L14_2 = ipairs
      L15_2 = L12_2
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      for L17_2, L18_2 in L14_2, L15_2, L16_2 do
        L19_2 = next
        L20_2 = L13_2
        L19_2 = L19_2(L20_2)
        if L19_2 then
          L19_2 = false
          L20_2 = ipairs
          L21_2 = L13_2
          L20_2, L21_2, L22_2 = L20_2(L21_2)
          for L23_2, L24_2 in L20_2, L21_2, L22_2 do
            L25_2 = L24_2.type
            L26_2 = L18_2.type
            if L25_2 == L26_2 then
              L25_2 = L24_2.subtype
              L26_2 = L18_2.subtype
              if L25_2 == L26_2 then
                L25_2 = L24_2.amount
                L26_2 = L18_2.count
                L25_2 = L25_2 + L26_2
                L24_2.amount = L25_2
                L19_2 = true
                break
              end
            end
          end
          if L19_2 == false then
            L20_2 = table
            L20_2 = L20_2.insert
            L21_2 = L13_2
            L22_2 = {}
            L23_2 = L18_2.type
            L22_2.type = L23_2
            L23_2 = L18_2.subtype
            L22_2.subtype = L23_2
            L23_2 = L18_2.count
            L22_2.amount = L23_2
            L20_2(L21_2, L22_2)
            L20_2 = L18_2.type
            L21_2 = L2_1.newbie_offer_reward
            L21_2 = L21_2.action_quantum
            if L20_2 == L21_2 then
              L20_2 = L13_2[L17_2]
              L21_2 = L3_1.units
              L21_2 = L21_2.by_id
              L21_2 = L21_2[L11_2]
              L21_2 = L21_2.soul_stone_id
              L20_2.id = L21_2
            end
          end
        else
          L19_2 = table
          L19_2 = L19_2.insert
          L20_2 = L13_2
          L21_2 = {}
          L22_2 = L18_2.type
          L21_2.type = L22_2
          L22_2 = L18_2.subtype
          L21_2.subtype = L22_2
          L22_2 = L18_2.count
          L21_2.amount = L22_2
          L19_2(L20_2, L21_2)
          L19_2 = L18_2.type
          L20_2 = L2_1.newbie_offer_reward
          L20_2 = L20_2.action_quantum
          if L19_2 == L20_2 then
            L19_2 = L13_2[L17_2]
            L20_2 = L3_1.units
            L20_2 = L20_2.by_id
            L20_2 = L20_2[L11_2]
            L20_2 = L20_2.soul_stone_id
            L19_2.id = L20_2
          end
        end
      end
      L8_2.daily_rewards = L13_2
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = A0_2.elements
      L16_2 = L8_2
      L14_2(L15_2, L16_2)
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = A0_2.elements
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.donate
    L2_3 = L2_3.def
    L2_3 = L2_3.price
    L3_3 = A1_3.donate
    L3_3 = L3_3.def
    L3_3 = L3_3.price
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "products_scroll"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = A0_2.elements
  L4_2.elements_list = L5_2
  L4_2.window = A0_2
  
  function L5_2(A0_3)
    local L1_3
    L1_3 = A0_3.elements_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L4_2.getItemsCount = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.elements_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L4_2.getItemData = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/newbie_offer/offer_cell.layout"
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
    L6_3 = "buy"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L4_3
    L4_3 = L4_3.eventMouseButtonClick
    
    function L6_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_mouse_clicked
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L4_3(L5_3, L6_3)
    return L3_3
  end
  
  L4_2.createWidget = L5_2
  
  function L5_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.update_cell
      L6_3 = A1_3
      L7_3 = A2_3
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L4_2.updateWidget = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L3_2
    L3_3 = L2_3
    L2_3 = L2_3.scrollToWidget
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L3_3 = A0_3
    L2_3 = A0_3.getItemData
    L4_3 = L3_2
    L5_3 = L4_3
    L4_3 = L4_3.getIndexByWidget
    L6_3 = A1_3
    L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.on_purchase_item
    L5_3 = L2_3
    L6_3 = A1_3
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L4_2.on_mouse_clicked = L5_2
  L3_2.delegate = L4_2
end

L16_1.fill_data = L17_1

function L17_1(A0_2)
  local L1_2
end

L16_1.update_progress = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "benefit"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["newbie_offer.benefit"]
  L5_2 = A0_2.elements
  L5_2 = L5_2[1]
  L5_2 = L5_2.benefit
  L3_2.count = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_caption"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L9_1.get_item_name
  L4_2 = A0_2.elements
  L4_2 = L4_2[1]
  L4_2 = L4_2.item
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
end

L16_1.update_data = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L3_2 = 36
  L4_2 = 6
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L9_1.get_item_name
  L7_2 = A2_2.item
  L7_2 = L7_2.id
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_1.fill_layout
  L7_2 = L5_2
  L8_2 = A2_2.item
  L6_2(L7_2, L8_2)
  L6_2 = L4_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.donate
  L7_2 = A2_2.donate
  L7_2 = L7_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2
  L6_2 = L6_2.gems_all
  L6_2 = L6_2(L7_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "gems_all_tb"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_1.int_to_string
  L9_2 = L6_2
  L8_2 = L8_2(L9_2)
  L9_2 = TRSTR
  L9_2 = L9_2.icon_gems
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "future_reward_lbl"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["newbie_offer.future_reward"]
  L11_2 = L3_1.newbie_offer
  L11_2 = L11_2.by_id
  L12_2 = A2_2.offer_id
  L11_2 = L11_2[L12_2]
  L11_2 = L11_2.rewards
  L11_2 = L11_2.by_day_sorted
  L11_2 = #L11_2
  L9_2.amount = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "vip_points"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["vip_shop.base_gems_format"]
  L11_2 = A2_2.donate
  L11_2 = L11_2.vip_points
  L9_2.points = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L7_2 = A2_2.donate
  L7_2 = L7_2.localized_price
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "buy"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.caption = L7_2
  L8_2 = A2_2.daily_rewards
  if L8_2 then
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "rewards_panel"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = math
    L9_2 = L9_2.max
    L10_2 = L8_2.size
    L10_2 = L10_2.width
    L11_2 = A2_2.daily_rewards
    L11_2 = #L11_2
    L11_2 = 50 * L11_2
    L10_2 = L10_2 - L11_2
    L10_2 = L10_2 / 2
    L11_2 = 1
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = ipairs
    L11_2 = A2_2.daily_rewards
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.type
      L16_2 = L2_1.newbie_offer_reward
      L16_2 = L16_2.action_quantum
      if L15_2 == L16_2 then
        L16_2 = L8_2
        L15_2 = L8_2.createWidgetS
        L17_2 = MyGUI
        L17_2 = L17_2.WidgetStyle
        L17_2 = L17_2.Overlapped
        L18_2 = "ItemWidget"
        L19_2 = "nx_item_51x46"
        L20_2 = MyGUI
        L20_2 = L20_2.IntCoord
        L21_2 = L13_2 - 1
        L21_2 = L21_2 * 50
        L21_2 = L9_2 + L21_2
        L22_2 = L4_2
        L23_2 = 51
        L24_2 = 46
        L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
        L21_2 = MyGUI
        L21_2 = L21_2.Align
        L21_2 = L21_2()
        L22_2 = ""
        L23_2 = "item_container"
        L24_2 = L13_2
        L23_2 = L23_2 .. L24_2
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
        L16_2 = L5_1.fill_layout
        L17_2 = L15_2
        L18_2 = L14_2
        L16_2(L17_2, L18_2)
        L15_2.inheritsPick = false
        L17_2 = L15_2
        L16_2 = L15_2.eventMouseButtonPressed
        
        function L18_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.show_info_popup
          L3_3 = A0_3
          L4_3 = L14_2
          L1_3(L2_3, L3_3, L4_3)
        end
        
        L16_2(L17_2, L18_2)
      else
        L15_2 = L14_2.type
        L16_2 = L2_1.newbie_offer_reward
        L16_2 = L16_2.resource
        if L15_2 == L16_2 then
          L16_2 = L8_2
          L15_2 = L8_2.createWidgetS
          L17_2 = MyGUI
          L17_2 = L17_2.WidgetStyle
          L17_2 = L17_2.Overlapped
          L18_2 = "ItemWidget"
          L19_2 = "nx_item_51x46"
          L20_2 = MyGUI
          L20_2 = L20_2.IntCoord
          L21_2 = L13_2 - 1
          L21_2 = L21_2 * 50
          L21_2 = L9_2 + L21_2
          L22_2 = L4_2 + 5
          L23_2 = 40
          L24_2 = 35
          L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
          L21_2 = MyGUI
          L21_2 = L21_2.Align
          L21_2 = L21_2()
          L22_2 = ""
          L23_2 = "item_container"
          L24_2 = L13_2
          L23_2 = L23_2 .. L24_2
          L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
          L17_2 = L15_2
          L16_2 = L15_2.findSkinWidget
          L18_2 = "x_value"
          L16_2 = L16_2(L17_2, L18_2)
          if L16_2 then
            L17_2 = L16_2.position
            L17_2.top = 22
            L16_2.position = L17_2
          end
          L15_2.inheritsPick = false
          L18_2 = L15_2
          L17_2 = L15_2.eventMouseButtonPressed
          
          function L19_2(A0_3)
            local L1_3, L2_3, L3_3, L4_3
            L1_3 = A0_2
            L2_3 = L1_3
            L1_3 = L1_3.show_info_popup
            L3_3 = A0_3
            L4_3 = L14_2
            L1_3(L2_3, L3_3, L4_3)
          end
          
          L17_2(L18_2, L19_2)
          L17_2 = L5_1.resource_cell
          L18_2 = L15_2
          L19_2 = {}
          L20_2 = L14_2.amount
          L19_2.amount = L20_2
          L20_2 = L14_2.subtype
          L19_2.resource_name = L20_2
          L17_2(L18_2, L19_2)
        else
          L15_2 = L14_2.type
          L16_2 = L2_1.newbie_offer_reward
          L16_2 = L16_2.chest
          if L15_2 == L16_2 then
            L16_2 = L8_2
            L15_2 = L8_2.createWidget
            L17_2 = "ImageWidget"
            L18_2 = "ng_common_icon"
            L19_2 = MyGUI
            L19_2 = L19_2.IntCoord
            L20_2 = L13_2 - 1
            L20_2 = L20_2 * 50
            L20_2 = L9_2 + L20_2
            L21_2 = L4_2
            L22_2 = 51
            L23_2 = 46
            L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
            L20_2 = MyGUI
            L20_2 = L20_2.Align
            L20_2 = L20_2()
            L21_2 = "item_container"
            L22_2 = L13_2
            L21_2 = L21_2 .. L22_2
            L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
            L16_2 = L3_1.chest_types
            L16_2 = L16_2.by_type
            L17_2 = L14_2.subtype
            L16_2 = L16_2[L17_2]
            L17_2 = "icon_chest_"
            L18_2 = L16_2.drop_line
            L17_2 = L17_2 .. L18_2
            L18_2 = images
            L18_2 = L18_2.icons
            L18_2 = L18_2[L17_2]
            L15_2.image = L18_2
            L20_2 = L15_2
            L19_2 = L15_2.eventMouseButtonPressed
            
            function L21_2(A0_3)
              local L1_3, L2_3, L3_3, L4_3
              L1_3 = A0_2
              L2_3 = L1_3
              L1_3 = L1_3.show_info_popup
              L3_3 = A0_3
              L4_3 = L14_2
              L1_3(L2_3, L3_3, L4_3)
            end
            
            L19_2(L20_2, L21_2)
            L20_2 = A1_2
            L19_2 = A1_2.findWidget
            L21_2 = "item_lable"
            L22_2 = L13_2
            L21_2 = L21_2 .. L22_2
            L19_2 = L19_2(L20_2, L21_2)
            if not L19_2 then
              L21_2 = L8_2
              L20_2 = L8_2.createWidget
              L22_2 = "TextWidget"
              L23_2 = "ng_label_14"
              L24_2 = MyGUI
              L24_2 = L24_2.IntCoord
              L25_2 = L9_2 + 37
              L26_2 = L13_2 - 1
              L26_2 = L26_2 * 50
              L25_2 = L25_2 + L26_2
              L26_2 = L3_2
              L27_2 = 15
              L28_2 = 15
              L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
              L25_2 = MyGUI
              L25_2 = L25_2.Align
              L25_2 = L25_2()
              L26_2 = "item_lable"
              L27_2 = L13_2
              L26_2 = L26_2 .. L27_2
              L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
              L19_2 = L20_2
            end
            L20_2 = "x"
            L21_2 = L14_2.amount
            L20_2 = L20_2 .. L21_2
            L19_2.caption = L20_2
            L21_2 = L19_2
            L20_2 = L19_2.setProperty
            L22_2 = "FontName"
            L23_2 = "ng_main_14_ol"
            L20_2(L21_2, L22_2, L23_2)
            L21_2 = L19_2
            L20_2 = L19_2.setProperty
            L22_2 = "TextOutlineColour"
            L23_2 = "#000000"
            L20_2(L21_2, L22_2, L23_2)
          end
        end
      end
    end
  end
  L9_2 = A0_2
  L8_2 = A0_2.fill_stars
  L10_2 = A1_2
  L11_2 = A2_2.offer_id
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "buy"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.enabled = true
end

L16_1.update_cell = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = false
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "timer"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L10_1.timediff_tostring
  L5_2 = A0_2.action
  L5_2 = L5_2.end_at
  L5_2 = L5_2 - L2_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = ipairs
  L4_2 = A0_2.elements
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L14_1
    L9_2 = L8_2
    L8_2 = L8_2.get_localized_price
    L10_2 = L7_2.donate
    L10_2 = L10_2.def
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L7_2.donate
    L9_2 = L9_2.localized_price
    if L9_2 ~= L8_2 then
      L9_2 = L7_2.donate
      L9_2.localized_price = L8_2
      L9_2 = log
      L9_2 = L9_2.info
      L10_2 = "update price"
      L11_2 = L7_2.donate
      L11_2 = L11_2.localized_price
      L9_2(L10_2, L11_2)
      L1_2 = true
    end
  end
  if L1_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "products_scroll"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2
    L3_2 = L3_2.redrawAllItems
    L3_2(L4_2)
  end
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "newbie_offer"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
    return
  end
end

L16_1.update = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L3_1.newbie_offer
  L3_2 = L3_2.by_id
  L4_2 = A1_2.offer_id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.product_id
  L4_2 = L4_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = "newbie_offer"
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L6_2 = log
    L6_2 = L6_2.debug
    L7_2 = "action not active"
    L6_2(L7_2)
    return
  end
  L6_2 = L3_1.donate
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L3_2]
  L8_2 = A0_2
  L7_2 = A0_2.start_thread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L12_1.purchas_item_select
    L1_3 = L6_2
    L2_3 = A0_2
    L3_3 = A2_2
    L4_3 = true
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
      L0_3 = require
      L1_3 = "window.newbie_offer.rewards_modal"
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L1_3 = L1_3()
      L3_3 = L1_3
      L2_3 = L1_3.show
      L2_3(L3_3)
    end
  end
  
  L7_2(L8_2, L9_2)
end

L16_1.on_purchase_item = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = assert
  L2_2 = tonumber
  L4_2 = A0_2
  L3_2 = A0_2.getUserString
  L5_2 = "MaxHeight"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2.textSize
  L3_2 = A0_2.size
  L4_2 = false
  while true do
    L5_2 = L2_2.width
    L6_2 = L3_2.width
    if not (L5_2 > L6_2) then
      L5_2 = L2_2.height
      L6_2 = L3_2.height
    end
    if not (L5_2 > L6_2) or L4_2 then
      break
    end
    L5_2 = L3_2.height
    L5_2 = L5_2 + 10
    L3_2.height = L5_2
    L5_2 = L3_2.height
    if L1_2 <= L5_2 then
      L3_2.height = L1_2
      L4_2 = true
    end
    A0_2.size = L3_2
    L2_2 = A0_2.textSize
  end
  L5_2 = L2_2.width
  L6_2 = L3_2.width
  if L5_2 <= L6_2 then
    L5_2 = L2_2.height
    L6_2 = L3_2.height
    if L5_2 < L6_2 then
      L5_2 = L2_2.height
      L3_2.height = L5_2
      A0_2.size = L3_2
    end
  end
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2.info_popup
  L5_2 = L3_2
  L4_2 = L3_2.get_baloon_pos
  L6_2 = A1_2.absoluteRect
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "descr"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "gift_descr"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = false
  L8_2 = A2_2.type
  L9_2 = L2_1.newbie_offer_reward
  L9_2 = L9_2.action_quantum
  if L8_2 == L9_2 then
    L8_2 = L3_1.units
    L8_2 = L8_2.by_id
    L9_2 = A0_2.action
    L9_2 = L9_2.unit_id
    L8_2 = L8_2[L9_2]
    L8_2 = L8_2.soul_stone_id
    L9_2 = L9_1.get_item_name
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L5_2.caption = L9_2
    L9_2 = L9_1.get_item_descr
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L6_2.caption = L9_2
  else
    L8_2 = A2_2.type
    L9_2 = L2_1.newbie_offer_reward
    L9_2 = L9_2.chest
    if L8_2 == L9_2 then
      L8_2 = TRSTR
      L8_2 = L8_2["newbie_offer.chest"]
      L5_2.caption = L8_2
      L8_2 = TRSTR
      L9_2 = "chest."
      L10_2 = A2_2.subtype
      L11_2 = ".name"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L8_2 = L8_2[L9_2]
      L6_2.caption = L8_2
    else
      L8_2 = A2_2.type
      L9_2 = L2_1.newbie_offer_reward
      L9_2 = L9_2.resource
      if L8_2 == L9_2 then
        L8_2 = TRSTR
        L9_2 = A2_2.subtype
        L8_2 = L8_2[L9_2]
        L5_2.caption = L8_2
        L8_2 = TRSTR
        L9_2 = A2_2.subtype
        L10_2 = ".descr"
        L9_2 = L9_2 .. L10_2
        L8_2 = L8_2[L9_2]
        L6_2.caption = L8_2
      end
    end
  end
  L8_2 = L17_1
  L9_2 = L6_2
  L8_2(L9_2)
  L8_2 = L6_2.top
  L9_2 = L6_2.height
  L8_2 = L8_2 + L9_2
  L8_2 = L8_2 + 10
  L10_2 = L3_2
  L9_2 = L3_2.show
  L12_2 = L3_2
  L11_2 = L3_2.resize
  L13_2 = 0
  L15_2 = L3_2
  L14_2 = L3_2.findWidget
  L16_2 = "content"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2 = L14_2.height
  L14_2 = L8_2 - L14_2
  L15_2 = L4_2
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
end

L16_1.show_info_popup = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.info_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.skill_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L16_1.on_close = L18_1
return L16_1
