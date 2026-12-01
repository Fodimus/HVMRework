local L0_228679 = require, "utils.common"
local L0_228679, L1_228680 = L0_228679("utils.common"), "utils.common"
L1_228680 = require
local L1_228680, L2_228681 = L1_228680("ui.modal_base"), "ui.modal_base"
L2_228681 = require
local L2_228681, L3_228682 = L2_228681("model.commands"), "model.commands"
L3_228682 = require
local L3_228682, L4_228683 = L3_228682("model.defs"), "model.defs"
L4_228683 = require
local L4_228683, L5_228684 = L4_228683("model.constants"), "model.constants"
L5_228684 = require
local L5_228684, L6_228685 = L5_228684("client.utils"), "client.utils"
L6_228685 = require
local L6_228685, L7_228686 = L6_228685("client.context"), "client.context"
L7_228686 = require
local L7_228686, L8_228687 = L7_228686("ui.message_box"), "ui.message_box"
L8_228687 = require
local L8_228687, L9_228688 = L8_228687("ui.notification_popup"), "ui.notification_popup"
L9_228688 = require
local L9_228688, L10_228689 = L9_228688("ui.alpha_fade"), "ui.alpha_fade"
L10_228689 = require
local L10_228689, L11_228690 = L10_228689("ui.hero_cell"), "ui.hero_cell"
L11_228690 = require
local L11_228690, L12_228691 = L11_228690("ui.item_cell"), "ui.item_cell"
L12_228691 = require
local L12_228691, L13_228692 = L12_228691("ui.string"), "ui.string"
L13_228692 = require
local L13_228692, L14_228693 = L13_228692("ui.actions"), "ui.actions"
L14_228693 = require
local L14_228693, L15_228694 = L14_228693("ui.utils"), "ui.utils"
L15_228694 = require
local L15_228694, L16_228695 = L15_228694("ui.resource_drop_label"), "ui.resource_drop_label"
L16_228695 = require
local L16_228695, L17_228696 = L16_228695("ui.anim.chest"), "ui.anim.chest"
L17_228696 = require
local L17_228696, L18_228697 = L17_228696("window.recommended_squads_bosses_modal"), "window.recommended_squads_bosses_modal"
L18_228697 = require
L18_228697 = L18_228697("model.modifiers")
local L19_228698 = L0_228679.class, L1_228680
local L19_228698, L20_228699 = L19_228698(L1_228680), L1_228680
L19_228698.name = "boss_battle_start"

function L20_228699(A0_228700, A1_228701)
  L19_228698.baseclass._init(A0_228700)
  local L3_228702 = L19_228698.baseclass._init
  A0_228700.data = A1_228701
  A0_228700.layout = "ui/battle_start/campaign_boss_window.layout"
end

L19_228698._init = L20_228699

function L20_228699(A0_228703)
  L19_228698.baseclass.on_show(A0_228703)
  L6_228685.instance:set_user_profile_data("last_boss_view_at", L6_228685.instance:server_time())
  A0_228703.energy_label = L15_228694(A0_228703.root:findWidget("common_energy_label"), A0_228703)
  A0_228703:fill_info()
  local L1_228704, L2_228705 = application.stat.send_event, application.stat, "window"
  local L3_228706 = "window", {
    "mechanics_open",
    k1 = "bosses"
  }
  local L5_228708 = {
    "mechanics_open",
    k1 = "bosses"
  }
  L1_228704(L2_228705, L3_228706, L5_228708)
end

L19_228698.on_show = L20_228699

function L20_228699(A0_228709)
  L19_228698.baseclass.on_close(A0_228709)
  A0_228709.energy_label:discard()
  local L2_228710 = A0_228709.energy_label.discard
end

L19_228698.on_close = L20_228699

