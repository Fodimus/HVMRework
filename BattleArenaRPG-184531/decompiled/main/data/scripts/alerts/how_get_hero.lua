local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.hero_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.shop"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.actions.special_actions"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.unit_utils"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "how_get_hero"
L13_1.parent_visible = true

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/alerts/how_to_get_window.layout"
  L2_2 = assert
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L2_2 = L2_2(L3_2)
  A0_2.hero = L2_2
end

L13_1._init = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L4_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L9_1.get_shop
  L5_2 = L2_2
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L4_2.category
  if L5_2 == "collection" then
    return
  end
  L6_2 = L4_2
  L5_2 = L4_2.is_unlocked
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_summoned
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      goto lbl_25
    end
  end
  do return end
  ::lbl_25::
  L6_2 = L4_2
  L5_2 = L4_2.get_items
  L7_2 = L3_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
  end
  if not L6_2 then
    return
  end
  L7_2 = L4_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.pvp_arena
  L8_2 = L7_2
  L7_2 = L7_2.get_current_league_level
  L9_2 = L3_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = ipairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = L13_2
    L14_2 = L13_2.get_id
    L14_2 = L14_2(L15_2)
    if L14_2 == A1_2 then
      L15_2 = L13_2
      L14_2 = L13_2.is_out_of_stock
      L14_2 = L14_2(L15_2)
      if not L14_2 then
        L15_2 = L13_2
        L14_2 = L13_2.get_unlock_level
        L14_2 = L14_2(L15_2)
        if not L14_2 then
          L14_2 = 0
        end
        if L8_2 >= L14_2 then
          L14_2 = true
          return L14_2
        end
      end
    end
  end
end

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L9_1.foreach_shop
  L2_2 = L4_1.instance
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L14_1
    L6_2 = L4_2
    L7_2 = A0_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      return L4_2
    end
  end
end

L13_1.get_shop = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.def
  L3_2 = L3_2.soul_stone
  L4_2 = L3_2.id
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "button_shop"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "advice_shop"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.get_shop
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = L9_1.get_shop
    L9_2 = L1_2
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L8_2 = L8_2.category
    A0_2.category = L8_2
    L8_2 = L9_1.get_shop_id
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    A0_2.shop_id = L8_2
    L5_2.visible = true
    L6_2.visible = true
    L8_2 = "#ffea70"
    L9_2 = TRSTR
    L10_2 = "alert.how_get.available_in_"
    L11_2 = A0_2.category
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L8_2 = L8_2 .. L9_2
    L6_2.caption = L8_2
    L9_2 = A0_2
    L8_2 = A0_2.resize_window
    L10_2 = L5_2.height
    L8_2(L9_2, L10_2)
  else
    L5_2.visible = false
    L6_2.visible = false
  end
end

L13_1.fill_shops = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "button_action"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advice_action"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.visible = true
  L2_2.visible = true
  L3_2 = "#ffea70"
  L4_2 = TRSTR
  L4_2 = L4_2["how_to_get_quantum.hero_pack"]
  L3_2 = L3_2 .. L4_2
  L2_2.caption = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.resize_window
  L5_2 = L1_2.height
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "button_shop"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.visible
  if not L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "button_action_block"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2.position
    L6_2 = L5_2.top
    L7_2 = L1_2.height
    L6_2 = L6_2 + L7_2
    L5_2.top = L6_2
    L4_2.position = L5_2
  end
end

L13_1.set_action = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L10_1[A0_2]
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get
    return L3_2(L4_2)
  end
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = A0_2
  L6_2 = A1_2
  return L3_2(L4_2, L5_2, L6_2)
end

