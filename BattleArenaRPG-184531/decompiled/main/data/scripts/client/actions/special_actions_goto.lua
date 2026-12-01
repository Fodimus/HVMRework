local L0_85691, L4_85695 = require, "client.context"
L0_85691 = L0_85691(L4_85695)
L4_85695 = require
local L4_85695, L2_85693 = L4_85695("ui.actions"), "ui.actions"
L2_85693 = require
local L2_85693, L3_85694 = L2_85693("ui.scene_manager"), "ui.scene_manager"
L3_85694 = {}

function L3_85694.campaign_drop()
  local L1_85696, L2_85697 = L2_85693:present("CampaignScene"), L2_85693:present("CampaignScene").open_last_chapter_by_hard, L2_85693:present("CampaignScene"), 1
  L2_85697(L2_85693:present("CampaignScene"), 1)
  local L3_85698 = L2_85693:present("CampaignScene")
end

function L3_85694.campaign_hard_drop()
  local L1_85699, L2_85700 = L2_85693:present("CampaignScene"), L2_85693:present("CampaignScene").open_last_chapter_by_hard, L2_85693:present("CampaignScene"), 2
  L2_85700(L2_85693:present("CampaignScene"), 2)
  local L3_85701 = L2_85693:present("CampaignScene")
end

function L3_85694.campaign_expert_drop()
  local L1_85702, L2_85703 = L2_85693:present("CampaignScene"), L2_85693:present("CampaignScene").open_last_chapter_by_hard, L2_85693:present("CampaignScene"), 3
  L2_85703(L2_85693:present("CampaignScene"), 3)
  local L3_85704 = L2_85693:present("CampaignScene")
end

function L3_85694.trialland_drop()
  local L1_85705 = L2_85693.present, L2_85693, "PortalMapSceneTrial"
  L1_85705(L2_85693, "PortalMapSceneTrial")
  local L2_85706 = L2_85693
end

function L3_85694.portal_drop()
  local L1_85707 = L2_85693.present, L2_85693, "PortalMapSceneTime"
  L1_85707(L2_85693, "PortalMapSceneTime")
  local L2_85708 = L2_85693
end

function L3_85694.guards_island_drop()
  local L1_85709 = L2_85693.present, L2_85693, "PortalMapSceneBosses"
  L1_85709(L2_85693, "PortalMapSceneBosses")
  local L2_85710 = L2_85693
end

function L3_85694.active_hronoportal()
  local L1_85711 = L2_85693.present, L2_85693, "PortalMapSceneTime"
  L1_85711(L2_85693, "PortalMapSceneTime")
  local L2_85712 = L2_85693
end

function L3_85694.active_trialland()
  local L1_85713 = L2_85693.present, L2_85693, "PortalMapSceneTrial"
  L1_85713(L2_85693, "PortalMapSceneTrial")
  local L2_85714 = L2_85693
end

function L3_85694.spaceport_coins()
  local L1_85715 = L2_85693.present, L2_85693, "SpaceportScene"
  L1_85715(L2_85693, "SpaceportScene")
  local L2_85716 = L2_85693
end

function L3_85694.spaceport_gold()
  local L1_85717 = L2_85693.present, L2_85693, "SpaceportScene"
  L1_85717(L2_85693, "SpaceportScene")
  local L2_85718 = L2_85693
end

function L3_85694.spaceport_addition_chance()
  local L1_85719 = L2_85693.present, L2_85693, "SpaceportScene"
  L1_85719(L2_85693, "SpaceportScene")
  local L2_85720 = L2_85693
end

function L3_85694.guild_chest()
  local L1_85721 = L2_85693.present, L2_85693, "ArenaScene"
  L1_85721(L2_85693, "ArenaScene")
  local L2_85722 = L2_85693
end

function L3_85694.purchase_double_energy()
  L1_85692.add_energy()
end

function L3_85694.discount_high_quality_items()
  local L0_85723
  L0_85723 = L0_85691.instance
  local L1_85724 = L0_85723:server_time()
  if L0_85723.model.shop_pirate_ship:is_summoned(L1_85724) then
  else
    local L2_85725 = L0_85723.model.shop_trade_ship:is_summoned(L1_85724)
    if L0_85723.model.shop_trade_ship:is_summoned(L1_85724) then
      L2_85725 = require
      L2_85725 = L2_85725("window.shop.shop_special_modal")
      local L3_85726 = L2_85725, "trade_ship"
      L3_85726 = L3_85726("trade_ship")
      L3_85726:show()
      local L4_85727, L5_85728 = L3_85726.show, L3_85726
    end
  end
end

function L3_85694.sale_day()
  local L0_85729 = require, "window.vip.vip_shop_modal"
  L0_85729 = L0_85729("window.vip.vip_shop_modal")
  local L1_85730 = L0_85729()
  local L2_85731, L3_85732 = L1_85730.show_with_scroll, L1_85730, "vip_cell_sale_day"
  L2_85731(L3_85732, "vip_cell_sale_day")
  local L4_85733 = "vip_cell_sale_day"
end

function L3_85694.calendar_event()
  require("window.calendar_modal")():show()
  local L1_85734 = require("window.calendar_modal")().show
end

function L3_85694.soulstone_sale()
  require("window.heroes_info.heroes_info_modal")():show()
  local L1_85735 = require("window.heroes_info.heroes_info_modal")().show
end

return L3_85694
