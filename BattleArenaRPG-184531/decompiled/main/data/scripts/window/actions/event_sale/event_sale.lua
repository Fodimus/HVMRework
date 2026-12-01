local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.modal_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.vip.vip_shop_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.iap_credits"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.actions.special_actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.commands"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.season_battle.reward_popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.guild.battle_pass.skin_rnd_reward_popup"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.actions.event_sale.relic_rnd_reward_popup"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.resource_label"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.anim.money_get"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "ui.anim.icon"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "ui.rewards_fill"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "ui.string"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "ui.anim.counter"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "utils.unit_utils"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "ui.anim.bubble"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "ui.actions"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "client.actions.action_quantum_converter"
L26_1 = L26_1(L27_1)
L27_1 = L0_1.class
L27_1 = L27_1()

function L28_1(A0_2, A1_2)
  A0_2.value = A1_2
  A0_2.total = A1_2
end

L27_1._init = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = A0_2.value
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2.total
  L5_2 = A1_2 * L5_2
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.value = L2_2
end

L27_1.accept = L28_1
L28_1 = L0_1.class
L29_1 = L17_1
L28_1 = L28_1(L29_1)

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  A0_2._lockers = L2_2
  A0_2._modal = A1_2
  L2_2 = A1_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "title_counter"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._label = L2_2
  L2_2 = L22_1
  L3_2 = {}
  L4_2 = A0_2._label
  L3_2.object = L4_2
  L3_2.window = nil
  L4_2 = L21_1.int_to_string
  L3_2.format = L4_2
  L2_2 = L2_2(L3_2)
  A0_2._counter = L2_2
end

L28_1._init = L29_1

function L29_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2._lockers
  L3_2[A2_2] = A2_2
end

L28_1.start_drop = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._lockers
  L2_2[A1_2] = nil
  L3_2 = A0_2
  L2_2 = A0_2.update_value
  L2_2(L3_2)
end

L28_1.end_drop = L29_1

function L29_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if A1_2 then
    L4_2 = A1_2
    L3_2 = A1_2.accept
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_value
  L3_2(L4_2)
end

L28_1.animate = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_icon_pos
  return L1_2(L2_2)
end

L28_1.get_pos = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = A0_2._label
  L2_2 = L2_2.absolutePosition
  L2_2 = L2_2.left
  L3_2 = A0_2._label
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L2_2 = L2_2 + L3_2
  L2_2 = L2_2 - 15
  L3_2 = A0_2._label
  L3_2 = L3_2.absolutePosition
  L3_2 = L3_2.top
  L4_2 = A0_2._label
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  L3_2 = L3_2 + L4_2
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L28_1.get_icon_pos = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.event_sale
  L3_2 = L2_2
  L2_2 = L2_2.get_max_tickets_progress
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.event_sale
  L4_2 = L3_2
  L3_2 = L3_2.get_current_tickets
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = pairs
  L5_2 = A0_2._lockers
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.value
    L3_2 = L3_2 - L9_2
  end
  if L3_2 < 0 then
    L3_2 = 0
  end
  if L2_2 <= L3_2 then
    L3_2 = L2_2
  end
  L4_2 = A0_2._label
  L5_2 = TRSTR
  L5_2 = L5_2["event_sale.trophy_title"]
  L6_2 = " #f9da0c"
  L7_2 = L21_1.int_to_string
  L8_2 = L3_2
  L7_2 = L7_2(L8_2)
  L8_2 = "#ffffff"
  L9_2 = TRSTR
  L9_2 = L9_2.icon_silver_tickets
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L4_2.caption = L5_2
  L4_2 = A0_2._label
  L4_2 = L4_2.textSize
  L4_2 = L4_2.width
  L5_2 = A0_2._label
  L5_2 = L5_2.width
  if L4_2 < L5_2 then
    L5_2 = A0_2._label
    L6_2 = {}
    L7_2 = L4_2
    L8_2 = A0_2._label
    L8_2 = L8_2.height
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.size = L6_2
    L5_2 = A0_2._label
    L6_2 = {}
    L7_2 = 316 - L4_2
    L7_2 = L7_2 / 2
    L7_2 = 5 + L7_2
    L8_2 = A0_2._label
    L8_2 = L8_2.top
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.position = L6_2
  end
  L5_2 = A0_2._modal
  L6_2 = L5_2
  L5_2 = L5_2.fill_progress
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
end

L28_1.update_value = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2._count
  L3_2 = A1_2 * L3_2
  return L2_2(L3_2)
end

L28_1.get_locked = L29_1
L29_1 = L0_1.class
L30_1 = L3_1
L29_1 = L29_1(L30_1)
L30_1 = {}
L31_1 = {}
L32_1 = "gems"
L33_1 = "runes"
L34_1 = "sparks"
L35_1 = "hpr_pack"
L36_1 = "pet_quantum"
L37_1 = "universal_quantum"
L38_1 = "pets"
L39_1 = "energy"
L40_1 = "sii_pack"
L41_1 = "converter_stone"
L42_1 = "relic"
L43_1 = "item"
L44_1 = "free_price"
L45_1 = "items_skin"
L46_1 = "hero_skin"
L47_1 = "skin"
L48_1 = "skin_coins"
L49_1 = "avatar"
L50_1 = "pair_chest"
L31_1[1] = L32_1
L31_1[2] = L33_1
L31_1[3] = L34_1
L31_1[4] = L35_1
L31_1[5] = L36_1
L31_1[6] = L37_1
L31_1[7] = L38_1
L31_1[8] = L39_1
L31_1[9] = L40_1
L31_1[10] = L41_1
L31_1[11] = L42_1
L31_1[12] = L43_1
L31_1[13] = L44_1
L31_1[14] = L45_1
L31_1[15] = L46_1
L31_1[16] = L47_1
L31_1[17] = L48_1
L31_1[18] = L49_1
L31_1[19] = L50_1
L32_1 = {}
L32_1.gems = "gems"
L32_1.runes = "runes"
L32_1.sparks = "sparks"
L32_1.pet_quantum = "pet_quantum"
L32_1.universal_quantum = "universal_quantum"
L32_1.pets = "pets"
L32_1.free_price = "free_price"
L32_1.items_skin = "skin"
L32_1.hero_skin = "skin"
L32_1.skin = "skin"
L32_1.skin_coins = "skin_coins"
L32_1.item = "item"
L32_1.converter_stone = "converter_stone"
L32_1.relic = "relic"
L32_1.avatar = "avatar"
L32_1.energy = "energy"
L32_1.pair_chest = "pair_chest"
L32_1.hpr_pack = "hpr_pack"
L32_1.sii_pack = "sii_pack"
L33_1 = {}
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_relic"
L34_1 = L34_1(L35_1)
L33_1.relic = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_avatar"
L34_1 = L34_1(L35_1)
L33_1.avatar = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_item"
L34_1 = L34_1(L35_1)
L33_1.item = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_skin"
L34_1 = L34_1(L35_1)
L33_1.skin = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_skin_item"
L34_1 = L34_1(L35_1)
L33_1.items_skin = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_skin_hero"
L34_1 = L34_1(L35_1)
L33_1.hero_skin = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_free"
L34_1 = L34_1(L35_1)
L33_1.free_price = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_pet"
L34_1 = L34_1(L35_1)
L33_1.pets = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_universal"
L34_1 = L34_1(L35_1)
L33_1.universal_quantum = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_single_item"
L34_1 = L34_1(L35_1)
L33_1.pet_quantum = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_single_item"
L34_1 = L34_1(L35_1)
L33_1.runes = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_sparks"
L34_1 = L34_1(L35_1)
L33_1.sparks = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_base"
L34_1 = L34_1(L35_1)
L33_1.default = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_generated"
L34_1 = L34_1(L35_1)
L33_1.hpr_pack = L34_1
L34_1 = require
L35_1 = "window.actions.event_sale.event_sale_generated_free"
L34_1 = L34_1(L35_1)
L33_1.sii_pack = L34_1
L34_1 = {}
L35_1 = -6
L36_1 = 260
L34_1[1] = L35_1
L34_1[2] = L36_1
L35_1 = {}
L36_1 = 55
L37_1 = 200
L35_1[1] = L36_1
L35_1[2] = L37_1