L13_1.get_action_info = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  A0_2.action = nil
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L13_1.get_action_info
  L5_2 = "hero_packs"
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L13_1.get_action_info
  L6_2 = "high_hero_packs"
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L13_1.get_action_info
  L7_2 = "newbie_offer"
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L13_1.get_action_info
  L8_2 = "newbie_offer_alternate"
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L13_1.get_action_info
  L9_2 = "type_s"
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L13_1.get_action_info
  L10_2 = "artifact"
  L11_2 = L3_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L13_1.get_action_info
  L11_2 = "hero_event"
  L12_2 = L3_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L2_2.def
  L11_2 = L11_2.soul_stone
  L12_2 = L11_2.id
  L13_2 = L10_2.active
  if L13_2 then
    L13_2 = L10_2.current_season
    L13_2 = L13_2.hero_id
    if L13_2 then
      L14_2 = A0_2.hero
      L14_2 = L14_2.id
      if L13_2 == L14_2 then
        A0_2.action = "hero_event"
        L15_2 = A0_2
        L14_2 = A0_2.set_action
        L14_2(L15_2)
        return
      end
    end
  end
  L13_2 = L4_2.active
  if not L13_2 then
    L13_2 = L5_2.active
    if not L13_2 then
      L13_2 = L6_2.active
      if not L13_2 then
        L13_2 = L8_2.active
        if not L13_2 then
          L13_2 = L9_2.active
          if not L13_2 then
            L13_2 = L7_2.active
            if not L13_2 then
              L13_2 = L7_2.subscription
              if not L13_2 then
                goto lbl_167
              end
            end
          end
        end
      end
    end
  end
  L13_2 = nil
  L14_2 = L4_2.active
  if L14_2 then
    L14_2 = L4_2.sale_def
    L13_2 = L14_2 or L13_2
    if L14_2 then
      L14_2 = L4_2.sale_def
      L13_2 = L14_2.item_id
    end
    if L13_2 == L12_2 then
      A0_2.action = "pack"
      L15_2 = A0_2
      L14_2 = A0_2.set_action
      L14_2(L15_2)
      return
    end
  end
  L14_2 = L5_2.active
  if L14_2 then
    L14_2 = L5_2.def
    L13_2 = L14_2.item_id
    if L13_2 == L12_2 then
      A0_2.action = "high_pack"
      L15_2 = A0_2
      L14_2 = A0_2.set_action
      L14_2(L15_2)
      return
    end
  end
  L14_2 = L6_2.active
  if L14_2 then
    L14_2 = L4_1.instance
    L14_2 = L14_2.model
    L14_2 = L14_2.actions
    L14_2 = L14_2.newbie_offer
    L14_2 = L14_2.unit_id
    L15_2 = L1_2.model
    L15_2 = L15_2.heroes
    L15_2 = L15_2[L14_2]
    L16_2 = L15_2.def
    L13_2 = L16_2.soul_stone_id
    if L13_2 == L12_2 then
      A0_2.action = "newbie"
      L17_2 = A0_2
      L16_2 = A0_2.set_action
      L16_2(L17_2)
      return
    end
  end
  L14_2 = L7_2.active
  if not L14_2 then
    L14_2 = L7_2.subscription
    if not L14_2 then
      goto lbl_139
    end
  end
  L14_2 = L4_1.instance
  L14_2 = L14_2.model
  L14_2 = L14_2.actions
  L14_2 = L14_2.newbie_offer_alternate
  L13_2 = L14_2.soul_stone
  if L13_2 == L12_2 then
    A0_2.action = "newbie_alternate"
    L15_2 = A0_2
    L14_2 = A0_2.set_action
    L14_2(L15_2)
    return
  end
  ::lbl_139::
  L14_2 = L8_2.active
  if L14_2 then
    L14_2 = L8_2.sale_def
    L13_2 = L14_2 or L13_2
    if L14_2 then
      L14_2 = L8_2.sale_def
      L13_2 = L14_2.item_id
    end
    if L13_2 == L12_2 then
      A0_2.action = "type_s"
      L15_2 = A0_2
      L14_2 = A0_2.set_action
      L14_2(L15_2)
      return
    end
  end
  L14_2 = L9_2.active
  if L14_2 then
    L14_2 = L9_2.sale_def
    L13_2 = L14_2 or L13_2
    if L14_2 then
      L14_2 = L9_2.sale_def
      L13_2 = L14_2.item_id
    end
    if L13_2 == L12_2 then
      A0_2.action = "artifact"
      L15_2 = A0_2
      L14_2 = A0_2.set_action
      L14_2(L15_2)
      return
    end
  end
  ::lbl_167::
end

L13_1.fill_actions = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "evo_progress"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "evo_progress_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_stones
  L6_2 = A0_2.hero
  L6_2 = L6_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_required_soul_stones
  L5_2 = L5_2(L6_2)
  L2_2.progressRange = L5_2
  L2_2.progressPosition = L4_2
  L6_2 = L7_1.int_to_string
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L7_2 = "/"
  L8_2 = L7_1.int_to_string
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L6_2 = L6_2 .. L7_2 .. L8_2
  L3_2.caption = L6_2
end

