local L0_73033 = require, "utils.common"
local L0_73033, L1_73034 = L0_73033("utils.common"), "utils.common"
L1_73034 = require
local L1_73034, L2_73035 = L1_73034("ui.scene_manager"), "ui.scene_manager"
L2_73035 = require
local L2_73035, L3_73036 = L2_73035("ui.utils"), "ui.utils"
L3_73036 = require
local L3_73036, L4_73037 = L3_73036("model.commands"), "model.commands"
L4_73037 = require
local L4_73037, L5_73038 = L4_73037("client.context"), "client.context"
L5_73038 = require
L5_73038 = L5_73038("alerts.buy_points_modal_base")
local L6_73039 = L0_73033.class, L5_73038
local L6_73039, L7_73040 = L6_73039(L5_73038), L5_73038
L6_73039.name = "buy_elixir"

function L7_73040(A0_73041, A1_73042)
  local L3_73043 = L6_73039.baseclass._init, A0_73041, A1_73042
  L3_73043(A0_73041, A1_73042)
  local L4_73044 = A0_73041
  A0_73041.point_name = "elixir"
  A0_73041.layout = "ui/alerts/buy_points_with_text.layout"
end

L6_73039._init = L7_73040

function L7_73040(A0_73045)
  L6_73039.baseclass.on_show(A0_73045)
  local L1_73046, L2_73047 = A0_73045.root.findWidget, A0_73045.root, "text"
  local L1_73046, L3_73048 = L1_73046(L2_73047, "text"), "text"
  L2_73047 = TRSTR
  L2_73047 = L2_73047["elixir.descr"]
  L1_73046.caption = L2_73047
end

L6_73039.on_show = L7_73040

function L7_73040(A0_73049, A1_73050)
  local L3_73051, L4_73052 = L4_73037.instance, L4_73037.instance.model.user.get_elixir_info, L4_73037.instance.model.user, A1_73050
  local L4_73052, L5_73053 = L4_73052(L4_73037.instance.model.user, A1_73050), L4_73037.instance.model.user
  A0_73049.info = L4_73052
  L4_73052 = A0_73049.info
  L4_73052 = L4_73052.amount
  A0_73049.amount = L4_73052
end

L6_73039.get_action_info = L7_73040

function L7_73040(A0_73054, A1_73055)
  return A1_73055.buy_elixir_max
end

L6_73039.get_resets = L7_73040

function L7_73040(A0_73056)
  local L1_73057 = L3_73036.reset_cooldown, {type = "point", category = "elixir"}
  L1_73057 = L1_73057({type = "point", category = "elixir"})
  local L2_73058, L3_73059 = L4_73037.instance.execute_drop, L4_73037.instance, L1_73057
  L2_73058 = L2_73058(L3_73059, L1_73057)
  if L2_73058 then
    A0_73056.accepted = true
    L3_73059 = {
      "purchase_elixir"
    }
    L3_73059.k3 = L4_73037.instance.model.islands:get_level()
    application.stat:spent({
      currency = "gems",
      amount = A0_73056.info.cost,
      mechanics = L0_73033.merge(L3_73059, {
        k2 = A0_73056.elixir_amount
      }),
      value = L4_73037.instance.model.user.resources.gems
    })
    application.stat:receive({
      currency = "elixir",
      amount = A0_73056.amount,
      mechanics = L3_73059,
      value = L4_73037.instance.model.user.resources.elixir
    })
    local L4_73060 = A0_73056.root.findWidget, A0_73056.root, "buy_button"
    L4_73060 = L4_73060(A0_73056.root, "buy_button")
    local L5_73061 = L1_73034.current_scene.drop_resource, L1_73034.current_scene, {
      locker = L2_73058:get_locker("elixir"),
      start_pos = L2_73035.absolute_center(L4_73060),
      count = A0_73056.amount,
      cmd = L1_73057
    }
    local L10_73066 = L1_73034.current_scene, {
      locker = L2_73058:get_locker("elixir"),
      start_pos = L2_73035.absolute_center(L4_73060),
      count = A0_73056.amount,
      cmd = L1_73057
    }, L2_73058:get_locker("elixir")
    L5_73061(L10_73066, {
      locker = L2_73058:get_locker("elixir"),
      start_pos = L2_73035.absolute_center(L4_73060),
      count = A0_73056.amount,
      cmd = L1_73057
    })
    L5_73061 = ui_event_sound
    L10_73066 = "tap_gui"
    L5_73061(L10_73066)
  end
end

L6_73039.add_points = L7_73040
return L6_73039