function L36_1(A0_2)
  local L1_2, L2_2
  L1_2 = L29_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/event_sale/event_sale.layout"
  A0_2.action_name = "event_sale"
end

L29_1._init = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = A0_2.action
  L1_2 = L1_2.def
  L1_2 = L1_2.config
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L30_1.collect
  L3_2 = L1_2.list
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  A0_2.elements = L3_2
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L31_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_2[L8_2]
    if L9_2 then
      L10_2 = L32_1[L8_2]
      L11_2 = A0_2.elements
      L12_2 = A0_2.elements
      L12_2 = L12_2[L10_2]
      if not L12_2 then
        L12_2 = {}
      end
      L11_2[L10_2] = L12_2
      L11_2 = ipairs
      L12_2 = L9_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = L15_2.donate
        if L16_2 then
          L16_2 = L4_1.instance
          L16_2 = L16_2.model
          L16_2 = L16_2.donate
          L17_2 = L15_2.product_id
          L16_2 = L16_2[L17_2]
          L17_2 = L16_2
          L16_2 = L16_2.state
          L18_2 = L3_2
          L16_2, L17_2 = L16_2(L17_2, L18_2)
          L18_2 = L33_1[L8_2]
          if not L18_2 then
            L18_2 = L33_1.default
          end
          L19_2 = L18_2
          L20_2 = A0_2
          L21_2 = L15_2
          L22_2 = L16_2
          L19_2 = L19_2(L20_2, L21_2, L22_2)
          L20_2 = table
          L20_2 = L20_2.insert
          L21_2 = A0_2.elements
          L21_2 = L21_2[L10_2]
          L22_2 = L19_2
          L20_2(L21_2, L22_2)
        else
          L16_2 = L4_1.instance
          L16_2 = L16_2.model
          L16_2 = L16_2.actions
          L16_2 = L16_2.event_sale
          L17_2 = L16_2
          L16_2 = L16_2.avalible_free
          L18_2 = L15_2.free_id
          L19_2 = L3_2
          L16_2 = L16_2(L17_2, L18_2, L19_2)
          L17_2 = L33_1[L8_2]
          if not L17_2 then
            L17_2 = L33_1.default
          end
          L18_2 = L17_2
          L19_2 = A0_2
          L20_2 = L15_2
          L21_2 = L16_2
          L18_2 = L18_2(L19_2, L20_2, L21_2)
          L19_2 = table
          L19_2 = L19_2.insert
          L20_2 = A0_2.elements
          L20_2 = L20_2[L10_2]
          L21_2 = L18_2
          L19_2(L20_2, L21_2)
        end
      end
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_list
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_trophy_road
  L4_2(L5_2)
end

L29_1.fill_data = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "quantum_converter"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "quantum_converter_container"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
  else
    L3_2 = L26_1
    L3_2 = L3_2()
    A0_2.action_quantum_converter = L3_2
    L3_2 = A0_2.action_quantum_converter
    L4_2 = L3_2
    L3_2 = L3_2.create_gui_btn
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "quantum_converter_container"
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    A0_2.quantum_converter_button = L3_2
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findSkinWidget
    L5_2 = "quantum_converter_name"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = TRSTR
    L4_2 = L4_2["quantum_converter.name"]
    L3_2.caption = L4_2
    L3_2 = A0_2.quantum_converter_button
    L4_2 = L3_2
    L3_2 = L3_2.update
    L5_2 = A0_2.action_quantum_converter
    L6_2 = L5_2
    L5_2 = L5_2.get
    L5_2 = L5_2(L6_2)
    L6_2 = L1_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L29_1.update_quantum_converter = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.class
  L3_2 = L5_1.scroll_list_with_popup_delegate
  L2_2 = L2_2(L3_2)
  L2_2.window = A0_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = L2_2.baseclass
    L3_3 = L3_3._init
    L4_3 = A0_3
    L5_3 = A2_3
    L3_3(L4_3, L5_3)
    A0_3.key = A1_3
  end
  
  L2_2._init = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.window
    L1_3 = L1_3.elements
    L2_3 = A0_3.key
    L1_3 = L1_3[L2_3]
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.elements
    L3_3 = A0_3.key
    L2_3 = L2_3[L3_3]
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A0_3.window
    L3_3 = L3_3.elements
    L4_3 = A0_3.key
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L3_3 = A0_3.window
      L3_3 = L3_3.elements
      L4_3 = A0_3.key
      L3_3 = L3_3[L4_3]
      L4_3 = A2_3 + 1
      L3_3 = L3_3[L4_3]
    end
    L4_3 = MyGUI
    L4_3 = L4_3.LayoutManager
    L4_3 = L4_3.getInstancePtr
    L4_3 = L4_3()
    L5_3 = L4_3
    L4_3 = L4_3.loadLayout
    L6_3 = L3_3.layout
    L7_3 = ""
    L8_3 = A1_3
    L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
    L4_3 = L4_3[1]
    L5_3 = L5_1.setup_button_click
    L7_3 = L4_3
    L6_3 = L4_3.findWidget
    L8_3 = "element_cell"
    L6_3 = L6_3(L7_3, L8_3)
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_click
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    L5_3 = L5_1.setup_button_click
    L7_3 = L4_3
    L6_3 = L4_3.findWidget
    L8_3 = "price_tb"
    L6_3 = L6_3(L7_3, L8_3)
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_click
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    L5_3 = L5_1.setup_button_click
    L7_3 = L4_3
    L6_3 = L4_3.findWidget
    L8_3 = "icon_container"
    L6_3 = L6_3(L7_3, L8_3)
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_icon_click
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    return L4_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A2_3.root
    if not L4_3 then
      A2_3.root = A1_3
    end
    L4_3 = A3_3.update
    if L4_3 then
      L5_3 = A2_3
      L4_3 = A2_3.update_layout
      L6_3 = A1_3.position
      L7_3 = A0_3.window
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = A0_3.window
    L2_3 = L2_3.containers
    L3_3 = A0_3.key
    L2_3 = L2_3[L3_3]
    L3_3 = L2_3
    L2_3 = L2_3.findSkinWidget
    L4_3 = "list"
    L2_3 = L2_3(L3_3, L4_3)
    L4_3 = L2_3
    L3_3 = L2_3.getIndexByWidget
    L5_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = A0_3
    L4_3 = A0_3.getItemData
    L6_3 = L3_3
    L4_3 = L4_3(L5_3, L6_3)
    L6_3 = L4_3
    L5_3 = L4_3.on_click
    L7_3 = A1_3
    L5_3(L6_3, L7_3)
  end
  
  L2_2.on_click = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = A0_3.window
    L2_3 = L2_3.containers
    L3_3 = A0_3.key
    L2_3 = L2_3[L3_3]
    L3_3 = L2_3
    L2_3 = L2_3.findSkinWidget
    L4_3 = "list"
    L2_3 = L2_3(L3_3, L4_3)
    L4_3 = L2_3
    L3_3 = L2_3.getIndexByWidget
    L5_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = A0_3
    L4_3 = A0_3.getItemData
    L6_3 = L3_3
    L4_3 = L4_3(L5_3, L6_3)
    L6_3 = L4_3
    L5_3 = L4_3.on_icon_click
    L7_3 = A1_3
    L5_3(L6_3, L7_3)
  end
  
  L2_2.on_icon_click = L3_2
  L3_2 = {}
  A0_2.containers = L3_2
  L3_2 = ipairs
  L4_2 = L31_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.elements
    L8_2 = L8_2[L7_2]
    if L8_2 then
      L8_2 = next
      L9_2 = A0_2.elements
      L9_2 = L9_2[L7_2]
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = L32_1[L7_2]
        L10_2 = L1_2
        L9_2 = L1_2.findWidget
        L11_2 = L8_2
        L12_2 = "_container"
        L11_2 = L11_2 .. L12_2
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L11_2 = L9_2
          L10_2 = L9_2.findSkinWidget
          L12_2 = "list"
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = 129
          L12_2 = ipairs
          L13_2 = A0_2.elements
          L13_2 = L13_2[L7_2]
          L12_2, L13_2, L14_2 = L12_2(L13_2)
          for L15_2, L16_2 in L12_2, L13_2, L14_2 do
            L17_2 = L16_2.height
            if L17_2 then
              L17_2 = L16_2.height
              if L11_2 < L17_2 then
                L17_2 = L16_2.height
                L11_2 = L17_2 + 3
              end
            end
          end
          L13_2 = L10_2
          L12_2 = L10_2.setProperty
          L14_2 = "ItemSize"
          L15_2 = tostring
          L16_2 = L11_2
          L15_2, L16_2, L17_2 = L15_2(L16_2)
          L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
          L12_2 = L5_1.setup_scroll_list_as_static_container
          L13_2 = L10_2
          L12_2(L13_2)
          L12_2 = L2_2
          L13_2 = L8_2
          L14_2 = L10_2
          L12_2 = L12_2(L13_2, L14_2)
          L10_2.delegate = L12_2
          L12_2 = A0_2.containers
          L12_2[L8_2] = L9_2
          L9_2.visible = true
          L13_2 = L9_2
          L12_2 = L9_2.findSkinWidget
          L14_2 = "collection_refresh"
          L12_2 = L12_2(L13_2, L14_2)
          if L12_2 then
            L13_2 = L5_1.setup_button_click
            L14_2 = L12_2
            
            function L15_2(A0_3)
              local L1_3, L2_3, L3_3, L4_3
              L1_3 = A0_2
              L2_3 = L1_3
              L1_3 = L1_3.on_refresh_click
              L3_3 = A0_3
              L4_3 = L7_2
              L1_3(L2_3, L3_3, L4_3)
            end
            
            L13_2(L14_2, L15_2)
          end
        end
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_content
  L3_2(L4_2)