L13_1.fill_progress = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "get_info"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["alert.how_get.available_in_chest_format"]
  L5_2 = A0_2.hero
  L5_2 = L5_2.get_level
  L3_2.level = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_arena_advice
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_guild_advice
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_eq_arena_advice
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_spaceport_advice
  L1_2(L2_2)
end

L13_1.setup_advices = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "pvp"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "button_pvp"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = L1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advice_pvp"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = L1_2
end

L13_1.setup_arena_advice = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "equality_arena"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.equality_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_season_heroes
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.hero
  L5_2 = L5_2.id
  L6_2 = L3_2.active
  if L6_2 then
    L6_2 = L0_1.is_element_in_table
    L7_2 = L4_2
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "button_eq_arena_block"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = L6_2
  if not L6_2 then
    L9_2 = A0_2
    L8_2 = A0_2.resize_window
    L10_2 = L7_2.height
    L10_2 = -L10_2
    L8_2(L9_2, L10_2)
    L8_2 = {}
    L9_2 = "button_guild_block"
    L10_2 = "button_arena_block"
    L11_2 = "button_arsenal_block"
    L12_2 = "button_shop_block"
    L13_2 = "button_action_block"
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L8_2[3] = L11_2
    L8_2[4] = L12_2
    L8_2[5] = L13_2
    L10_2 = A0_2
    L9_2 = A0_2.switch_widgets
    L11_2 = L8_2
    L12_2 = L7_2.height
    L12_2 = -L12_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

L13_1.setup_eq_arena_advice = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "button_guild_block"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L4_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L4_2 = L3_2
    L3_2 = L3_2.check_area_unlock
    L5_2 = "guild"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L4_1.instance
    L4_2 = L4_2.guild
    L5_2 = L4_2
    L4_2 = L4_2.is_joined
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "advice_guild"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "button_guild"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.enabled = L3_2
    L5_2.enabled = L3_2
    if L4_2 then
      L6_2 = TRSTR
      L6_2 = L6_2["how_get_hero.advice.ask_item"]
      L5_2.caption = L6_2
    else
      L6_2 = TRSTR
      L6_2 = L6_2["how_get_hero.advice.guild"]
      L5_2.caption = L6_2
    end
  else
    L3_2 = L2_2.height
    L3_2 = -L3_2
    L5_2 = A0_2
    L4_2 = A0_2.resize_window
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L2_2.visible = false
    L4_2 = {}
    L5_2 = "button_arena_block"
    L6_2 = "button_arsenal_block"
    L7_2 = "button_action_block"
    L8_2 = "button_shop_block"
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L4_2[3] = L7_2
    L4_2[4] = L8_2
    L6_2 = A0_2
    L5_2 = A0_2.switch_widgets
    L7_2 = L4_2
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L13_1.setup_guild_advice = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "spaceport"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "button_spaceport"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = L1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advice_spaceport"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = L1_2
end

L13_1.setup_spaceport_advice = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_stones
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.stones_available = L1_2
end

L13_1.setup_stone = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2
  L2_2 = A1_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = nil
  L3_2 = L12_1.is_legend
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L3_1.item_category_types
    L2_2 = L3_2.legend_common_soul_stone
  else
    L3_2 = L12_1.is_premium
    L4_2 = A0_2.hero
    L4_2 = L4_2.id
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = L3_1.item_category_types
      L2_2 = L3_2.common_soul_stone
    else
      return
    end
  end
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = ipairs
  L5_2 = L2_1
  L6_2 = L5_2
  L5_2 = L5_2.get_items_by_category
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L3_2
    L9_2 = L3_2.get_items_count
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    if 0 < L9_2 then
      L9_2 = L0_1.is_element_in_table
      L10_2 = A0_2.hero
      L10_2 = L10_2.tags
      L11_2 = L8_2.tag
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L9_2 = L8_2.id
        return L9_2
      end
    end
  end
end

L13_1.get_common_soul_stone_id = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_common_soul_stone_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.exchange_item_id = L2_2
  L2_2 = A0_2.exchange_item_id
  if not L2_2 then
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "button_exchange_block"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L4_2 = A0_2
  L3_2 = A0_2.resize_window
  L5_2 = L2_2.height
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.advice_h
  if not L3_2 then
    L3_2 = 5
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "button_action_block"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.advice_h
  if not L5_2 then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "button_action"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2.visible
    if L5_2 then
      L5_2 = MyGUI
      L5_2 = L5_2.IntPoint
      L6_2 = L4_2.left
      L7_2 = L3_2
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.position = L5_2
      L5_2 = L4_2.height
      L3_2 = L3_2 + L5_2
    end
  end
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L2_2.left
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.position = L5_2
  L5_2 = A0_2.advice_h
  if L5_2 then
    L5_2 = A0_2.advice_h
    L6_2 = L2_2.height
    L5_2 = L5_2 + L6_2
    A0_2.advice_h = L5_2
  end