function L20_228699(A0_228711)
  local L1_228712, L2_228713, L3_228714
  L1_228712 = L6_228685.instance
  L1_228712 = L1_228712.model
  L1_228712 = L1_228712.bosses
  L2_228713 = A0_228711.data
  L2_228713 = L2_228713.id
  L1_228712 = L1_228712[L2_228713]
  L2_228713 = A0_228711.data
  L2_228713 = L2_228713.level
  L3_228714 = assert
  local L4_228715 = L1_228712.get_level_def, L1_228712, L2_228713
  L4_228715 = L4_228715(L1_228712, L2_228713)
  L3_228714 = L3_228714(L4_228715, L4_228715(L1_228712, L2_228713))
  L4_228715 = L6_228685.instance
  L4_228715 = L4_228715.model
  L4_228715 = L4_228715.boss_stages
  L4_228715 = L4_228715[L3_228714.id]
  local L5_228716 = L4_228715:get_boss_health()
  local L6_228717 = math.ceil, A0_228711.data
  local L6_228717, L7_228718 = L6_228717(L5_228716 * (A0_228711.data.progress or 0) / 100), L5_228716 * (A0_228711.data.progress or 0) / 100
  L7_228718 = L0_228679.format
  local L8_228719 = {
    TRSTR["pve_boss." .. A0_228711.data.def.name .. ".description"]
  }, TRSTR
  L7_228718 = L7_228718(L8_228719)
  L8_228719 = TRSTR
  local L9_228720 = "pve_boss.", A0_228711.data
  L9_228720 = L9_228720 .. A0_228711.data.def.name .. ".name"
  L8_228719 = L8_228719[L9_228720]
  L9_228720 = L3_228714.energy_cost
  L9_228720 = L9_228720 or 0
  A0_228711._energy_cost = L9_228720
  A0_228711.root.caption = L8_228719
  A0_228711.root:findWidget("boss_icon").image = L14_228693.get_avatar_image(A0_228711.data.icon)
  A0_228711.root:findWidget("boss_info").caption = L7_228718
  A0_228711.root:findWidget("level_label").caption = TRSTR["battlestart.level"] .. " #0fe7ff" .. A0_228711.data.level
  A0_228711.root:findWidget("energy_label").caption = TRSTR["battlestart.energy"] .. " #0fe7ff" .. L9_228720 .. "#ffffff" .. TRSTR.icon_energy
  A0_228711.root:findWidget("progress").progressPosition = A0_228711.data.progress
  A0_228711.root:findWidget("progress_label").caption = A0_228711.data.progress .. "%"
  local L12_228723 = A0_228711.root:findWidget("boss_health_label")
  L12_228723.caption = L0_228679.format({
    TRSTR["pve_boss.hp_format"],
    curr = L12_228691.int_to_string(L6_228717),
    max = L12_228691.int_to_string(L5_228716)
  })
  L12_228723 = L1_228712.get_level_progress
  local L12_228723, L11_228722 = L12_228723(L1_228712)
  local L13_228724 = L18_228697.has_modifier(L6_228685.instance, "boss_attempts", L6_228685.instance:server_time()), L18_228697.has_modifier(L6_228685.instance, "boss_attempts", L6_228685.instance:server_time()) and "#67EF54" or "", L11_228722
  local L14_228725, L15_228726 = (L18_228697.has_modifier(L6_228685.instance, "boss_attempts", L6_228685.instance:server_time()) and "#67EF54" or "") .. L11_228722, A0_228711.root.findWidget, A0_228711.root, "try_label"
  L15_228726 = L15_228726(A0_228711.root, "try_label")
  L15_228726.caption = L0_228679.format({
    TRSTR["pve_boss.try_format_long"],
    curr = L12_228723,
    max = L14_228725
  })
  L15_228726 = A0_228711.fill_loot
  local L16_228727, L17_228728 = A0_228711, L1_228712:get_win_chest_def()
  L15_228726(L16_228727, L17_228728, L1_228712:get_win_chest_def())
end

L19_228698.fill_info = L20_228699