end

L29_1.fill_list = L36_1

function L36_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A2_2.reward_type
  if L3_2 then
    L3_2 = A2_2.reward_type
    L4_2 = L1_1.reward_type
    L4_2 = L4_2.skin
    if L3_2 == L4_2 then
      L3_2 = A0_2.skin_popup
      if not L3_2 then
        L3_2 = L14_1
        L4_2 = A0_2.root
        L5_2 = A0_2.action_name
        L3_2 = L3_2(L4_2, L5_2)
        A0_2.skin_popup = L3_2
      end
      L3_2 = A0_2.skin_popup
      L4_2 = L3_2
      L3_2 = L3_2.show
      L5_2 = A1_2
      L6_2 = A2_2
      L3_2(L4_2, L5_2, L6_2)
  end
  else
    L3_2 = A0_2.relic_popup
    if not L3_2 then
      L3_2 = L6_1
      L4_2 = MyGUI
      L4_2 = L4_2.LayoutManager
      L4_2 = L4_2.getInstancePtr
      L4_2 = L4_2()
      L5_2 = L4_2
      L4_2 = L4_2.loadLayout
      L6_2 = "ui/common/notification_popup_relic.layout"
      L7_2 = ""
      L8_2 = A0_2.root
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = L4_2[1]
      L5_2 = {}
      L5_2.resizable = true
      L3_2 = L3_2(L4_2, L5_2)
      A0_2.relic_popup = L3_2
    end
    L3_2 = A0_2.relic_popup
    if L3_2 and A2_2 then
      L3_2 = A0_2.relic_popup
      L4_2 = L3_2
      L3_2 = L3_2.show_on_widget
      L5_2 = A1_2
      L6_2 = A2_2
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L29_1.show_icon_popup = L36_1

function L36_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.action_settings
  L1_2 = L1_2.event_sale_reload_price
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gold
  if L1_2 > L2_2 then
    L3_2 = L13_1.colors
    L3_2 = L3_2.insufficient
    if L3_2 then
      goto lbl_15
    end
  end
  L3_2 = "#ffffff"
  ::lbl_15::
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["shop.refresh_for"]
  L7_2 = L3_2
  L8_2 = L1_2
  L7_2 = L7_2 .. L8_2
  L5_2.price = L7_2
  L7_2 = "#ffffff"
  L8_2 = TRSTR
  L8_2 = L8_2.icon_gold
  L7_2 = L7_2 .. L8_2
  L5_2.currency = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  A0_2.caption = L4_2