end

L13_1.setup_common_soul_stone_exchange = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A1_2.size
  L4_2 = L3_2.height
  L4_2 = L4_2 + A2_2
  L3_2.height = L4_2
  A1_2.size = L3_2
end

L13_1.resize_widget = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.resize_widget
  L4_2 = A0_2.root
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.resize_widget
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "client_bg_right"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.resize_widget
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "advice_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.center_root
  L2_2(L3_2)
end

L13_1.resize_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.notification_popup = L1_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L8_1.fill_layout
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "hero_cell"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = L8_1.fill_reward
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "hero_cell"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.hero
    L4_2 = L4_2.id
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_progress
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_stone
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_shops
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_wnd_state
  L2_2(L3_2)
  L2_2 = A0_2._wnd_state
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.setup_advices
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.fill_actions
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_common_soul_stone_exchange
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_soulstone_sale
  L2_2(L3_2)
end

L13_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_stones
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.stones_available
  if L2_2 ~= L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.setup_soulstone_sale_scroll
    L5_2 = false
    L3_2(L4_2, L5_2)
    L3_2 = L1_2.model
    L3_2 = L3_2.heroes
    L4_2 = A0_2.hero
    L4_2 = L4_2.id
    L3_2 = L3_2[L4_2]
    L5_2 = A0_2
    L4_2 = A0_2.setup_stone
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.fill_progress
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.setup_advices
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.fill_shops
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.fill_actions
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.setup_common_soul_stone_exchange
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.setup_soulstone_sale_scroll
    L6_2 = A0_2.soulstone_sale_panel
    if L6_2 then
      L6_2 = A0_2.soulstone_sale_panel
      L6_2 = L6_2.root
      L6_2 = L6_2.visible
    end
    L4_2(L5_2, L6_2)
  end
end

L13_1.on_show_modal = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "window.shop.shop_base_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.get_market_modal
  L2_2 = A0_2.category
  L3_2 = A0_2.shop_id
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L13_1.on_button_shop_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.action
  if L1_2 == "hero_event" then
    L1_2 = require
    L2_2 = "ui.scene_manager"
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.drop_modals
    L2_2(L3_2)
    L2_2 = A0_2.action
    L2_2 = L10_1[L2_2]
    L4_2 = L2_2
    L3_2 = L2_2.on_click
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = nil
  L2_2 = A0_2.action
  if L2_2 == "pack" then
    L2_2 = require
    L3_2 = "window.actions.hero_packs"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2()
    L1_2 = L2_2
  else
    L2_2 = A0_2.action
    if L2_2 == "high_pack" then
      L2_2 = require
      L3_2 = "window.actions.high_hero_packs"
      L2_2 = L2_2(L3_2)
      L2_2 = L2_2()
      L1_2 = L2_2
    else
      L2_2 = A0_2.action
      if L2_2 == "newbie" then
        L2_2 = require
        L3_2 = "window.newbie_offer.subscriptions_window"
        L2_2 = L2_2(L3_2)
        L2_2 = L2_2()
        L1_2 = L2_2
      else
        L2_2 = A0_2.action
        if L2_2 == "newbie_alternate" then
          L2_2 = require
          L3_2 = "window.newbie_offer.newbie_offer_alternate_modal"
          L2_2 = L2_2(L3_2)
          L2_2 = L2_2()
          L1_2 = L2_2
        else
          L2_2 = A0_2.action
          if L2_2 == "type_s" then
            L2_2 = require
            L3_2 = "window.actions.hero_packs"
            L2_2 = L2_2(L3_2)
            L3_2 = "type_s"
            L2_2 = L2_2(L3_2)
            L1_2 = L2_2
          else
            L2_2 = A0_2.action
            if L2_2 == "artifact" then
              L2_2 = require
              L3_2 = "window.actions.artifact_action_hero_packs"
              L2_2 = L2_2(L3_2)
              L3_2 = "artifact"
              L2_2 = L2_2(L3_2)
              L1_2 = L2_2
            end
          end
        end
      end
    end
  end
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L13_1.on_button_action_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.exchange_item_id
  if not L1_2 then
    return
  end
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.hero
  L4_2 = L4_2.soul_stone_id
  L6_2 = L2_2
  L5_2 = L2_2.get_stones_for_evolve
  L5_2 = L5_2(L6_2)
  L3_2.need_stones = L5_2
  L5_2 = L1_2.model
  L5_2 = L5_2.inventory
  L6_2 = L5_2
  L5_2 = L5_2.get_items_count
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.amount = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.close
  L5_2(L6_2)
  L5_2 = require
  L6_2 = "window.inventory.exchange_quantum_modal"
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L7_2 = A0_2.exchange_item_id
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.show
  L6_2(L7_2)
