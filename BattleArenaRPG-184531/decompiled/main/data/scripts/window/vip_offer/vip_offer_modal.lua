local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.vip.vip_shop_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.common"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.donate_id = 2001
L8_1.alternative_donate_id = 2002
L9_1 = {}
L10_1 = {}
L10_1.icon = "gamedata/art/vip_offer/icon_portal.nxi"
L10_1.description = "vip_offer.proposal.extra_portal_attempts"
L11_1 = {}
L11_1.icon = "gamedata/art/vip_offer/icon_energy.nxi"
L11_1.description = "vip_offer.proposal.additional_energy_purchases"
L12_1 = {}
L12_1.icon = "gamedata/art/vip_offer/icon_x2_button.nxi"
L12_1.description = "vip_offer.proposal.battle_speed_up"
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L8_1.benefits = L9_1
L7_1[1] = L8_1
L8_1 = {}
L8_1.donate_id = 2003
L9_1 = {}
L10_1 = {}
L10_1.icon = "gamedata/art/vip_offer/icon_portal.nxi"
L10_1.description = "vip_offer.proposal.numerous_portal_attempts"
L11_1 = {}
L11_1.icon = "gamedata/art/vip_offer/icon_campaign.nxi"
L11_1.description = "vip_offer.proposal.numerous_campaign_attempts"
L12_1 = {}
L12_1.icon = "gamedata/art/vip_offer/icon_raid.nxi"
L12_1.description = "vip_offer.proposal.instant_raid_battle"
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L8_1.benefits = L9_1
L7_1[4] = L8_1

function L8_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = L0_1.instance
  L0_2 = L0_2.model
  L0_2 = L0_2.user
  L1_2 = L0_2
  L0_2 = L0_2.get_vip_level
  L0_2 = L0_2(L1_2)
  L1_2 = nil
  L2_2 = pairs
  L3_2 = L7_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    if L5_2 > L0_2 and (not L1_2 or L5_2 < L1_2) then
      L1_2 = L5_2
    end
  end
  L2_2 = L7_1[L1_2]
  if L2_2 then
    L3_2 = L4_1.settings
    L3_2 = L3_2.vip_offer_for_month
    if L3_2 then
      L3_2 = L2_2.alternative_donate_id
      if L3_2 then
        L3_2 = L2_2.alternative_donate_id
        L2_2.donate_id = L3_2
      end
    end
    L3_2 = L0_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.donate
    L4_2 = L2_2.donate_id
    L3_2 = L3_2[L4_2]
    L5_2 = L3_2
    L4_2 = L3_2.get_geo_info
    L6_2 = L2_2.donate_id
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2.enabled
    L2_2.donate_id = L5_2
  end
  return L2_2
end

