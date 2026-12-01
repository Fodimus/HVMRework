local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.resource_drop_label"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.mercenary"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.hire_hero.hire_hero_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.modal_base"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.hero_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.actions"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.relic_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.notification_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.utils"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L6_1
L14_1 = L14_1(L15_1)
L14_1.parent_visible = true
L14_1.name = "hire_confirmation_modal"

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L14_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/mercenary/hire_confirmation_window.layout"
  A0_2.hero = A1_2
  A0_2.battle_type = A2_2
  A0_2.is_confirm = false
  A0_2.mechanics = A2_2
end

L14_1._init = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L9_1.fill_layout
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L6_2 = {}
  L6_2.is_mercenary = true
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L7_1.set_shrinked_name
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "player_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.owner
  L5_2 = L5_2.name
  L3_2(L4_2, L5_2)
  L3_2 = L13_1.get_hero_name
  L4_2 = A2_2.id
  L3_2 = L3_2(L4_2)
  L4_2 = L7_1.set_shrinked_name
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hero_power"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "power_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L8_1.int_to_string
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = A2_2.power
  L8_2 = L8_2 + 0.5
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L4_2.caption = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L4_2.left
  L8_2 = L4_2.textSize
  L8_2 = L8_2.width
  L7_2 = L7_2 + L8_2
  L8_2 = L5_2.top
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "hero_price"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L8_1.int_to_string
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = A2_2.price
  L9_2 = L9_2 + 0.5
  L8_2, L9_2 = L8_2(L9_2)
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L8_2 = L8_2.icon_gold
  L7_2 = L7_2 .. L8_2
  L6_2.caption = L7_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "relic_cell"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = false
end

L14_1.setup_hero = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "coins_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._coins_label = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_hero
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "cell"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.hero
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "msg_text"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["hire.confirmation_message_format"]
  L5_2 = A0_2.hero
  L5_2 = L5_2.owner
  L5_2 = L5_2.name
  L3_2.user_name = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.resources
  L1_2 = L1_2.gold
  L2_2 = A0_2.hero
  L2_2 = L2_2.price
  if L1_2 < L2_2 then
    L1_2 = L10_1.need_more_gold
    L2_2 = {}
    L3_2 = {}
    L4_2 = "rent_hero"
    L5_2 = A0_2.mechanics
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.mechanics = L3_2
    L3_2 = A0_2.hero
    L3_2 = L3_2.price
    L2_2.cost = L3_2
    
    function L3_2()
      local L0_3, L1_3
      L0_3 = L1_1.instance
      L0_3 = L0_3.model
      L0_3 = L0_3.user
      L0_3 = L0_3.resources
      L0_3 = L0_3.gold
      L1_3 = A0_2.hero
      L1_3 = L1_3.price
      if L0_3 >= L1_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.buy_hero
        L0_3(L1_3)
      else
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.close
        L0_3(L1_3)
      end
    end
    
    L2_2.wait_callback = L3_2
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.buy_hero
    L1_2(L2_2)
  end
end

L14_1.on_confirm_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.hire_hero
  L2_2 = {}
  L3_2 = L4_1.get_fields
  L4_2 = A0_2.hero
  L3_2 = L3_2(L4_2)
  L2_2.hired_hero = L3_2
  L3_2 = A0_2.hero
  L3_2 = L3_2.owner
  L3_2 = L3_2.uid
  L2_2.uid = L3_2
  L3_2 = A0_2.battle_type
  L2_2.battle_type = L3_2
  L3_2 = {}
  L4_2 = L1_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.get_user_name
  L4_2 = L4_2(L5_2)
  L3_2.name = L4_2
  L4_2 = "hero."
  L5_2 = A0_2.hero
  L5_2 = L5_2.id
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.hero_name = L4_2
  L4_2 = json
  L4_2 = L4_2.encode
  L5_2 = L1_1.instance
  L5_2 = L5_2.guild
  L6_2 = L5_2
  L5_2 = L5_2.get_badge
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2.guild_icon = L4_2
  L2_2.text_params = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2.is_confirm = true
    L2_2 = application
    L2_2 = L2_2.stat
    L3_2 = L2_2
    L2_2 = L2_2.spent
    L4_2 = {}
    L4_2.currency = "gold"
    L5_2 = A0_2.hero
    L5_2 = L5_2.price
    L4_2.amount = L5_2
    L4_2.put = "use"
    L5_2 = {}
    L6_2 = "rent_hero"
    L7_2 = A0_2.mechanics
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.mechanics = L5_2
    L5_2 = L1_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L5_2 = L5_2.gold
    L4_2.value = L5_2
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L14_1.buy_hero = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.on_cancel_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.on_close_MouseButtonClick = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._coins_label
  if L1_2 then
    L1_2 = A0_2._coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
end

L14_1.on_close = L15_1
return L14_1