end

L13_1.on_button_exchange_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "window.chest.chests_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L1_2.chests
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    if L8_2 == "heroes" then
      L8_2 = L7_2.chest_w
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "buy_pack"
      L8_2 = L8_2(L9_2, L10_2)
      L2_2 = L8_2
      L8_2 = L4_1.instance
      L8_2 = L8_2.advisor
      L9_2 = L8_2
      L8_2 = L8_2.show_btn_advise
      L10_2 = L2_2
      L8_2(L9_2, L10_2)
    end
  end
end

L13_1.on_button_arsenal_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "pvp"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L5_1
    L3_2 = L2_2
    L2_2 = L2_2.present
    L4_2 = "ArenaScene"
    L2_2(L3_2, L4_2)
    L2_2 = L5_1.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.get_fight_rect
    L2_2 = L2_2(L3_2)
    L3_2 = L4_1.instance
    L3_2 = L3_2.advisor
    L4_2 = L3_2
    L3_2 = L3_2.show_advise
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L13_1.on_button_pvp_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "guild"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = require
    L3_2 = "window.guild.guild_modal"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2()
    L3_2 = L2_2.check_and_show_window
    L3_2()
    L3_2 = L4_1.instance
    L3_2 = L3_2.guild
    L4_2 = L3_2
    L3_2 = L3_2.is_joined
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = L5_1.current_scene
      L3_2 = L3_2.top_modal
      L4_2 = L3_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "ask_button"
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L5_2 = L4_1.instance
        L5_2 = L5_2.advisor
        L6_2 = L5_2
        L5_2 = L5_2.show_btn_advise
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L13_1.on_button_guild_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "spaceport"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L5_1
    L3_2 = L2_2
    L2_2 = L2_2.present
    L4_2 = "SpaceportScene"
    L2_2(L3_2, L4_2)
  end
end

L13_1.on_button_spaceport_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.check_area_unlock
  L4_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "button_"
  L8_2 = A1_2
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L2_2 then
    L6_2 = A0_2.notification_popup
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = L5_2
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["stageselect.available_on_level"]
    L10_2.level = L4_2
    L10_2[1] = L11_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L13_1.show_locked_popup = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.show_locked_popup
  L3_2 = "pvp"
  L1_2(L2_2, L3_2)
end

L13_1.on_button_arena_block_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.show_locked_popup
  L3_2 = "guild"
  L1_2(L2_2, L3_2)
end

L13_1.on_button_guild_block_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.show_locked_popup
  L3_2 = "spaceport"
  L1_2(L2_2, L3_2)
end

L13_1.on_button_spaceport_block_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = pairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = MyGUI
      L9_2 = L9_2.IntPoint
      L10_2 = L8_2.left
      L11_2 = L8_2.top
      L11_2 = L11_2 - A2_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.position = L9_2
    end
  end
end