end

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 2
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L31_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.containers
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = A0_2.elements
      L10_2 = L10_2[L8_2]
      L10_2 = #L10_2
      if 0 < L10_2 then
        L11_2 = L9_2
        L10_2 = L9_2.findSkinWidget
        L12_2 = "list"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L10_2.top
        L9_2.visible = true
        L12_2 = L10_2.itemSize
        L13_2 = math
        L13_2 = L13_2.ceil
        L14_2 = A0_2.elements
        L14_2 = L14_2[L8_2]
        L14_2 = #L14_2
        L14_2 = L14_2 / 3
        L13_2 = L13_2(L14_2)
        L13_2 = L13_2 * L12_2
        L13_2 = L13_2 + 4
        L14_2 = MyGUI
        L14_2 = L14_2.IntPoint
        L15_2 = L9_2.left
        L16_2 = L2_2
        L14_2 = L14_2(L15_2, L16_2)
        L9_2.position = L14_2
        L14_2 = MyGUI
        L14_2 = L14_2.IntSize
        L15_2 = L9_2.size
        L15_2 = L15_2.width
        L16_2 = L11_2 + L13_2
        L16_2 = L16_2 + 4
        L14_2 = L14_2(L15_2, L16_2)
        L9_2.size = L14_2
        L14_2 = MyGUI
        L14_2 = L14_2.IntSize
        L15_2 = L9_2.width
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        L10_2.size = L14_2
        L14_2 = MyGUI
        L14_2 = L14_2.IntSize
        L15_2 = L9_2.width
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        L10_2.canvasSize = L14_2
        L14_2 = L2_2 + L11_2
        L14_2 = L14_2 + L13_2
        L14_2 = L14_2 + L3_2
        L2_2 = L14_2 - 4
        L15_2 = L10_2
        L14_2 = L10_2.redrawAllItems
        L14_2(L15_2)
        L15_2 = L9_2
        L14_2 = L9_2.findSkinWidget
        L16_2 = "collection_refresh"
        L14_2 = L14_2(L15_2, L16_2)
        if L14_2 then
          L15_2 = L36_1
          L16_2 = L14_2
          L15_2(L16_2)
          L16_2 = L9_2
          L15_2 = L9_2.findSkinWidget
          L17_2 = "collection_caption"
          L15_2 = L15_2(L16_2, L17_2)
          L16_2 = TRSTR
          L17_2 = "event_sale."
          L18_2 = L8_2
          L19_2 = ".caption"
          L17_2 = L17_2 .. L18_2 .. L19_2
          L16_2 = L16_2[L17_2]
          L15_2.caption = L16_2
        end
        L16_2 = L9_2
        L15_2 = L9_2.findSkinWidget
        L17_2 = "root_frame"
        L15_2 = L15_2(L16_2, L17_2)
        if L15_2 then
          L16_2 = MyGUI
          L16_2 = L16_2.IntSize
          L17_2 = L9_2.width
          L17_2 = L17_2 - 5
          L18_2 = L9_2.height
          L18_2 = L18_2 - 7
          L16_2 = L16_2(L17_2, L18_2)
          L15_2.size = L16_2
        end
      else
        L9_2.visible = false
      end
    end
  end
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L1_2.canvasSize
  L5_2 = L5_2.width
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = 20
  L8_2 = L2_2 - L3_2
  L8_2 = L8_2 + 2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L6_2(L7_2, L8_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L1_2.canvasSize = L4_2
end

L29_1.update_content = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L29_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
  L2_2 = L28_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.progress_label = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.generation_items
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[event_sale] fail generate items"
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_background
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "_Main"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "action.event_sale_"
  L5_2 = A0_2.action
  L5_2 = L5_2.def
  L5_2 = L5_2.id
  L6_2 = ".title"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L2_2 = L6_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/notification_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2 = L2_2(L3_2)
  A0_2.popup = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.send_open_stat
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_animation
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.align_window_title
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_credits
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_quantum_converter
  L2_2(L3_2)
end

L29_1.on_show = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.event_sale
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.need_generate_items
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = L12_1.event_sale_generate
  L4_2 = {}
  L3_2 = L3_2(L4_2)
  L4_2 = L4_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = true
    return L4_2
  end
  L4_2 = false
  return L4_2
end

L29_1.generation_items = L37_1

function L37_1(A0_2)
  local L1_2, L2_2
  L1_2 = L29_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_credits
  L1_2(L2_2)
end

L29_1.on_show_modal = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "credits_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L10_1
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L1_2.visible = true
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "credits_balance"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L21_1.int_to_string
    L4_2 = L10_1
    L5_2 = L4_2
    L4_2 = L4_2.get_balance
    L4_2, L5_2 = L4_2(L5_2)
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = " "
    L5_2 = TRSTR
    L5_2 = L5_2.icon_credits
    L3_2 = L3_2 .. L4_2 .. L5_2
    L2_2.caption = L3_2
  else
    L1_2.visible = false
  end
end

L29_1.setup_credits = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.action
  L2_2 = L2_2.def
  L2_2 = L2_2.road
  L2_2 = L2_2.list
  L2_2 = L2_2.by_id_sorted
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.event_sale
  L5_2 = L3_2
  L4_2 = L3_2.get_current_tickets
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_max_tickets_progress
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "trophy_rewards"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = {}
  A0_2.rewards = L7_2
  L7_2 = ipairs
  L8_2 = L2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = false
    L13_2 = L11_2.reward_type
    L14_2 = L1_1.extra_reward_type
    L14_2 = L14_2.skin_rnd
    if L13_2 == L14_2 then
      L13_2 = nil
      L14_2 = L11_2.reward_id
      if L14_2 then
        L14_2 = L2_1.skins_random_lists
        L14_2 = L14_2.by_id
        L15_2 = L11_2.reward_id
        L14_2 = L14_2[L15_2]
        L15_2 = L14_2.skins
        L15_2 = L15_2.by_variant
        L15_2 = L15_2[1]
        L15_2 = L15_2.skin
        L13_2 = L15_2.type
      end
      L14_2 = L23_1.has_legend_hero_skin_in_rnd
      L15_2 = L11_2.reward_id
      L14_2 = L14_2(L15_2)
      L12_2 = L14_2 or L12_2
      if not L14_2 then
        L14_2 = L1_1.skin_types
        L14_2 = L14_2.heroic
        L12_2 = L13_2 == L14_2
      end
    end
    L13_2 = {}
    L14_2 = L11_2.id
    L13_2.item_id = L14_2
    L14_2 = L11_2.reward_type
    L13_2.reward_type = L14_2
    L14_2 = L11_2.reward_id
    L13_2.reward_id = L14_2
    L14_2 = L11_2.reward_amount
    L13_2.reward_amount = L14_2
    L14_2 = L11_2.reward_tag
    L13_2.reward_tag = L14_2
    L14_2 = L11_2.progress_target
    L13_2.progress_target = L14_2
    L13_2.need_bliss = L12_2
    L15_2 = L3_2
    L14_2 = L3_2.is_trophy_reward_available
    L16_2 = L11_2.id
    L17_2 = L1_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L13_2.need_pulse = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A0_2.rewards
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L7_2 = 316
  L8_2 = 32
  L9_2 = A0_2.rewards
  L9_2 = #L9_2
  L9_2 = L9_2 * L8_2
  L9_2 = L7_2 - L9_2
  L10_2 = A0_2.rewards
  L10_2 = #L10_2
  L10_2 = L9_2 / L10_2
  L11_2 = 0
  L12_2 = ipairs
  L13_2 = A0_2.rewards
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L11_2 + L10_2
    L19_2 = A0_2
    L18_2 = A0_2.fill_trophy_reward
    L20_2 = L6_2
    L21_2 = L16_2
    L22_2 = {}
    L23_2 = L17_2
    L24_2 = 0
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    L18_2(L19_2, L20_2, L21_2, L22_2)
    L18_2 = L8_2 / 2
    L18_2 = L17_2 + L18_2
    L16_2.x_coord = L18_2
    L11_2 = L17_2 + L8_2
  end
  L12_2 = A0_2.progress_label
  L13_2 = L12_2
  L12_2 = L12_2.update_value
  L12_2(L13_2)
end

L29_1.update_trophy_road = L37_1

function L37_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = L4_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.event_sale
  L6_2 = L20_1.fill_event_sale_reward
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = {}
  L11_2 = L5_2
  L10_2 = L5_2.is_trophy_reward_taken
  L12_2 = A2_2.item_id
  L13_2 = L4_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L9_2.disabled = L10_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L6_2.position = A3_2
    L8_2 = L6_2
    L7_2 = L6_2.findWidget
    L9_2 = "reward_container"
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = "container"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2.Thread
    L10_2 = L9_2
    L9_2 = L9_2.Clear
    L9_2(L10_2)
    L9_2 = A2_2.need_pulse
    if L9_2 then
      L9_2 = L19_1.pulse_widget
      L11_2 = L6_2
      L10_2 = L6_2.findWidget
      L12_2 = "reward"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = nil
      L12_2 = 1.1
      L13_2 = 2
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
    L9_2 = L5_1.setup_button_click
    L11_2 = L6_2
    L10_2 = L6_2.findWidget
    L12_2 = "reward"
    L10_2 = L10_2(L11_2, L12_2)
    
    function L11_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.trophy_reward_click
      L2_3 = L6_2
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "reward"
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L9_2(L10_2, L11_2)
    L9_2 = A2_2.need_bliss
    if L9_2 then
      L9_2 = L5_1.create_legend_animation
      L10_2 = L8_2
      L11_2 = L7_2.Thread
      L12_2 = {}
      L12_2.scale = 0.28
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

L29_1.fill_trophy_reward = L37_1

function L37_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = 300
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.event_sale
  L6_2 = L4_2
  L5_2 = L4_2.get_max_tickets_progress
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2 / L5_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "progress"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.progressRange = L5_2
  if A1_2 == 0 then
    L7_2.progressPosition = 0
  elseif A1_2 >= L5_2 then
    L7_2.progressPosition = L5_2
  else
    L8_2 = nil
    L9_2 = ipairs
    L10_2 = A0_2.rewards
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.progress_target
      if A1_2 <= L14_2 then
        if L8_2 then
          L14_2 = L8_2.x_coord
          if L14_2 then
            goto lbl_40
          end
        end
        L14_2 = 0
        ::lbl_40::
        if L8_2 then
          L15_2 = L8_2.progress_target
          if L15_2 then
            goto lbl_46
          end
        end
        L15_2 = 0
        ::lbl_46::
        L16_2 = L13_2.progress_target
        L16_2 = L16_2 - L15_2
        L17_2 = L13_2.x_coord
        L17_2 = L17_2 - L14_2
        L17_2 = L17_2 / L6_2
        L18_2 = L17_2 / L16_2
        L19_2 = A1_2 - L15_2
        L19_2 = L18_2 * L19_2
        L20_2 = L14_2 / L6_2
        L20_2 = L20_2 + L19_2
        L7_2.progressPosition = L20_2
        break
      else
        L8_2 = L13_2
      end
    end
  end
end

L29_1.fill_progress = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.event_sale
  L6_2 = L4_2
  L5_2 = L4_2.is_trophy_reward_available
  L7_2 = A2_2.item_id
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L5_2 = L12_1.event_sale_take_trophy_reward
    L6_2 = {}
    L7_2 = A2_2.item_id
    L6_2.reward_id = L7_2
    L5_2 = L5_2(L6_2)
    L6_2 = L4_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.execute_drop
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = L5_2.rewards
      if L7_2 then
        L7_2 = L13_1.stat_rewards
        L8_2 = L5_2.rewards
        L9_2 = {}
        L9_2.mechanics = "event_sale"
        L10_2 = {}
        L10_2.mechanics = "event_sale"
        L7_2(L8_2, L9_2, L10_2)
      end
      L7_2 = A2_2.reward_type
      L8_2 = L1_1.extra_reward_type
      L8_2 = L8_2.none
      if L7_2 == L8_2 then
        L7_2 = A2_2.reward_tag
        if L7_2 ~= "" then
          L8_2 = A0_2
          L7_2 = A0_2.show_chest_open
          L9_2 = A1_2
          L10_2 = L6_2
          L11_2 = L5_2
          L7_2(L8_2, L9_2, L10_2, L11_2)
      end
      else
        L7_2 = A2_2.reward_type
        L8_2 = L1_1.extra_reward_type
        L8_2 = L8_2.rune_rnd
        if L7_2 == L8_2 then
          L7_2 = require
          L8_2 = "window.rune.random_rune_modal"
          L7_2 = L7_2(L8_2)
          L8_2 = L7_2
          L9_2 = L5_2.drop_rune_rnd
          L10_2 = L6_2
          L8_2 = L8_2(L9_2, L10_2)
          L10_2 = L8_2
          L9_2 = L8_2.show
          L9_2(L10_2)
        else
          L7_2 = L5_1.drop_rewards
          L8_2 = A1_2
          L9_2 = L6_2
          L7_2(L8_2, L9_2)
        end
      end
      L7_2 = A2_2.reward_type
      L8_2 = L1_1.extra_reward_type
      L8_2 = L8_2.relic_rnd
      if L7_2 == L8_2 then
        L7_2 = ipairs
        L8_2 = L5_2.rewards
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = L11_2.type
          L13_2 = L1_1.extra_reward_type
          L13_2 = L13_2.relic
          if L12_2 == L13_2 then
            L12_2 = require
            L13_2 = "window.new_relic_modal"
            L12_2 = L12_2(L13_2)
            L13_2 = L11_2.id
            L14_2 = L11_2.tag
            L15_2 = A0_2.action_name
            L12_2 = L12_2(L13_2, L14_2, L15_2)
            L14_2 = L12_2
            L13_2 = L12_2.show
            L13_2(L14_2)
            break
          end
        end
      end
      L8_2 = A0_2
      L7_2 = A0_2.update_trophy_road
      L7_2(L8_2)
    end
  else
    L5_2 = A2_2.progress_target
    L7_2 = L4_2
    L6_2 = L4_2.get_current_tickets
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L5_2 - L6_2
    L6_2 = L20_1.get_popup_reward_info
    L7_2 = {}
    L8_2 = A2_2.reward_id
    L7_2.id = L8_2
    L8_2 = A2_2.reward_type
    L7_2.type = L8_2
    L8_2 = A2_2.reward_amount
    L7_2.amount = L8_2
    L8_2 = A2_2.reward_tag
    L7_2.tag = L8_2
    L6_2 = L6_2(L7_2)
    if 0 < L5_2 then
      L7_2 = "#f9da0c"
      L8_2 = L0_1.format
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2["event_sale.trophy_counter_hint"]
      L9_2.count = L5_2
      L9_2[1] = L10_2
      L8_2 = L8_2(L9_2)
      L7_2 = L7_2 .. L8_2
      L6_2.status = L7_2
    end
    L7_2 = A2_2.reward_type
    L8_2 = L1_1.extra_reward_type
    L8_2 = L8_2.skin_rnd
    if L7_2 == L8_2 then
      L7_2 = A0_2.skin_rnd_reward_popup
      if not L7_2 then
        L7_2 = L15_1
        L8_2 = A0_2.root
        L9_2 = A0_2
        L10_2 = A0_2.action_name
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        A0_2.skin_rnd_reward_popup = L7_2
      end
      L7_2 = A0_2.skin_rnd_reward_popup
      L8_2 = L7_2
      L7_2 = L7_2.update_info
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
      L7_2 = A0_2.skin_rnd_reward_popup
      L7_2 = L7_2.root
      L8_2 = L7_2
      L7_2 = L7_2.show_on_widget
      L9_2 = A1_2
      L7_2(L8_2, L9_2)
    else
      L7_2 = A2_2.reward_type
      L8_2 = L1_1.extra_reward_type
      L8_2 = L8_2.relic_rnd
      if L7_2 == L8_2 then
        L7_2 = A0_2.relic_rnd_reward_popup
        if not L7_2 then
          L7_2 = L16_1
          L8_2 = A0_2.root
          L9_2 = A0_2
          L10_2 = A0_2.action_name
          L7_2 = L7_2(L8_2, L9_2, L10_2)
          A0_2.relic_rnd_reward_popup = L7_2
        end
        L7_2 = A0_2.relic_rnd_reward_popup
        L8_2 = L7_2
        L7_2 = L7_2.update_info
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
        L7_2 = A0_2.relic_rnd_reward_popup
        L7_2 = L7_2.root
        L8_2 = L7_2
        L7_2 = L7_2.show_on_widget
        L9_2 = A1_2
        L7_2(L8_2, L9_2)
      else
        L8_2 = A0_2
        L7_2 = A0_2.show_reward_popup
        L9_2 = A1_2
        L10_2 = L6_2
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
end

L29_1.trophy_reward_click = L37_1

function L37_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.left
  L8_2 = A1_2.absolutePosition
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = ipairs
  L8_2 = A3_2.chests
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.rewards
    L13_2 = {}
    L13_2.scale = 0.18
    L13_2.chest_pos = L6_2
    L14_2 = L11_2.type
    L13_2.type = L14_2
    L14_2 = L11_2.level
    L13_2.league = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L4_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L7_2 = require
  L8_2 = "window.offers_shop.multy_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L4_2
  L10_2 = L5_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
end

L29_1.show_chest_open = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.silver_tickets
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.send_tickets_stat
    L5_2 = A1_2.silver_tickets
    L3_2(L4_2, L5_2)
    L4_2 = A2_2
    L3_2 = A2_2.findWidget
    L5_2 = "onetime_text"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = {}
      L5_2 = L3_2.absolutePosition
      L5_2 = L5_2.left
      L6_2 = L3_2.size
      L6_2 = L6_2.width
      L6_2 = L6_2 / 3
      L5_2 = L5_2 + L6_2
      L6_2 = L3_2.absolutePosition
      L6_2 = L6_2.top
      L7_2 = L3_2.size
      L7_2 = L7_2.height
      L7_2 = L7_2 / 2
      L6_2 = L6_2 + L7_2
      L4_2[1] = L5_2
      L4_2[2] = L6_2
      L5_2 = L18_1.create_fireworks
      L6_2 = {}
      L6_2.start_pos = L4_2
      L7_2 = images
      L7_2 = L7_2.icons
      L7_2 = L7_2.currency
      L7_2 = L7_2.silver_tickets
      L6_2.icon = L7_2
      L6_2.modal = A0_2
      L7_2 = A0_2.progress_label
      L6_2.to_label = L7_2
      L7_2 = L27_1
      L8_2 = A1_2.silver_tickets
      L7_2 = L7_2(L8_2)
      L6_2.locker = L7_2
      L7_2 = A1_2.silver_tickets
      L6_2.count = L7_2
      L6_2.skip_sound = true
      
      function L7_2()
        local L0_3, L1_3
      end
      
      L6_2.on_end = L7_2
      L6_2.popup_colour = "#9999ff"
      L5_2(L6_2)
      L5_2 = A0_2.progress_label
      L6_2 = L5_2
      L5_2 = L5_2.update_value
      L5_2(L6_2)
    end
  end
end

L29_1.drop_tickets = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.action
  L1_2 = L1_2.def
  L1_2 = L1_2.bg
  L2_2 = A0_2.action
  L2_2 = L2_2.def
  L2_2 = L2_2.bg_in_game
  if L1_2 and L1_2 ~= "" then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "bg"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/"
    L7_2 = L1_2
    L6_2 = L6_2 .. L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.image = L4_2
  elseif L2_2 and L2_2 ~= "" then
    L3_2 = A0_2.action
    L3_2 = L3_2.def
    L3_2 = L3_2.bg_rect
    L4_2 = battle
    L4_2 = L4_2.BattleBackgroundWidget
    if L4_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "bg"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L4_2
      L4_2 = L4_2.setBackgroundImage
      L6_2 = "gamedata/art/backgrounds/"
      L7_2 = L2_2
      L8_2 = ".jpg"
      L6_2 = L6_2 .. L7_2 .. L8_2
      L7_2 = {}
      L8_2 = L3_2[1]
      L9_2 = L3_2[2]
      L10_2 = L3_2[3]
      L11_2 = L3_2[4]
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L7_2[3] = L10_2
      L7_2[4] = L11_2
      L8_2 = A0_2.action
      L8_2 = L8_2.def
      L8_2 = L8_2.bg_h_mirror
      L4_2(L5_2, L6_2, L7_2, L8_2)
    else
      L4_2 = application
      L4_2 = L4_2.resources
      L5_2 = L4_2
      L4_2 = L4_2.GetImage
      L6_2 = "gamedata/art/backgrounds/"
      L7_2 = L2_2
      L8_2 = ".jpg"
      L6_2 = L6_2 .. L7_2 .. L8_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = Sandbox
      L5_2 = L5_2.ImageBox
      L5_2 = L5_2()
      L6_2 = L4_2.Texture
      L5_2.Texture = L6_2
      L7_2 = L5_2
      L6_2 = L5_2.SetTextureRect
      L8_2 = L3_2[1]
      L9_2 = L3_2[2]
      L10_2 = L3_2[3]
      L11_2 = L3_2[4]
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      L7_2 = L5_2
      L6_2 = L5_2.SetSize
      L8_2 = L3_2[3]
      L9_2 = L3_2[4]
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = A0_2.action
      L6_2 = L6_2.def
      L6_2 = L6_2.bg_h_mirror
      if L6_2 then
        L6_2 = L5_1.image_mirror
        L7_2 = L5_2
        L6_2(L7_2)
      end
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "bg"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2
      L6_2 = L6_2.setImage
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  L3_2 = A0_2.action
  L3_2 = L3_2.name
  L3_2 = L11_1[L3_2]
  L4_2 = L3_2
  L3_2 = L3_2.get
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.additional_bg
  if L4_2 then
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetImage
    L6_2 = L3_2.additional_bg
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.createWidget
      L7_2 = "ImageWidget"
      L8_2 = "ng_common_image"
      L9_2 = MyGUI
      L9_2 = L9_2.IntCoord
      L10_2 = 8
      L11_2 = 33
      L12_2 = 70
      L13_2 = 80
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L10_2 = MyGUI
      L10_2 = L10_2.Align
      L10_2 = L10_2.parse
      L11_2 = "Left Top"
      L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      L5_2.image = L4_2
    end
  end
end

L29_1.setup_background = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L1_2 = L1_2.caption
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "timer_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "Button"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findSkinWidget
  L6_2 = "Caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.position
  L5_2 = L5_2.left
  L6_2 = L2_2.size
  L6_2 = L6_2.width
  L5_2 = L5_2 + L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2
  L8_2 = L4_2.position
  L8_2 = L8_2.top
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.position = L6_2
  L6_2 = A0_2.root
  L6_2 = L6_2.width
  L7_2 = L3_2.size
  L7_2 = L7_2.width
  L6_2 = L6_2 - L7_2
  L6_2 = L6_2 - L5_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L6_2
  L9_2 = L4_2.height
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.size = L7_2
end

L29_1.align_window_title = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.action
  if L1_2 then
    L1_2 = A0_2.action
    L1_2 = L1_2.def
    if L1_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_2 = A0_2.action
  L1_2 = L1_2.def
  L1_2 = L1_2.hero
  if L1_2 then
    L1_2 = A0_2.action
    L1_2 = L1_2.def
    L1_2 = L1_2.hero
    if L1_2 ~= "" then
      L2_2 = A0_2
      L1_2 = A0_2.load_anim
      L4_2 = A0_2
      L3_2 = A0_2.get_hero_skeleton
      L3_2 = L3_2(L4_2)
      L4_2 = "Idle"
      L5_2 = L35_1
      L1_2(L2_2, L3_2, L4_2, L5_2)
      return
    end
  end
  L1_2 = A0_2.action
  L1_2 = L1_2.def
  L1_2 = L1_2.bg_anim
  if L1_2 then
    L1_2 = A0_2.action
    L1_2 = L1_2.def
    L1_2 = L1_2.bg_anim
    if L1_2 ~= "" then
      L2_2 = A0_2
      L1_2 = A0_2.load_anim
      L4_2 = A0_2
      L3_2 = A0_2.get_anim_skeleton
      L3_2 = L3_2(L4_2)
      L4_2 = "Loop"
      L5_2 = L34_1
      L1_2(L2_2, L3_2, L4_2, L5_2)
    end
  end
end

L29_1.create_animation = L37_1

function L37_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L29_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.action
  L3_2 = L3_2.end_at
  L3_2 = L3_2 - L2_2
  if L3_2 < 0 then
    A0_2._need_close = true
    L3_2 = 0
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "timer"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1.timediff_tostring
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2._need_close
  if L4_2 then
    L4_2 = A0_2._lock_close
    if not L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.close
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2.action_quantum_converter
  if L4_2 then
    L4_2 = A0_2.quantum_converter_button
    if L4_2 then
      L4_2 = A0_2.quantum_converter_button
      L5_2 = L4_2
      L4_2 = L4_2.update
      L6_2 = A0_2.action_quantum_converter
      L7_2 = L6_2
      L6_2 = L6_2.get
      L6_2 = L6_2(L7_2)
      L7_2 = L2_2
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

L29_1.update = L37_1

function L37_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.relic_popup
  if L1_2 then
    L1_2 = A0_2.relic_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.skin_popup
  if L1_2 then
    L1_2 = A0_2.skin_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L29_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L29_1.on_close = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    A0_2._lock_close = true
    L0_3 = L9_1.purchas_item_select
    L1_3 = A1_2.def
    L2_3 = A0_2
    L3_3 = A2_2
    L4_3 = true
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_data
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.setup_credits
      L0_3(L1_3)
    end
    A0_2._lock_close = false
  end
  
  L3_2(L4_2, L5_2)
end

L29_1.on_purchase_item = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L12_1.event_sale_buy
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.id = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L4_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = {}
    L5_2.mechanics = "event_sale"
    L6_2 = A1_2.id
    L5_2.k1 = L6_2
    L7_2 = A2_2
    L6_2 = A2_2.findWidget
    L8_2 = "icon_container"
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L6_2 = A2_2
    end
    if L6_2 then
      L7_2 = L5_1.drop_rewards
      L8_2 = L6_2
      L9_2 = L4_2
      L7_2(L8_2, L9_2)
    end
    L8_2 = A0_2
    L7_2 = A0_2.drop_tickets
    L9_2 = L3_2
    L10_2 = A2_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = L3_2.spent_gems
    if L7_2 then
      L7_2 = application
      L7_2 = L7_2.stat
      L8_2 = L7_2
      L7_2 = L7_2.spent
      L9_2 = {}
      L9_2.currency = "gems"
      L10_2 = L3_2.spent_gems
      L9_2.amount = L10_2
      L9_2.mechanics = L5_2
      L10_2 = L4_1.instance
      L10_2 = L10_2.model
      L10_2 = L10_2.user
      L10_2 = L10_2.resources
      L10_2 = L10_2.gems
      L9_2.value = L10_2
      L7_2(L8_2, L9_2)
    end
    L7_2 = L3_2.rewards
    if L7_2 then
      L7_2 = L13_1.stat_rewards
      L8_2 = L3_2.rewards
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
    end
    L8_2 = A0_2
    L7_2 = A0_2.fill_data
    L7_2(L8_2)
  end
end

L29_1.on_buy_item = L37_1

function L37_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L6_2 = L9_1.drop_rewards
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  if A2_2 then
    L7_2 = A2_2
    L6_2 = A2_2.get_locker
    L8_2 = "gems"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      goto lbl_15
    end
  end
  L6_2 = nil
  ::lbl_15::
  if L6_2 then
    L8_2 = A2_2
    L7_2 = A2_2.remove_locker
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "icon_container"
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = A1_2
  end
  if A2_2 then
    L9_2 = A2_2
    L8_2 = A2_2.get_locker
    L10_2 = "converter_stone"
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = A2_2
      L8_2 = A2_2.get_locker
      L10_2 = "converter_stone"
      L8_2 = L8_2(L9_2, L10_2)
      L10_2 = A1_2
      L9_2 = A1_2.findWidget
      L11_2 = "converter_stones"
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L10_2 = {}
        L11_2 = L9_2.absolutePosition
        L11_2 = L11_2.left
        L12_2 = L9_2.size
        L12_2 = L12_2.width
        L12_2 = L12_2 / 3
        L11_2 = L11_2 + L12_2
        L12_2 = L9_2.absolutePosition
        L12_2 = L12_2.top
        L13_2 = L9_2.size
        L13_2 = L13_2.height
        L13_2 = L13_2 / 2
        L12_2 = L12_2 + L13_2
        L10_2[1] = L11_2
        L10_2[2] = L12_2
        L11_2 = A0_2.scene
        L12_2 = L11_2
        L11_2 = L11_2.drop_resource
        L13_2 = {}
        L13_2.locker = L8_2
        L14_2 = L8_2._diff
        L13_2.count = L14_2
        L13_2.start_pos = L10_2
        L11_2(L12_2, L13_2)
        L12_2 = A2_2
        L11_2 = A2_2.remove_locker
        L13_2 = L8_2
        L11_2(L12_2, L13_2)
      else
        L11_2 = L8_2
        L10_2 = L8_2.free
        L10_2(L11_2)
      end
    end
  end
  L9_2 = A0_2
  L8_2 = A0_2.drop_tickets
  L10_2 = A5_2
  L11_2 = A1_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A5_2.chests
  if L8_2 then
    L8_2 = A5_2.chests
    L8_2 = #L8_2
    if 0 < L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.show_chest_open
      L10_2 = A1_2
      L11_2 = A2_2
      L12_2 = A5_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
  end
  else
    L8_2 = A5_2.drop_rune_rnd
    if L8_2 then
      L8_2 = A5_2.drop_rune_rnd
      L8_2 = #L8_2
      if 0 < L8_2 then
        L8_2 = require
        L9_2 = "window.rune.random_rune_modal"
        L8_2 = L8_2(L9_2)
        L9_2 = L8_2
        L10_2 = A5_2.drop_rune_rnd
        L11_2 = A2_2
        L9_2 = L9_2(L10_2, L11_2)
        L11_2 = L9_2
        L10_2 = L9_2.show
        L10_2(L11_2)
    end
    elseif L7_2 then
      L8_2 = L5_1.drop_rewards
      L9_2 = L7_2
      L10_2 = A2_2
      L8_2(L9_2, L10_2)
    end
  end
  if A2_2 then
    L9_2 = A2_2
    L8_2 = A2_2.free
    L8_2(L9_2)
  end
end

L29_1.drop_rewards = L37_1

function L37_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "anim_scene_w"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.needMouse = false
  L6_2 = L4_2
  L5_2 = L4_2.createWidget
  L7_2 = "SceneObjectWidget"
  L8_2 = "ng_common_object"
  L9_2 = MyGUI
  L9_2 = L9_2.IntCoord
  L10_2 = 0
  L11_2 = 0
  L12_2 = L4_2.size
  L12_2 = L12_2.width
  L13_2 = L4_2.size
  L13_2 = L13_2.height
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = MyGUI
  L10_2 = L10_2.Align
  L11_2 = ""
  L10_2 = L10_2(L11_2)
  L11_2 = ""
  L12_2 = ""
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = L5_1.create_delayed_container
  L7_2 = {}
  L8_2 = {}
  L9_2 = 70
  L10_2 = 130
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.pos = L8_2
  L7_2.scale = 0.75
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2
  L8_2 = A0_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  L10_2 = L7_2.controller
  L8_2(L9_2, L10_2)
  A0_2.skeleton = L7_2
  L8_2 = A0_2.skeleton
  L8_2 = L8_2.controller
  L9_2 = L8_2
  L8_2 = L8_2.StartAnimation
  L10_2 = A2_2
  L11_2 = true
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L7_2.transform
  L8_2.Translate = A3_2
  L9_2 = L6_2
  L8_2 = L6_2.AddObject
  L10_2 = L7_2.container
  L8_2(L9_2, L10_2)
  L5_2.object = L6_2
end

L29_1.load_anim = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.load_skeleton_animation
  L2_2 = {}
  L3_2 = "/images/animations/"
  L4_2 = A0_2.action
  L4_2 = L4_2.def
  L4_2 = L4_2.bg_anim
  L5_2 = ".nxa"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2.skelet = L3_2
  L2_2.scale = 0.45
  L1_2 = L1_2(L2_2)
  return L1_2
end

L29_1.get_anim_skeleton = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.action
  L1_2 = L1_2.def
  L1_2 = L1_2.hero_scale
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_hero_scale
    L1_2 = L1_2(L2_2)
  end
  L2_2 = L2_1
  L3_2 = L2_2
  L2_2 = L2_2.get_animations_info
  L4_2 = A0_2.action
  L4_2 = L4_2.def
  L4_2 = L4_2.hero
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.scale
  L2_2 = L2_2 * L1_2
  L3_2 = L8_1.load_skeleton_animation
  L4_2 = {}
  L5_2 = A0_2.action
  L5_2 = L5_2.def
  L5_2 = L5_2.hero
  L4_2.skelet = L5_2
  L4_2.shared = true
  L4_2.scale = L2_2
  L3_2 = L3_2(L4_2)
  return L3_2
end

L29_1.get_hero_skeleton = L37_1

function L37_1(A0_2)
  local L1_2
  L1_2 = 1.4
  return L1_2
end

L29_1.get_hero_scale = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L29_1.show_popup = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.sb_popup
  if not L3_2 then
    L3_2 = L14_1
    L4_2 = A0_2.root
    L5_2 = A0_2.action_name
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.sb_popup = L3_2
  end
  L3_2 = A0_2.sb_popup
  L4_2 = L3_2
  L3_2 = L3_2.update_info
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.sb_popup
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L29_1.show_reward_popup = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.rewards
    L7_2 = L7_2[1]
    L8_2 = nil
    L9_2 = L6_2.collection
    if L9_2 then
      L8_2 = L6_2.collection
    else
      L9_2 = L6_2.free_price
      if L9_2 then
        L8_2 = "free_price"
      else
        if L7_2 then
          L9_2 = L7_2.type
          L10_2 = L1_1.reward_type
          L10_2 = L10_2.skin
          if L9_2 == L10_2 then
            L9_2 = L6_2.rewards
            L9_2 = L9_2[2]
            if L9_2 then
              L9_2 = L6_2.rewards
              L9_2 = L9_2[2]
              L9_2 = L9_2.type
              L10_2 = L1_1.reward_type
              L10_2 = L10_2.item
              if L9_2 == L10_2 then
                L8_2 = "items_skin"
            end
          end
        end
        else
          if L7_2 then
            L9_2 = L7_2.type
            L10_2 = L1_1.reward_type
            L10_2 = L10_2.skin
            if L9_2 == L10_2 then
              L9_2 = L6_2.rewards
              L9_2 = L9_2[2]
              if L9_2 then
                L9_2 = L6_2.rewards
                L9_2 = L9_2[2]
                L9_2 = L9_2.type
                L10_2 = L1_1.reward_type
                L10_2 = L10_2.hero
                if L9_2 == L10_2 then
                  L8_2 = "hero_skin"
              end
            end
          end
          else
            if L7_2 then
              L9_2 = L7_2.type
              L10_2 = L1_1.extra_reward_type
              L10_2 = L10_2.pet_coins
              if L9_2 == L10_2 then
                L9_2 = L6_2.rewards
                L9_2 = L9_2[2]
                if L9_2 then
                  L9_2 = L6_2.rewards
                  L9_2 = L9_2[2]
                  L9_2 = L9_2.type
                  L10_2 = L1_1.reward_type
                  L10_2 = L10_2.pet_fragments
                  if L9_2 == L10_2 then
                    L8_2 = "pets"
                end
              end
            end
            else
              if L7_2 then
                L9_2 = L7_2.type
                L10_2 = L1_1.extra_reward_type
                L10_2 = L10_2.none
                if L9_2 == L10_2 then
                  L9_2 = L7_2.tag
                  if L9_2 ~= "" then
                    L8_2 = "universal_quantum"
                end
              end
              else
                if L7_2 then
                  L9_2 = L7_2.type
                  L10_2 = L1_1.extra_reward_type
                  L10_2 = L10_2.rune_rnd
                  if L9_2 == L10_2 then
                    L8_2 = "runes"
                end
                else
                  if L7_2 then
                    L9_2 = L7_2.type
                    L10_2 = L1_1.extra_reward_type
                    L10_2 = L10_2.item
                    if L9_2 == L10_2 then
                      L9_2 = L2_1.items
                      L9_2 = L9_2.by_id
                      L10_2 = L7_2.id
                      L9_2 = L9_2[L10_2]
                      L10_2 = L9_2.category
                      L11_2 = L1_1.item_category_types
                      L11_2 = L11_2.rune_spark
                      L10_2 = L10_2 == L11_2
                      L11_2 = L9_2.category
                      L12_2 = L1_1.item_category_types
                      L12_2 = L12_2.pet_soul_stone
                      L11_2 = L11_2 == L12_2
                      if L11_2 then
                        L8_2 = "pet_quantum"
                      elseif L10_2 then
                        L8_2 = "sparks"
                      else
                        L12_2 = L1_1.extra_reward_type
                        L12_2 = L12_2._tostring
                        L13_2 = L7_2.type
                        L8_2 = L12_2[L13_2]
                      end
                  end
                  elseif L7_2 then
                    L9_2 = L1_1.extra_reward_type
                    L9_2 = L9_2._tostring
                    L10_2 = L7_2.type
                    L8_2 = L9_2[L10_2]
                  else
                    L8_2 = "gems"
                  end
                end
              end
            end
          end
        end
      end
    end
    if L8_2 then
      L9_2 = L1_2[L8_2]
      if not L9_2 then
        L9_2 = {}
        L1_2[L8_2] = L9_2
      end
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2[L8_2]
      L11_2 = L6_2
      L9_2(L10_2, L11_2)
    end
  end
  return L1_2
end

L30_1.collect = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = "window_show"
  L1_2.k1 = "gems_purchase"
  L3_2 = A0_2.action_name
  L1_2.k2 = L3_2
  L1_2[1] = L2_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "window"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
end

L29_1.send_open_stat = L37_1

function L37_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  L3_2 = "event_sale"
  L2_2.type = "silver_tickets"
  L2_2.count = A1_2
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.event_sale
  L4_2 = L4_2.silver_tickets
  L2_2.value = L4_2
  L2_2[1] = L3_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "gain"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L29_1.send_tickets_stat = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2._animate_refresh
  if L3_2 then
    return
  end
  L3_2 = L2_1.action_settings
  L3_2 = L3_2.event_sale_reload_price
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gold
  if L3_2 > L4_2 then
    L5_2 = L25_1.need_more_gold
    L6_2 = {}
    L6_2.cost = L3_2
    L5_2(L6_2)
  else
    L5_2 = L12_1.event_sale_generate
    L6_2 = {}
    L6_2.collection = A2_2
    L5_2 = L5_2(L6_2)
    L6_2 = L4_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = {}
      L8_2 = "event_sale"
      L7_2.k1 = "refresh"
      L7_2.k2 = A2_2
      L7_2[1] = L8_2
      L8_2 = application
      L8_2 = L8_2.stat
      L9_2 = L8_2
      L8_2 = L8_2.spent
      L10_2 = {}
      L10_2.currency = "gold"
      L11_2 = L5_2.spent_gold
      L10_2.amount = L11_2
      L10_2.mechanics = L7_2
      L11_2 = L4_1.instance
      L11_2 = L11_2.model
      L11_2 = L11_2.user
      L11_2 = L11_2.resources
      L11_2 = L11_2.gold
      L10_2.value = L11_2
      L8_2(L9_2, L10_2)
      L9_2 = A0_2
      L8_2 = A0_2.animated_refresh
      L10_2 = A1_2
      L11_2 = A2_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

L29_1.on_refresh_click = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "area"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.containers
  L4_2 = L4_2[A2_2]
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "list"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.elements
  L6_2 = L6_2[A2_2]
  L7_2 = {}
  L7_2.phases = 3
  L7_2.hard = 5
  L7_2.time = 0.4
  L7_2.hide_time = 0.4
  L8_2 = Sandbox
  L8_2 = L8_2.LuaThread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
    L3_2.needMouse = false
    L5_2.needMouse = false
    L0_3 = L36_1
    L1_3 = A1_2
    L0_3(L1_3)
    L0_3 = 0
    L1_3 = nil
    L2_3 = {}
    L3_3 = 1
    L4_3 = L6_2
    L4_3 = #L4_3
    L5_3 = 1
    for L6_3 = L3_3, L4_3, L5_3 do
      L7_3 = L6_2[L6_3]
      L8_3 = L7_3.root
      L9_3 = L8_3
      L8_3 = L8_3.findWidget
      L10_3 = "element_root"
      L8_3 = L8_3(L9_3, L10_3)
      if L8_3 then
        L10_3 = L7_3
        L9_3 = L7_3.on_generate_update
        L9_3(L10_3)
        L9_3 = L24_1
        L10_3 = L8_3
        L11_3 = L7_2
        L9_3 = L9_3(L10_3, L11_3)
        L10_3 = table
        L10_3 = L10_3.insert
        L11_3 = L2_3
        L12_3 = {}
        L12_3.a = L9_3
        L12_3.e = L7_3
        L12_3.t = 0
        L10_3(L11_3, L12_3)
        L11_3 = L9_3
        L10_3 = L9_3.hide
        L10_3(L11_3)
        L10_3 = coroutine
        L10_3 = L10_3.yield
        L11_3 = 0.2
        L10_3 = L10_3(L11_3)
        L1_3 = L10_3
        L0_3 = L0_3 + L1_3
        L10_3 = #L2_3
        L11_3 = 1
        L12_3 = -1
        for L13_3 = L10_3, L11_3, L12_3 do
          L14_3 = L2_3[L13_3]
          L15_3 = L14_3.t
          L15_3 = L15_3 + L1_3
          L14_3.t = L15_3
          L15_3 = L14_3.t
          if 0.4 <= L15_3 then
            L15_3 = L14_3.e
            L16_3 = L15_3
            L15_3 = L15_3.fill_layout
            L15_3(L16_3)
            L15_3 = L14_3.a
            L16_3 = L15_3
            L15_3 = L15_3.show
            L15_3(L16_3)
            L15_3 = table
            L15_3 = L15_3.remove
            L16_3 = L2_3
            L17_3 = L13_3
            L15_3(L16_3, L17_3)
          end
        end
      end
    end
    while true do
      L3_3 = L2_3[1]
      if not L3_3 then
        break
      end
      L3_3 = coroutine
      L3_3 = L3_3.yield
      L3_3 = L3_3()
      L1_3 = L3_3
      L3_3 = #L2_3
      L4_3 = 1
      L5_3 = -1
      for L6_3 = L3_3, L4_3, L5_3 do
        L7_3 = L2_3[L6_3]
        L8_3 = L7_3.t
        L8_3 = L8_3 + L1_3
        L7_3.t = L8_3
        L8_3 = L7_3.t
        if 0.4 <= L8_3 then
          L8_3 = L7_3.e
          L9_3 = L8_3
          L8_3 = L8_3.fill_layout
          L8_3(L9_3)
          L8_3 = L7_3.a
          L9_3 = L8_3
          L8_3 = L8_3.show
          L8_3(L9_3)
          L8_3 = table
          L8_3 = L8_3.remove
          L9_3 = L2_3
          L10_3 = L6_3
          L8_3(L9_3, L10_3)
        end
      end
    end
    L3_3 = coroutine
    L3_3 = L3_3.yield
    L4_3 = 0.4
    L3_3(L4_3)
    L5_2.needMouse = true
    L3_2.needMouse = true
    A0_2._animate_refresh = nil
  end
  
  L8_2 = L8_2(L9_2)
  A0_2._animate_refresh = L8_2
  L8_2 = A0_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  L10_2 = A0_2._animate_refresh
  L8_2(L9_2, L10_2)
end

L29_1.animated_refresh = L37_1
return L29_1