L9_1 = L3_1.class
L10_1 = L2_1
L9_1 = L9_1(L10_1)
L9_1.name = "vip_offer_modal"

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/vip_offer/vip_offer_window.layout"
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L2_2 = 1
  L3_2 = 3
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findSkinWidget
    L8_2 = "slot"
    L9_2 = L5_2
    L10_2 = "_icon"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L1_2.benefits
    L7_2 = L7_2[L5_2]
    L7_2 = L7_2.icon
    L6_2.texture = L7_2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findSkinWidget
    L8_2 = "slot"
    L9_2 = L5_2
    L10_2 = "_description"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L8_2 = L1_2.benefits
    L8_2 = L8_2[L5_2]
    L8_2 = L8_2.description
    L7_2 = L7_2[L8_2]
    L6_2.caption = L7_2
  end
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetTexture
  L4_2 = "gamedata/art/offer_packs/bg_girl.nxi"
  L5_2 = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L2_2.Filtered = true
  L3_2 = {}
  L3_2.w = 365
  L3_2.h = 586
  L3_2.x = 68
  L4_2 = Sandbox
  L4_2 = L4_2.ImageBox
  L4_2 = L4_2()
  L4_2.Texture = L2_2
  L6_2 = L4_2
  L5_2 = L4_2.SetTextureRect
  L7_2 = 0
  L8_2 = 0
  L9_2 = L3_2.w
  L10_2 = L3_2.x
  L9_2 = L9_2 + L10_2
  L10_2 = L3_2.h
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = L4_2
  L5_2 = L4_2.SetSize
  L7_2 = L3_2.w
  L8_2 = L3_2.x
  L7_2 = L7_2 + L8_2
  L8_2 = L3_2.h
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "vip_girl_spot"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.width
  L7_2 = L3_2.w
  L6_2 = L6_2 / L7_2
  L7_2 = L3_1.new
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.SpriteBox
  L9_2 = L9_2()
  L8_2.Image = L4_2
  L10_2 = {}
  L11_2 = L5_2.left
  L12_2 = L5_2.top
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2.Pos = L10_2
  L10_2 = {}
  L11_2 = L5_2.width
  L12_2 = L3_2.x
  L12_2 = L12_2 * L6_2
  L11_2 = L11_2 + L12_2
  L12_2 = L5_2.height
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2.Size = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = L6_1.create_delayed_container
  L9_2 = {}
  L10_2 = {}
  L11_2 = 100
  L12_2 = 150
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.pos = L10_2
  L9_2.scale = 0.5
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.AddObject
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L9_2.ScaleX = -0.96
  L9_2.ScaleY = 0.98
  L10_2 = {}
  L11_2 = L3_2.w
  L11_2 = L11_2 * L6_2
  L12_2 = 5
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.Translate = L10_2
  L5_2.object = L8_2
  L10_2 = L4_1.donate
  L10_2 = L10_2.by_id
  L11_2 = L1_2.donate_id
  L10_2 = L10_2[L11_2]
  L11_2 = L5_1
  L12_2 = L11_2
  L11_2 = L11_2.get_localized_price
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L10_2.length
  L13_2 = L0_1.instance
  L13_2 = L13_2.model
  L13_2 = L13_2.donate
  L14_2 = L1_2.donate_id
  L13_2 = L13_2[L14_2]
  L14_2 = L13_2
  L13_2 = L13_2.gems_all
  L13_2 = L13_2(L14_2)
  L14_2 = L10_2.gems
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "proposal_summary"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L3_1.format
  L17_2 = {}
  L18_2 = TRSTR
  L18_2 = L18_2["vip_offer.proposal_summary"]
  L17_2.gems = L13_2
  L17_2.days = L12_2
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L15_2.caption = L16_2
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findSkinWidget
  L17_2 = "card_activation_text"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L3_1.format
  L17_2 = {}
  L18_2 = TRSTR
  L18_2 = L18_2["vip_offer.activate_subscription_card"]
  L17_2.days = L12_2
  L17_2.price = L11_2
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L15_2.caption = L16_2
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findSkinWidget
  L17_2 = "bonus_amount"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L3_1.format
  L17_2 = {}
  L18_2 = "+"
  L19_2 = L14_2
  L20_2 = "#{icon_gems}"
  L18_2 = L18_2 .. L19_2 .. L20_2
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L15_2.caption = L16_2
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L8_1
    L0_3 = L0_3()
    if L0_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.hide_modal
      L1_3(L2_3)
      L1_3 = L4_1.donate
      L1_3 = L1_3.by_id
      L2_3 = L0_3.donate_id
      L1_3 = L1_3[L2_3]
      L2_3 = L1_1.purchas_item_select
      L3_3 = L1_3
      L4_3 = A0_2
      L5_3 = nil
      L6_3 = true
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
      if L2_3 then
        A0_2.accepted = true
        L2_3 = application
        L2_3 = L2_3.stat
        L3_3 = L2_3
        L2_3 = L2_3.send_event
        L4_3 = "activated"
        L5_3 = {}
        L5_3.mechanics = "subscription"
        L6_3 = L1_3.length
        L5_3.k1 = L6_3
        L2_3(L3_3, L4_3, L5_3)
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.close
        L2_3(L3_3)
      else
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.show_modal
        L2_3(L3_3)
      end
    end
  end
  
  L1_2(L2_2, L3_2)
end

L9_1.on_activate_btn_MouseButtonClick = L10_1
return L9_1