L13_1.switch_widgets = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "equality_arena"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = application
    L4_2 = L4_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.AddThread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = require
      L1_3 = "ui.scene_manager"
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3.current_scene
      if L1_3 then
        L1_3 = L0_3.current_scene
        L1_3 = L1_3.name
        if L1_3 == "EqualityArenaScene" then
          L1_3 = L0_3.current_scene
          L2_3 = L1_3
          L1_3 = L1_3.drop_modals
          L1_3(L2_3)
          L1_3 = require
          L2_3 = "window.equality_arena.season_packs"
          L1_3 = L1_3(L2_3)
          L2_3 = A0_2.hero
          L2_3 = L2_3.id
          L1_3 = L1_3(L2_3)
          L3_3 = L1_3
          L2_3 = L1_3.show
          L2_3(L3_3)
        else
          L1_3 = L0_3.current_scene
          L2_3 = L1_3
          L1_3 = L1_3.drop_modals
          L1_3(L2_3)
          L2_3 = L0_3
          L1_3 = L0_3.present
          L3_3 = "EqualityArenaScene"
          L1_3(L2_3, L3_3)
          L1_3 = require
          L2_3 = "window.equality_arena.season_packs"
          L1_3 = L1_3(L2_3)
          L2_3 = A0_2.hero
          L2_3 = L2_3.id
          L1_3 = L1_3(L2_3)
          L3_3 = L1_3
          L2_3 = L1_3.show
          L2_3(L3_3)
        end
      end
    end
    
    L4_2(L5_2, L6_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.close
  L4_2(L5_2)
end

L13_1.on_button_eq_arena_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L12_1.is_drop_unlocked
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    A0_2._wnd_state = "drop_locked"
    L4_2 = A0_2
    L3_2 = A0_2.fill_lock_drop_info
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.fill_drop_locked_events
    L3_2(L4_2)
  end
end

L13_1.check_wnd_state = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L13_1.get_action_info
  L2_2 = "hero_event"
  L3_2 = now
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L1_2.current_season
    L2_2 = L2_2.hero_id
    if L2_2 then
      L3_2 = A0_2.hero
      L3_2 = L3_2.id
      if L2_2 == L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.set_hero_event_state
        L3_2(L4_2)
      end
    end
  end
end

L13_1.fill_drop_locked_events = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = ""
  L4_2 = L1_2
  L3_2 = L1_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = TRSTR
    L2_2 = L3_2["how_get_hero.soul_stone.descr_unlock"]
  else
    L3_2 = L11_1.get_hero_name
    L4_2 = A0_2.hero
    L4_2 = L4_2.id
    L3_2 = L3_2(L4_2)
    L4_2 = L2_1.units
    L4_2 = L4_2.by_id
    L5_2 = A0_2.hero
    L5_2 = L5_2.id
    L4_2 = L4_2[L5_2]
    if not L4_2 then
      L4_2 = {}
    end
    L5_2 = L4_2.initial_stars
    if not L5_2 then
      L5_2 = 1
    end
    L6_2 = L2_1.evolve_levels
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    if L6_2 then
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["how_get_hero.soul_stone.descr_lock"]
      L10_2 = L6_2.summon_fragments
      L8_2.unlock_count = L10_2
      L8_2.hero = L3_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      if L7_2 then
        goto lbl_48
        L2_2 = L7_2 or L2_2
      end
    end
    L2_2 = ""
  end
  ::lbl_48::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "get_info"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
end

L13_1.fill_lock_drop_info = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = "button_guild_block"
  L3_2 = "button_arena_block"
  L4_2 = "button_arsenal_block"
  L5_2 = "button_spaceport_block"
  L6_2 = "button_eq_arena_block"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L9_2 = L8_2.height
    L2_2 = L2_2 + L9_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.resize_window
  L5_2 = -L2_2
  L3_2(L4_2, L5_2)
  A0_2.action = "hero_event"
  L4_2 = A0_2
  L3_2 = A0_2.set_action
  L3_2(L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "button_action_block"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "advice_action"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "#ffea70"
  L6_2 = TRSTR
  L6_2 = L6_2["how_to_get_quantum.hero_event"]
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L3_2.left
  L7_2 = 10
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.position = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "button_shop_block"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "button_shop"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.visible
  if L7_2 then
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L5_2.left
    L9_2 = L3_2.top
    L10_2 = L3_2.height
    L9_2 = L9_2 + L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.position = L7_2
  end
end

L13_1.set_hero_event_state = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.soulstone_sale
  L3_2 = L2_2
  L2_2 = L2_2.can_buy_hero
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if L2_2 then
    L2_2 = require
    L3_2 = "alerts.soulstone_sale_panel"
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    A0_2.soulstone_sale_panel = L2_2
  end
end

L13_1.setup_soulstone_sale = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2
  L6_2 = A0_2.soulstone_sale_panel
  L7_2 = L6_2
  L6_2 = L6_2.drop_rewards
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
end

L13_1.drop_rewards = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.soulstone_sale_panel
  if L1_2 then
    L1_2 = A0_2.soulstone_sale_panel
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L1_1.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L13_1.on_close = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.soulstone_sale_panel
  if L2_2 then
    L2_2 = A0_2.soulstone_sale_panel
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L13_1.update = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advice_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.advice_scroll
  if L3_2 then
    if A1_2 then
      return
    end
    L4_2 = A0_2
    L3_2 = A0_2.resize_window
    L5_2 = A0_2.advice_scroll_delta
    L3_2(L4_2, L5_2)
    L3_2 = ipairs
    L4_2 = A0_2.advice_scroll_rows
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.widget
      L9_2 = L8_2
      L8_2 = L8_2.attachToWidget
      L10_2 = L2_2
      L11_2 = L7_2.widget
      L11_2 = L11_2.widgetStyle
      L12_2 = ""
      L8_2(L9_2, L10_2, L11_2, L12_2)
      L8_2 = L7_2.widget
      L9_2 = L7_2.align
      L8_2.align = L9_2
      L8_2 = L7_2.widget
      L9_2 = L7_2.position
      L8_2.position = L9_2
    end
    L3_2 = MyGUI
    L3_2 = L3_2.Gui
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.destroyWidget
    L5_2 = A0_2.advice_scroll
    L3_2(L4_2, L5_2)
    A0_2.advice_scroll = nil
    A0_2.advice_scroll_rows = nil
    A0_2.advice_scroll_delta = nil
    return
  end
  if not A1_2 then
    return
  end
  L3_2 = {}
  L4_2 = 0
  L6_2 = L2_2
  L5_2 = L2_2.getChildCount
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 - 1
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = L2_2
    L8_2 = L2_2.getChildAt
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2.visible
    if L9_2 then
      L9_2 = 0
      L11_2 = L8_2
      L10_2 = L8_2.getChildCount
      L10_2 = L10_2(L11_2)
      L10_2 = L10_2 - 1
      L11_2 = 1
      for L12_2 = L9_2, L10_2, L11_2 do
        L14_2 = L8_2
        L13_2 = L8_2.getChildAt
        L15_2 = L12_2
        L13_2 = L13_2(L14_2, L15_2)
        L13_2 = L13_2.visible
        if L13_2 then
          L13_2 = #L3_2
          L13_2 = L13_2 + 1
          L3_2[L13_2] = L8_2
          break
        end
      end
    end
  end
  L4_2 = #L3_2
  if L4_2 <= 5 then
    return
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.top
    L3_3 = A1_3.top
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = L3_2[6]
  L4_2 = L4_2.top
  L6_2 = L2_2
  L5_2 = L2_2.createWidget
  L7_2 = "ScrollArea"
  L8_2 = "nx_common_v_scroll_area"
  L9_2 = MyGUI
  L9_2 = L9_2.IntCoord
  L10_2 = 0
  L11_2 = 0
  L12_2 = L2_2.width
  L13_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = MyGUI
  L10_2 = L10_2.Align
  L10_2 = L10_2()
  L11_2 = "advice_scroll"
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L7_2 = L5_2
  L6_2 = L5_2.setProperty
  L8_2 = "ScrollBounds"
  L9_2 = "0"
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L5_2.viewSize
  L7_2 = L7_2.width
  L8_2 = L2_2.height
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.canvasSize = L6_2
  A0_2.advice_scroll = L5_2
  L6_2 = {}
  A0_2.advice_scroll_rows = L6_2
  L6_2 = L2_2.height
  L6_2 = L6_2 - L4_2
  A0_2.advice_scroll_delta = L6_2
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = {}
    L11_2.widget = L10_2
    L12_2 = L10_2.position
    L11_2.position = L12_2
    L12_2 = L10_2.align
    L11_2.align = L12_2
    L12_2 = A0_2.advice_scroll_rows
    L13_2 = A0_2.advice_scroll_rows
    L13_2 = #L13_2
    L13_2 = L13_2 + 1
    L12_2[L13_2] = L11_2
    L13_2 = L10_2
    L12_2 = L10_2.attachToWidget
    L14_2 = L5_2
    L15_2 = L10_2.widgetStyle
    L16_2 = ""
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = MyGUI
    L12_2 = L12_2.Align
    L12_2 = L12_2()
    L10_2.align = L12_2
    L12_2 = L11_2.position
    L10_2.position = L12_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.resize_window
  L8_2 = A0_2.advice_scroll_delta
  L8_2 = -L8_2
  L6_2(L7_2, L8_2)
end

L13_1.setup_soulstone_sale_scroll = L15_1
return L13_1