function L20_228699(A0_228729, A1_228730)
  local L2_228731, L3_228732, L4_228733
  L2_228731 = L6_228685.instance
  L2_228731 = L2_228731.model
  L2_228731 = L2_228731.bosses
  L3_228732 = A0_228729.data
  L3_228732 = L3_228732.id
  L2_228731 = L2_228731[L3_228732]
  L3_228732 = A1_228730.type
  L4_228733 = L2_228731.level
  L4_228733 = L4_228733 > L2_228731.completed_level
  A0_228729.root:findWidget("chest_name").caption = TRSTR["chest." .. L3_228732 .. ".name"]
  A0_228729.root:findWidget("chest_descr").caption = L4_228733 and TRSTR["pve_boss.first_chest_descr"] or TRSTR["pve_boss.chest_descr"]
  local L5_228734 = A0_228729.root.findWidget, A0_228729.root, "scene"
  L5_228734 = L5_228734(A0_228729.root, "scene")
  local L6_228735 = A0_228729.root.findWidget, A0_228729.root, "item_container"
  L6_228735 = L6_228735(A0_228729.root, "item_container")
  local L7_228736 = L16_228695()
  L7_228736:load({
    type = L3_228732,
    widget = L5_228734,
    pos = {
      L5_228734.width / 2,
      L5_228734.height - 10
    },
    scale = 0.3
  })
  local L8_228737, L9_228738 = L7_228736.play, L7_228736, "static"
  L8_228737(L9_228738, "static", true)
  L8_228737 = A0_228729.data
  L8_228737 = L8_228737.level
  L9_228738 = assert
  local L10_228739 = L2_228731.get_level_def, L2_228731, L8_228737
  L10_228739 = L10_228739(L2_228731, L8_228737)
  L9_228738 = L9_228738(L10_228739, L10_228739(L2_228731, L8_228737))
  L10_228739 = L6_228685.instance
  L10_228739 = L10_228739.model
  L10_228739 = L10_228739.boss_stages
  L10_228739 = L10_228739[L9_228738.id]
  local L11_228740 = L10_228739:get_boss_health()
  local L15_228744 = A0_228729.root:findWidget("gold_descr"), L0_228679.format, {
    TRSTR["pve_boss.gold_amount_descr"],
    count = L12_228691.int_to_string(L11_228740 * L9_228738.boss_money),
    resource = TRSTR.icon_gold
  }, TRSTR["pve_boss.gold_amount_descr"], L12_228691.int_to_string
  local L17_228746 = L0_228679.format, {
    TRSTR["pve_boss.gold_amount_descr"],
    count = L12_228691.int_to_string(L11_228740 * L9_228738.boss_money),
    resource = TRSTR.icon_gold
  }, TRSTR["pve_boss.gold_amount_descr"], L12_228691.int_to_string(L11_228740 * L9_228738.boss_money)
  L17_228746 = L17_228746({
    TRSTR["pve_boss.gold_amount_descr"],
    count = L12_228691.int_to_string(L11_228740 * L9_228738.boss_money),
    resource = TRSTR.icon_gold
  })
  L15_228744.caption = L17_228746
  L15_228744 = L11_228690.resource_cell
  L17_228746 = L6_228735
  L15_228744(L17_228746, {resource_name = "money"})
  local L14_228743 = {resource_name = "money"}
end

L19_228698.fill_loot = L20_228699

function L20_228699(A0_228747, A1_228748, A2_228749)
  local L3_228750
  L3_228750 = A2_228749 or {}
  local L4_228751, L5_228752 = L6_228685.instance:server_time(), L6_228685.instance
  L5_228752 = A0_228747._energy_cost
  local L6_228753 = L6_228685.instance.model.user.get_energy, L6_228685.instance.model.user, L4_228751
  L6_228753 = L6_228753(L6_228685.instance.model.user, L4_228751)
  if L5_228752 > L6_228753 then
    if L3_228750.check_energy then
      return
    end
    L3_228750.check_energy = true
    local L11_228758 = L13_228692.add_energy
    local L12_228759 = {}
    L12_228759.text = L0_228679.format({
      TRSTR["battle.need_more_energy_to_start_format"],
      energy_cost = L5_228752,
      energy_icon = TRSTR.icon_energy
    })
    
    function L12_228759.wait_callback()
      local L1_228760 = A0_228747.go_next, A0_228747, A1_228748
      local L2_228761 = A0_228747, A1_228748, L3_228750
      L1_228760(L2_228761, A1_228748, L3_228750)
      local L3_228762 = A1_228748
    end
    
    L11_228758(L12_228759)
    return
  end
  A0_228747.accepted = true
  L12_228759 = A0_228747
  L11_228758 = A0_228747.close
  L11_228758(L12_228759, {mute = true})
  local L9_228756 = {mute = true}
end

L19_228698.go_next = L20_228699

function L20_228699(A0_228763, A1_228764)
  A0_228763:go_next(A1_228764)
  local L4_228765 = A0_228763.go_next
end

L19_228698.on_next_MouseButtonClick = L20_228699

function L20_228699(A0_228766, A1_228767)
  local L4_228769 = L17_228696(A0_228766.data.def.id, A0_228766.data.level)
  L4_228769 = L4_228769.show
  L4_228769(L4_228769)
end

L19_228698.on_squads_button_MouseButtonClick = L20_228699
return L19_228698
