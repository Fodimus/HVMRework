local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.drop_with_arena"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.product_id = L7_1
L7_1 = {}
L7_1.type = "string"
L6_1.transaction = L7_1
L7_1 = {}
L7_1.type = "boolean"
L6_1.sandbox = L7_1
L7_1 = {}
L7_1.type = "string"
L6_1.type = L7_1
L7_1 = {}
L7_1.type = "string"
L6_1.currency = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.currency_amount = L7_1
L7_1 = {}
L7_1.type = "number"
L7_1.optional = true
L6_1.purchased_at = L7_1
L7_1 = {}
L7_1.type = "number"
L7_1.optional = true
L6_1.mail_id = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "donate"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1
L6_1 = {}
L6_1.special = "hero_packs"
L6_1.type_s = "type_s"
L6_1.artifact = "artifact"
L6_1.return_reward = "return_reward"

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L2_2 = A0_2.args
  L2_2 = L2_2.purchased_at
  if not L2_2 then
    L2_2 = A1_2.exec_time
  end
  L3_2 = L2_1.donate
  L3_2 = L3_2.by_id
  L4_2 = A0_2.args
  L4_2 = L4_2.product_id
  L3_2 = L3_2[L4_2]
  L4_2 = A1_2.ds
  L4_2 = L4_2.donate
  L5_2 = A0_2.args
  L5_2 = L5_2.product_id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.state
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1.donate_state
  L6_2 = L6_2.available
  if L5_2 ~= L6_2 then
    L6_2 = L3_1.donate_state
    L6_2 = L6_2.active
    if L5_2 == L6_2 then
      L7_2 = L4_2
      L6_2 = L4_2.is_subscribe
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = log
        L6_2 = L6_2.debug
        L7_2 = "[donate] subscribe update in active state"
        L8_2 = A0_2.args
        L8_2 = L8_2.product_id
        L6_2(L7_2, L8_2)
    end
    else
      L6_2 = L3_2.subscription
      if not L6_2 then
        L6_2 = A0_2.throw
        L7_2 = "not available"
        L6_2(L7_2)
      end
    end
  end
  L6_2 = L2_1.vip_levels
  L6_2 = L6_2.by_level
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.vip_points
  L8_2 = 0
  L9_2 = L3_2.vip_points
  if not L9_2 then
    L9_2 = L3_2.gems
  end
  L10_2 = L7_2 + L9_2
  L11_2 = ipairs
  L12_2 = L2_1.vip_levels
  L12_2 = L12_2.by_level_sorted
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.required_base_crystal
    if L10_2 >= L16_2 then
      L8_2 = L15_2.level
    end
  end
  L11_2 = {}
  A0_2.rewards = L11_2
  L11_2 = L3_2.type
  if L11_2 then
    L11_2 = L3_1.donate_type
    L11_2 = L11_2._tostring
    L12_2 = L3_2.type
    L11_2 = L11_2[L12_2]
    L11_2 = L6_1[L11_2]
  end
  if L11_2 then
    L12_2 = nil
    L13_2 = assert
    L14_2 = A1_2.model
    L14_2 = L14_2.actions
    L15_2 = L14_2
    L14_2 = L14_2.get_for_donate
    L16_2 = L11_2
    L17_2 = L2_2
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2 = L14_2(L15_2, L16_2, L17_2)
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
    L14_2 = L13_2.active
    if L14_2 then
      L12_2 = L13_2
      L14_2 = ipairs
      L15_2 = L13_2.sale_def
      L15_2 = L15_2.variants
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      for L17_2, L18_2 in L14_2, L15_2, L16_2 do
        L19_2 = L18_2.donate_id
        L20_2 = A0_2.args
        L20_2 = L20_2.product_id
        if L19_2 == L20_2 then
          L19_2 = log
          L19_2 = L19_2.debug
          L20_2 = "drop from action"
          L21_2 = L11_2
          L19_2(L20_2, L21_2)
          L19_2 = table
          L19_2 = L19_2.insert
          L20_2 = A0_2.rewards
          L21_2 = {}
          L22_2 = L3_1.reward_type
          L22_2 = L22_2.item
          L21_2.type = L22_2
          L22_2 = L13_2.sale_def
          L22_2 = L22_2.item_id
          L21_2.id = L22_2
          L22_2 = L18_2.count
          if not L22_2 then
            L22_2 = 1
          end
          L23_2 = L13_2.sale_def
          L23_2 = L23_2.count_mult
          L22_2 = L22_2 * L23_2
          L21_2.amount = L22_2
          L19_2(L20_2, L21_2)
          L19_2 = L3_2.type
          L20_2 = L3_1.donate_type
          L20_2 = L20_2.artifact
          if L19_2 == L20_2 then
            L19_2 = A1_2.ds
            L19_2 = L19_2.actions
            L19_2 = L19_2.artifact
            L20_2 = L19_2
            L19_2 = L19_2.get_bonus_items_by_rank
            L21_2 = L2_1.action_settings
            L21_2 = L21_2.action_artifact_item_quality
            L22_2 = L18_2.id
            L21_2 = L21_2[L22_2]
            L19_2 = L19_2(L20_2, L21_2)
            L20_2 = ipairs
            L21_2 = L19_2
            L20_2, L21_2, L22_2 = L20_2(L21_2)
            for L23_2, L24_2 in L20_2, L21_2, L22_2 do
              L25_2 = table
              L25_2 = L25_2.insert
              L26_2 = A0_2.rewards
              L27_2 = {}
              L28_2 = L3_1.reward_type
              L28_2 = L28_2.item
              L27_2.type = L28_2
              L28_2 = L24_2.id
              L27_2.id = L28_2
              L28_2 = L24_2.amount
              L27_2.amount = L28_2
              L25_2(L26_2, L27_2)
            end
          end
        end
      end
    end
    if L12_2 then
      L15_2 = L4_2
      L14_2 = L4_2.get_purchases_from
      L16_2 = L12_2.start_at
      L14_2 = L14_2(L15_2, L16_2)
      L14_2 = L14_2 + 1
      L4_2.purchase_count = L14_2
      L14_2 = L3_2.type
      L15_2 = L3_1.donate_type
      L15_2 = L15_2.special
      if L14_2 == L15_2 then
        L14_2 = L12_2.start_at
        L15_2 = A1_2.ds
        L15_2 = L15_2.actions
        L15_2 = L15_2[L11_2]
        L15_2 = L15_2.bulk_can_be_given_from
        if L14_2 > L15_2 then
          L14_2 = A1_2.ds
          L14_2 = L14_2.actions
          L14_2 = L14_2[L11_2]
          L14_2.last_bulk_reward_taken = 0
          L14_2 = A1_2.ds
          L14_2 = L14_2.actions
          L14_2 = L14_2[L11_2]
          L15_2 = L14_2
          L14_2 = L14_2.set_items_to_give
          L16_2 = L2_2
          L14_2(L15_2, L16_2)
        end
        L14_2 = A1_2.ds
        L14_2 = L14_2.actions
        L14_2 = L14_2[L11_2]
        L15_2 = L12_2.start_at
        L14_2.bulk_can_be_given_from = L15_2
      else
        L14_2 = L3_2.type
        L15_2 = L3_1.donate_type
        L15_2 = L15_2.artifact
        if L14_2 == L15_2 then
          L14_2 = A1_2.ds
          L14_2 = L14_2.actions
          L14_2 = L14_2.artifact
          L15_2 = L12_2.start_at
          L14_2.bulk_can_be_given_from = L15_2
        end
      end
    end
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.newbie
  if L12_2 == L13_2 then
    L12_2 = A1_2.model
    L12_2 = L12_2.actions
    L13_2 = L12_2
    L12_2 = L12_2.get
    L14_2 = "newbie_offer"
    L15_2 = L2_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = A1_2.ds
    L13_2 = L13_2.newbie_subscriptions
    L14_2 = L12_2.active
    if not L14_2 then
      L15_2 = L13_2
      L14_2 = L13_2.is_active
      L16_2 = L2_2
      L14_2 = L14_2(L15_2, L16_2)
      if not L14_2 then
        goto lbl_248
      end
    end
    L15_2 = L13_2
    L14_2 = L13_2.get_avaliable_subscriptions_list
    L16_2 = L2_2
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = ipairs
    L16_2 = L14_2
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = L19_2.enable
      if L20_2 then
        L20_2 = A0_2.args
        L20_2 = L20_2.product_id
        L21_2 = L19_2.product_id
        if L20_2 == L21_2 then
          L20_2 = L19_2.id
          L20_2 = L13_2[L20_2]
          L20_2.started_at = L2_2
          break
        end
      end
    end
    goto lbl_251
    ::lbl_248::
    L14_2 = A0_2.throw
    L15_2 = "action not active"
    L14_2(L15_2)
  end
  ::lbl_251::
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.newbie_alternate
  if L12_2 == L13_2 then
    L12_2 = A1_2.model
    L12_2 = L12_2.actions
    L13_2 = L12_2
    L12_2 = L12_2.get
    L14_2 = "newbie_offer_alternate"
    L15_2 = L2_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = A1_2.ds
    L13_2 = L13_2.newbie_alternate_subscriptions
    L14_2 = L12_2.active
    if not L14_2 then
      L15_2 = L13_2
      L14_2 = L13_2.is_active
      L16_2 = L2_2
      L14_2 = L14_2(L15_2, L16_2)
      if not L14_2 then
        goto lbl_278
      end
    end
    L15_2 = L13_2
    L14_2 = L13_2.do_purchase
    L16_2 = A1_2
    L17_2 = A0_2
    L18_2 = L2_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
    goto lbl_281
    ::lbl_278::
    L14_2 = A0_2.throw
    L15_2 = "action not active"
    L14_2(L15_2)
  end
  ::lbl_281::
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.month
  if L12_2 ~= L13_2 then
    L12_2 = L3_2.type
    L13_2 = L3_1.donate_type
    L13_2 = L13_2.weekly_hero
    if L12_2 ~= L13_2 then
      goto lbl_329
    end
  end
  L12_2 = nil
  L13_2 = ipairs
  L14_2 = L2_1.pair_chests
  L14_2 = L14_2.by_id_sorted
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = A0_2.args
    L18_2 = L18_2.product_id
    L19_2 = L17_2.product_id
    if L18_2 == L19_2 then
      L12_2 = L17_2
      break
    end
  end
  if not L12_2 then
    L13_2 = A0_2.throw
    L14_2 = "chest not found"
    L13_2(L14_2)
  end
  L13_2 = A1_2.ds
  L13_2 = L13_2.pair_chests
  L14_2 = L12_2.id
  L13_2 = L13_2[L14_2]
  L15_2 = L13_2
  L14_2 = L13_2.is_available_to_get_now
  L16_2 = L2_2
  L14_2, L15_2 = L14_2(L15_2, L16_2)
  if not L14_2 then
    L16_2 = A0_2.throw
    L17_2 = "chest is not available: "
    L18_2 = L15_2
    L17_2 = L17_2 .. L18_2
    L16_2(L17_2)
  end
  L17_2 = L13_2
  L16_2 = L13_2.on_chest_got
  L18_2 = L2_2
  L19_2 = L12_2.play_along
  L16_2(L17_2, L18_2, L19_2)
  ::lbl_329::
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.skin
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.actions
    L12_2 = L12_2.skin_packs
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
    L13_2 = assert
    L14_2 = A1_2.model
    L14_2 = L14_2.actions
    L15_2 = L14_2
    L14_2 = L14_2.get_for_donate
    L16_2 = "skin_packs"
    L17_2 = L2_2
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2 = L14_2(L15_2, L16_2, L17_2)
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
    L15_2 = L4_2
    L14_2 = L4_2.get_purchases_from
    L16_2 = L13_2.start_at
    L14_2 = L14_2(L15_2, L16_2)
    L14_2 = L14_2 + 1
    L4_2.purchase_count = L14_2
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.single_skin
  if L12_2 == L13_2 then
    L12_2 = A1_2.data_storage
    L13_2 = L12_2
    L12_2 = L12_2.get
    L14_2 = "user"
    L15_2 = "skin_products"
    L16_2 = A0_2.args
    L16_2 = L16_2.product_id
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    if L12_2 and 0 < L12_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A0_2.rewards
      L15_2 = {}
      L16_2 = L3_1.reward_type
      L16_2 = L16_2.skin
      L15_2.type = L16_2
      L15_2.id = L12_2
      L15_2.amount = 1
      L13_2(L14_2, L15_2)
      L13_2 = A1_2.ds
      L13_2 = L13_2.user
      L13_2 = L13_2.stats
      L13_2 = L13_2.tz
      L14_2 = L2_1
      L15_2 = L14_2
      L14_2 = L14_2.get_skin_donate
      L16_2 = L12_2
      L17_2 = L2_2
      L18_2 = L13_2
      L19_2 = true
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
      if not L14_2 then
        L15_2 = A0_2.throw
        L16_2 = "not found skin donate for skin "
        L17_2 = L12_2
        L16_2 = L16_2 .. L17_2
        L15_2(L16_2)
      end
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = A0_2.rewards
      L17_2 = {}
      L18_2 = L3_1.reward_type
      L19_2 = L3_1.currency
      L20_2 = L14_2.currency
      L19_2 = L19_2[L20_2]
      L18_2 = L18_2[L19_2]
      L17_2.type = L18_2
      L18_2 = L14_2.bonus
      L17_2.amount = L18_2
      L15_2(L16_2, L17_2)
      L15_2 = A1_2.data_storage
      L16_2 = L15_2
      L15_2 = L15_2.set
      L17_2 = "user"
      L18_2 = "skin_products"
      L19_2 = A0_2.args
      L19_2 = L19_2.product_id
      L20_2 = 0
      L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
    else
      L13_2 = A0_2.throw
      L14_2 = "Buy single skin is not available for product "
      L15_2 = A0_2.args
      L15_2 = L15_2.product_id
      L14_2 = L14_2 .. L15_2
      L13_2(L14_2)
    end
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.choose_side
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.actions
    L12_2 = L12_2.choose_side
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.offer_shop
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.offer_shop
    L13_2 = L12_2
    L12_2 = L12_2.get_for_donate
    L14_2 = L3_2
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.event_sale
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.actions
    L12_2 = L12_2.event_sale
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.special_high
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.actions
    L12_2 = L12_2.high_hero_packs
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.new_hero
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.upgrade_new_hero
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.sale_day
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.actions
    L12_2 = L12_2.sale_day
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.short_offer
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.short_offers
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.skin_artifact
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.actions
    L12_2 = L12_2.skin_artifact
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.choice_legend_pack
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.actions
    L12_2 = L12_2.choice_legend_hero
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.legend_pack
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.actions
    L12_2 = L12_2.legend_packs
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.repeat_legend_pack
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.actions
    L12_2 = L12_2.repeat_legend_packs
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.begin_booster
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.actions
    L12_2 = L12_2.beginner_booster
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.fortune_pass
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.fortune
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.fortune_offer
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.fortune_offers
    L13_2 = A0_2.args
    L13_2 = L13_2.product_id
    L12_2 = L12_2[L13_2]
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.tournament_pass
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.tournament
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2.type
  L13_2 = L3_1.donate_type
  L13_2 = L13_2.collection
  if L12_2 == L13_2 then
    L12_2 = A1_2.ds
    L12_2 = L12_2.collection
    L14_2 = L12_2
    L13_2 = L12_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = A1_2.ds
  L12_2 = L12_2.actions
  L12_2 = L12_2.first_donate_bonus
  L14_2 = L12_2
  L13_2 = L12_2.is_active
  L13_2 = L13_2(L14_2)
  if L13_2 then
    L14_2 = L12_2
    L13_2 = L12_2.apply
    L15_2 = A1_2
    L16_2 = L2_2
    L13_2(L14_2, L15_2, L16_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.waterfall_offer
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.waterfall_offer
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.vip_tree_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.vip_tree
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.valor_tree_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.valor_tree
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.choice_pet
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.choice_pet
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.pet_sale
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.pet_sale
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.money_box
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.money_box
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.money_box_newbie
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.money_box_newbie
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.stone_box
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.stone_box
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.assignments_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.assignments
    L14_2 = L13_2
    L13_2 = L13_2.try_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.assignments_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.assignments
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.campaign_bp
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.campaign_battle_pass
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.start_offer
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.start_offer
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.rune_pack
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.rune_pack
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.vip_cache
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.vip_cache
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.event_cache
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.event_cache_win
    L14_2 = L13_2
    L13_2 = L13_2.is_active
    L15_2 = L2_2
    L13_2 = L13_2(L14_2, L15_2)
    if L13_2 then
      L13_2 = A1_2.ds
      L13_2 = L13_2.actions
      L13_2 = L13_2.event_cache_win
      if L13_2 then
        goto lbl_844
      end
    end
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.event_cache
    ::lbl_844::
    L15_2 = L13_2
    L14_2 = L13_2.do_purchase
    L16_2 = A1_2
    L17_2 = A0_2
    L18_2 = L2_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.global_sale
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.global_sale
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.relic_sale
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.relic_sale
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.cyber_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.cyber
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.treasure_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.treasure
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.bastion_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.bastion
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.bastion_offer
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.bastion_offers
    L14_2 = A0_2.args
    L14_2 = L14_2.product_id
    L13_2 = L13_2[L14_2]
    L15_2 = L13_2
    L14_2 = L13_2.do_purchase
    L16_2 = A1_2
    L17_2 = A0_2
    L18_2 = L2_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.clanwar_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.clanwar
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.clanwar_offer
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.clanwar_offers
    L14_2 = A0_2.args
    L14_2 = L14_2.product_id
    L13_2 = L13_2[L14_2]
    L15_2 = L13_2
    L14_2 = L13_2.do_purchase
    L16_2 = A1_2
    L17_2 = A0_2
    L18_2 = L2_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.cyber_offer
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.cyber_offers
    L14_2 = A0_2.args
    L14_2 = L14_2.product_id
    L13_2 = L13_2[L14_2]
    L15_2 = L13_2
    L14_2 = L13_2.do_purchase
    L16_2 = A1_2
    L17_2 = A0_2
    L18_2 = L2_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.best_team
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.best_team
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.team_offer
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.team_offer
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.champion_card
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.champion_privileges
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.eq_arena_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.equality_arena
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.eq_arena_pack
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.equality_arena
    L14_2 = L13_2
    L13_2 = L13_2.do_pack_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.start_offer_v2
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.start_offer_v2
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.titans_pve_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.titans_pve
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.titan_pack
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.titans_pve
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase_titan_packs
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.titan_attack_pack
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.titans_pve
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase_attack_pack
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.start_titans
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.start_titans
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.military_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.military_missions
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.calendar_event_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.calendar_event
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.festive_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.festive_event
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.festive_offer
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.festive_offers
    L14_2 = A0_2.args
    L14_2 = L14_2.product_id
    L13_2 = L13_2[L14_2]
    L15_2 = L13_2
    L14_2 = L13_2.do_purchase
    L16_2 = A1_2
    L17_2 = A0_2
    L18_2 = L2_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.festive_presale
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.festive_event
    L14_2 = L13_2
    L13_2 = L13_2.do_presale_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.hike_event_pass
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.actions
    L13_2 = L13_2.hike_event
    L14_2 = L13_2
    L13_2 = L13_2.do_purchase
    L15_2 = A1_2
    L16_2 = A0_2
    L17_2 = L2_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L13_2 = L3_2.type
  L14_2 = L3_1.donate_type
  L14_2 = L14_2.hike_event_offer
  if L13_2 == L14_2 then
    L13_2 = A1_2.ds
    L13_2 = L13_2.hike_offers
    L14_2 = A0_2.args
    L14_2 = L14_2.product_id
    L13_2 = L13_2[L14_2]
    L15_2 = L13_2
    L14_2 = L13_2.do_purchase
    L16_2 = A1_2
    L17_2 = A0_2
    L18_2 = L2_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
  L13_2 = L3_1.donate_type
  L13_2 = L13_2._tostring
  L14_2 = L3_2.type
  L13_2 = L13_2[L14_2]
  L14_2 = "do_purchase_"
  L15_2 = L13_2
  L14_2 = L14_2 .. L15_2
  L14_2 = A0_2[L14_2]
  if L14_2 then
    L14_2 = "do_purchase_"
    L15_2 = L13_2
    L14_2 = L14_2 .. L15_2
    L14_2 = A0_2[L14_2]
    L15_2 = A0_2
    L16_2 = A1_2
    L17_2 = L2_2
    L18_2 = A0_2.args
    L18_2 = L18_2.product_id
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
  L14_2 = L3_2.type
  L15_2 = L3_1.donate_type
  L15_2 = L15_2.legend_hero_offer
  if L14_2 == L15_2 then
    L14_2 = A1_2.ds
    L14_2 = L14_2.actions
    L14_2 = L14_2.legend_hero_offer
    L15_2 = L14_2
    L14_2 = L14_2.do_purchase
    L16_2 = A1_2
    L17_2 = A0_2
    L18_2 = L2_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
  L14_2 = L3_2.type
  L15_2 = L3_1.donate_type
  L15_2 = L15_2.energy_subscribe
  if L14_2 == L15_2 then
    L14_2 = L3_2.energy
    if L14_2 and 0 < L14_2 then
      A0_2.subscribe_energy = L14_2
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = A0_2.rewards
      L17_2 = {}
      L18_2 = L3_1.reward_type
      L18_2 = L18_2.energy
      L17_2.type = L18_2
      L17_2.amount = L14_2
      L15_2(L16_2, L17_2)
    end
  end
  L14_2 = L3_2.type
  L15_2 = L3_1.donate_type
  L15_2 = L15_2.legend_subscribe
  if L14_2 == L15_2 then
    L14_2 = L3_2.quantums
    if L14_2 and 0 < L14_2 then
      L15_2 = A1_2.ds
      L15_2 = L15_2.user
      L16_2 = L15_2
      L15_2 = L15_2.get_chest_level
      L17_2 = A1_2
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = L4_1
      L17_2 = {}
      L18_2 = A1_2.rand
      L17_2.rand = L18_2
      L17_2.level = L15_2
      L17_2.at = L2_2
      L16_2 = L16_2(L17_2)
      L17_2 = L3_2.variants
      if not L17_2 then
        L17_2 = 1
      end
      L18_2 = {}
      A0_2.legend_quantums = L18_2
      L18_2 = 1
      L19_2 = L17_2
      L20_2 = 1
      for L21_2 = L18_2, L19_2, L20_2 do
        L23_2 = L16_2
        L22_2 = L16_2.generate
        L24_2 = A0_2.legend_quantums
        L25_2 = {}
        L26_2 = L3_1.drop_type
        L26_2 = L26_2.legend_soul_stone
        L25_2.drop_type = L26_2
        L25_2.count = L14_2
        L22_2(L23_2, L24_2, L25_2)
      end
      L18_2 = ipairs
      L19_2 = A0_2.legend_quantums
      L18_2, L19_2, L20_2 = L18_2(L19_2)
      for L21_2, L22_2 in L18_2, L19_2, L20_2 do
        L23_2 = table
        L23_2 = L23_2.insert
        L24_2 = A0_2.rewards
        L25_2 = L22_2
        L23_2(L24_2, L25_2)
      end
    end
  end
  if 0 < L8_2 then
    L14_2 = A1_2.ds
    L14_2 = L14_2.user
    L14_2 = L14_2.stats
    L14_2 = L14_2.vip_level
    if L8_2 > L14_2 then
      L14_2 = A1_2.ds
      L14_2 = L14_2.waterfall_offer
      L15_2 = L14_2
      L14_2 = L14_2.try_start
      L16_2 = "vip"
      L17_2 = A1_2
      L18_2 = A0_2
      L19_2 = L8_2
      L20_2 = A1_2.ds
      L20_2 = L20_2.user
      L20_2 = L20_2.stats
      L20_2 = L20_2.vip_level
      L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L15_2 = A0_2
      L14_2 = A0_2.emmit_quest_event
      L16_2 = "up_user_vip_level"
      L17_2 = {}
      L17_2.count = L8_2
      L14_2(L15_2, L16_2, L17_2)
    end
  end
  L14_2 = A1_2.ds
  L14_2 = L14_2.actions
  L14_2 = L14_2.vip_cache
  L15_2 = L14_2
  L14_2 = L14_2.try_start
  L16_2 = A1_2
  L17_2 = A0_2.args
  L17_2 = L17_2.product_id
  L18_2 = L2_2
  L14_2(L15_2, L16_2, L17_2, L18_2)
  L15_2 = L4_2
  L14_2 = L4_2.get_gems_for_purchase
  L16_2 = L2_2
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L3_2.donate_bonus_stages_def
  if L15_2 then
    L15_2 = A1_2.ds
    L15_2 = L15_2.donate_bonuses
    L16_2 = L3_2.donate_bonus_stages_def
    L16_2 = L16_2.id
    L15_2 = L15_2[L16_2]
    L17_2 = L15_2
    L16_2 = L15_2.set_bonus
    L18_2 = L3_2
    L19_2 = A1_2
    L20_2 = L2_2
    L16_2(L17_2, L18_2, L19_2, L20_2)
  end
  A0_2.gems = L14_2
  L15_2 = A1_2.data_storage
  L16_2 = L15_2
  L15_2 = L15_2.set
  L17_2 = "user"
  L18_2 = "stats"
  L19_2 = "vip_level"
  L20_2 = L8_2
  L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
  L16_2 = A0_2
  L15_2 = A0_2.add_vip_points
  L17_2 = A1_2
  L18_2 = L9_2
  L15_2(L16_2, L17_2, L18_2)
  L15_2 = A0_2.gems
  if L15_2 ~= 0 then
    L15_2 = A1_2.ds
    L15_2 = L15_2.user
    L16_2 = L15_2
    L15_2 = L15_2.add_gems
    L17_2 = A0_2.gems
    L18_2 = A0_2
    L15_2(L16_2, L17_2, L18_2)
  end
  L16_2 = L4_2
  L15_2 = L4_2.is_subscribe
  L15_2 = L15_2(L16_2)
  if L15_2 then
    L16_2 = L4_2
    L15_2 = L4_2.calcuate_expires
    L17_2 = L2_2
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = A1_2.data_storage
    L17_2 = L16_2
    L16_2 = L16_2.set
    L18_2 = "donate"
    L19_2 = A0_2.args
    L19_2 = L19_2.product_id
    L20_2 = "expires_at"
    L21_2 = L15_2
    L16_2(L17_2, L18_2, L19_2, L20_2, L21_2)
  end
  L15_2 = A1_2.data_storage
  L16_2 = L15_2
  L15_2 = L15_2.set
  L17_2 = "donate"
  L18_2 = A0_2.args
  L18_2 = L18_2.product_id
  L19_2 = "last_purchased_at"
  L20_2 = L2_2
  L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
  L15_2 = next
  L16_2 = A0_2.rewards
  L15_2 = L15_2(L16_2)
  if L15_2 then
    L15_2 = ipairs
    L16_2 = A0_2.rewards
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L21_2 = A0_2
      L20_2 = A0_2.add_item
      L22_2 = A1_2
      L23_2 = L19_2
      L24_2 = {}
      L20_2(L21_2, L22_2, L23_2, L24_2)
    end
  else
    A0_2.rewards = nil
  end
  L15_2 = L2_1.subscription_upgrade
  L15_2 = L15_2.by_base_id
  L16_2 = L3_2.id
  L15_2 = L15_2[L16_2]
  if L15_2 then
    L16_2 = A1_2
    L15_2 = A1_2.emmit_event
    L17_2 = {}
    L17_2.name = "subscription_upgrade"
    L15_2(L16_2, L17_2)
  end
  L15_2 = A0_2.args
  L15_2 = L15_2.mail_id
  if L15_2 then
    L15_2 = A1_2.ds
    L15_2 = L15_2.inbox
    L16_2 = L15_2
    L15_2 = L15_2.remove_mail
    L17_2 = A0_2.args
    L17_2 = L17_2.mail_id
    L15_2(L16_2, L17_2)
  end
  L15_2 = L3_2.type
  L16_2 = L3_1.donate_type
  L16_2 = L16_2.battle_pass
  if L15_2 == L16_2 then
    L15_2 = A1_2.ds
    L15_2 = L15_2.season_battle
    L17_2 = L15_2
    L16_2 = L15_2.do_purchase
    L18_2 = A1_2
    L19_2 = A0_2
    L20_2 = A0_2.args
    L20_2 = L20_2.product_id
    L16_2(L17_2, L18_2, L19_2, L20_2)
  end
  L15_2 = L3_2.type
  L16_2 = L3_1.donate_type
  L16_2 = L16_2.guild_battle_pass
  if L15_2 == L16_2 then
    L15_2 = A1_2.ds
    L15_2 = L15_2.guild_battle_pass
    L17_2 = L15_2
    L16_2 = L15_2.do_purchase
    L18_2 = A1_2
    L19_2 = A0_2
    L20_2 = A0_2.args
    L20_2 = L20_2.product_id
    L16_2(L17_2, L18_2, L19_2, L20_2)
  end
  L15_2 = L3_2.type
  L16_2 = L3_1.donate_type
  L16_2 = L16_2.assignments_pass
  if L15_2 == L16_2 then
    L15_2 = A1_2.ds
    L15_2 = L15_2.assignments
    L16_2 = L15_2
    L15_2 = L15_2.on_purchase
    L17_2 = A1_2
    L18_2 = A0_2
    L19_2 = L2_2
    L15_2(L16_2, L17_2, L18_2, L19_2)
  end
  L15_2 = L3_2.type
  L16_2 = L3_1.donate_type
  L16_2 = L16_2.hike_event_pass
  if L15_2 == L16_2 then
    L15_2 = A1_2.ds
    L15_2 = L15_2.hike_assignments
    L16_2 = L15_2
    L15_2 = L15_2.on_purchase
    L17_2 = A1_2
    L18_2 = A0_2
    L19_2 = L2_2
    L15_2(L16_2, L17_2, L18_2, L19_2)
  end
  L16_2 = A1_2
  L15_2 = A1_2.emmit_event
  L17_2 = {}
  L17_2.name = "donate"
  L18_2 = L3_2.type
  L17_2.type = L18_2
  L18_2 = A0_2.args
  L18_2 = L18_2.product_id
  L17_2.id = L18_2
  L17_2.at = L2_2
  L15_2(L16_2, L17_2)
end

L5_1.execute_impl = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.add
  L5_2 = "user"
  L6_2 = "stats"
  L7_2 = "vip_points"
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.actions
  L3_2 = L3_2.vip_tree
  L4_2 = L3_2
  L3_2 = L3_2.exchane_vip_points_to_points
  L5_2 = A1_2
  L6_2 = A0_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.actions
  L3_2 = L3_2.valor_tree
  L4_2 = L3_2
  L3_2 = L3_2.exchange_vip_points_to_points
  L5_2 = A1_2
  L6_2 = A0_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L5_1.add_vip_points = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.do_purchase
  L6_2 = A1_2
  L7_2 = A0_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.do_purchase_he_pass = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.hero_deal
  L5_2 = L4_2
  L4_2 = L4_2.do_purchase
  L6_2 = A1_2
  L7_2 = A0_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.do_purchase_hero_deal = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.hero_event_offers
  L5_2 = A0_2.args
  L5_2 = L5_2.product_id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.do_purchase
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L5_1.do_purchase_he_offer = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.action_offers
  L6_2 = L4_2
  L5_2 = L4_2.do_purchase
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L5_1.do_purchase_action_offer = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.do_presale_purchase
  L6_2 = A1_2
  L7_2 = A0_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.do_purchase_he_presale = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.newbie_packs_offers
  L4_2 = L4_2[A3_2]
  L6_2 = L4_2
  L5_2 = L4_2.do_purchase
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L5_1.do_purchase_newbie_pack = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.tree_days_packs
  L4_2 = L4_2[A3_2]
  L6_2 = L4_2
  L5_2 = L4_2.do_purchase
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L5_1.do_purchase_tree_days_pack = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.titans_arena
  L5_2 = L4_2
  L4_2 = L4_2.do_purchase
  L6_2 = A1_2
  L7_2 = A0_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.do_purchase_t_arena_pass = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.titans_arena
  L5_2 = L4_2
  L4_2 = L4_2.do_pack_purchase
  L6_2 = A1_2
  L7_2 = A0_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.do_purchase_t_arena_pack = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.twiste_choose
  L6_2 = L4_2
  L5_2 = L4_2.do_purchase
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L5_1.do_purchase_twiste_choose = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.bingo_titans
  L6_2 = L4_2
  L5_2 = L4_2.do_purchase
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L5_1.do_purchase_bingo_pass = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.titans_rune_pack
  L5_2 = L4_2
  L4_2 = L4_2.do_purchase
  L6_2 = A1_2
  L7_2 = A0_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.do_purchase_titans_rune_pack = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.titans_spark_pack
  L5_2 = L4_2
  L4_2 = L4_2.do_purchase
  L6_2 = A1_2
  L7_2 = A0_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.do_purchase_titans_spark_pack = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.offer_return
  L6_2 = L4_2
  L5_2 = L4_2.do_purchase
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L5_1.do_purchase_return_offer = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.depths_chaos
  L6_2 = L4_2
  L5_2 = L4_2.do_purchase
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L5_1.do_purchase_depths_chaos_pass = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.depths_chaos_quests_trophy_road
  L5_2 = L4_2
  L4_2 = L4_2.do_purchase
  L6_2 = A1_2
  L7_2 = A0_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.do_purchase_depths_chaos_quest_pass = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.depths_chaos
  L6_2 = L4_2
  L5_2 = L4_2.do_pack_purchase
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L5_1.do_purchase_depths_hero_pack = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.tutor_pack
  L6_2 = L4_2
  L5_2 = L4_2.do_purchase
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L5_1.do_purchase_tutor_pack = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.tutor_multy_pack
  L6_2 = L4_2
  L5_2 = L4_2.do_purchase
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L5_1.do_purchase_tutor_multy_pack = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.soulstone_sale
  L5_2 = L4_2
  L4_2 = L4_2.do_purchase
  L6_2 = A1_2
  L7_2 = A0_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.do_purchase_soulstone_sale = L7_1
return L5_1
