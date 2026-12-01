local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.attribs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.season_battle.perk_item"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L11_1 = L11_1()

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L9_1
  L6_2 = L3_2
  L5_2 = L3_2.loadLayout
  L7_2 = "ui/season_battle/reward_popup.layout"
  L8_2 = ""
  L9_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L4_2 = L4_2(L5_2)
  A0_2.root = L4_2
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = "bp"
  end
  A0_2._action = L4_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_with_stone
  L4_2 = A0_2.reward_id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
  L4_2 = L2_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = L6_1.is_premium
  L5_2 = L2_2.id
  L4_2, L5_2 = L4_2(L5_2)
  L7_2 = L3_2
  L6_2 = L3_2.get_stones_for_open
  L6_2 = L6_2(L7_2)
  L7_2 = L3_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.inventory
  L8_2 = L7_2
  L7_2 = L7_2.get_hero_stones
  L9_2 = L2_2.id
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L11_2 = L5_2
  L12_2 = "_hero.info.need"
  L11_2 = L11_2 .. L12_2
  L10_2 = L10_2[L11_2]
  L9_2.need = L6_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L9_2 = "\n"
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L13_2 = L5_2
  L14_2 = "_hero.info.have"
  L13_2 = L13_2 .. L14_2
  L12_2 = L12_2[L13_2]
  L11_2.have = L7_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L8_2 = L8_2 .. L9_2 .. L10_2
  L9_2 = {}
  L10_2 = L5_1.get_hero_name
  L11_2 = L2_2.id
  L10_2 = L10_2(L11_2)
  L9_2.title = L10_2
  L9_2.color = "#4ce3fb"
  L9_2.description = L8_2
  L10_2 = L2_2.id
  L9_2.hero_id = L10_2
  return L9_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_pet_with_stone
  L4_2 = A0_2.reward_id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.pets
  L4_2 = L2_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_stones_for_open
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.inventory
  L6_2 = L5_2
  L5_2 = L5_2.get_hero_stones
  L7_2 = L2_2.id
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["bp_pet.info.need"]
  L7_2.need = L4_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = "\n"
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["bp_pet.info.have"]
  L9_2.have = L5_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L6_2 = L6_2 .. L7_2 .. L8_2
  L7_2 = {}
  L8_2 = L5_1.get_pet_name
  L9_2 = L2_2.id
  L8_2 = L8_2(L9_2)
  L7_2.title = L8_2
  L7_2.color = "#ffffff"
  L7_2.description = L6_2
  return L7_2
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = L1_1.skins
  L2_2 = L2_2.by_id
  L3_2 = A0_2.reward_id
  L2_2 = L2_2[L3_2]
  L3_2 = ""
  L4_2 = L7_1.attrib_names
  L5_2 = L2_2.skin_template_def
  L5_2 = L5_2.levels
  L6_2 = L2_2.skin_template_def
  L6_2 = L6_2.levels
  L6_2 = #L6_2
  L5_2 = L5_2[L6_2]
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2
    L12_2 = "_INC"
    L11_2 = L11_2 .. L12_2
    L11_2 = L5_2[L11_2]
    if not L11_2 then
      L11_2 = 0
    end
    if 0 < L11_2 then
      L12_2 = L3_2
      if L3_2 == "" then
        L13_2 = ""
        if L13_2 then
          goto lbl_33
        end
      end
      L13_2 = "\n"
      ::lbl_33::
      L3_2 = L12_2 .. L13_2
      L12_2 = L3_2
      L13_2 = "#ffffff"
      L14_2 = L0_1.format
      L15_2 = {}
      L16_2 = TRSTR
      L16_2 = L16_2["hero_skin.attrib_up_to"]
      L17_2 = TRSTR
      L18_2 = "ATTR_"
      L19_2 = L10_2
      L18_2 = L18_2 .. L19_2
      L17_2 = L17_2[L18_2]
      L15_2.attrib_name = L17_2
      L15_2.color = "#ffea70"
      L15_2.value = L11_2
      L15_2.max_value = ""
      L15_2[1] = L16_2
      L14_2 = L14_2(L15_2)
      L3_2 = L12_2 .. L13_2 .. L14_2
    end
  end
  L6_2 = {}
  L7_2 = L5_1.get_hero_with_skin_name
  L8_2 = L2_2.id
  L7_2 = L7_2(L8_2)
  L6_2.title = L7_2
  L6_2.color = ""
  L6_2.description = L3_2
  L7_2 = A0_2.reward_id
  L6_2.skin_id = L7_2
  return L6_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.reward_type
  L3_2 = L2_1.reward_type
  L3_2 = L3_2.item
  if L2_2 == L3_2 then
    L2_2 = L1_1.items
    L2_2 = L2_2.by_id
    L3_2 = A0_2.reward_id
    L2_2 = L2_2[L3_2]
    L3_2 = L2_2.category
    L4_2 = L2_1.item_category_types
    L4_2 = L4_2.soul_stone
    if L3_2 == L4_2 then
      L3_2 = L1_1
      L4_2 = L3_2
      L3_2 = L3_2.get_hero_with_stone
      L5_2 = A0_2.reward_id
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = L6_1.is_premium
      L5_2 = L3_2.id
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = L12_1
        L6_2 = A0_2
        L7_2 = A1_2
        return L5_2(L6_2, L7_2)
      end
    else
      L3_2 = L2_2.category
      L4_2 = L2_1.item_category_types
      L4_2 = L4_2.pet_soul_stone
      if L3_2 == L4_2 then
        L3_2 = L13_1
        L4_2 = A0_2
        L5_2 = A1_2
        return L3_2(L4_2, L5_2)
      end
    end
    L3_2 = L5_1.get_item_name
    L4_2 = A0_2.reward_id
    L3_2 = L3_2(L4_2)
    L4_2 = "#efd955"
    L5_2 = L2_2.category
    L6_2 = L2_1.item_category_types
    L6_2 = L6_2.enchanting
    if L5_2 == L6_2 then
      L5_2 = {}
      L5_2.title = L3_2
      L5_2.color = L4_2
      L6_2 = TRSTR
      L6_2 = L6_2["item.enchanting.description"]
      L5_2.description = L6_2
      return L5_2
    else
      L5_2 = L2_2.category
      L6_2 = L2_1.item_category_types
      L6_2 = L6_2.titans_rune_spark
      if L5_2 == L6_2 then
        L5_2 = L5_1.get_rune_spark_name
        L6_2 = A0_2.reward_id
        L7_2 = true
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = {}
        L6_2.title = L5_2
        L6_2.color = L4_2
        L7_2 = TRSTR
        L7_2 = L7_2["titans_rune_spark.descr"]
        L6_2.description = L7_2
        return L6_2
      else
        L5_2 = {}
        L5_2.title = L3_2
        L5_2.color = L4_2
        L6_2 = L5_1.get_item_descr
        L7_2 = A0_2.reward_id
        L6_2 = L6_2(L7_2)
        L5_2.description = L6_2
        return L5_2
      end
    end
  else
    L2_2 = A0_2.reward_type
    L3_2 = L2_1.reward_type
    L3_2 = L3_2.avatar
    if L2_2 == L3_2 then
      L2_2 = {}
      L3_2 = TRSTR
      L3_2 = L3_2["season_battle.unique_avatar"]
      L2_2.title = L3_2
      L2_2.color = "#a64deb"
      return L2_2
    else
      L2_2 = A0_2.reward_type
      L3_2 = L2_1.reward_type
      L3_2 = L3_2.relic_socket_coins
      if L2_2 == L3_2 then
        L2_2 = {}
        L3_2 = TRSTR
        L3_2 = L3_2["relic_socket_coins.name"]
        L2_2.title = L3_2
        L2_2.color = "#efd955"
        L3_2 = TRSTR
        L3_2 = L3_2["relic_socket_coins.descr"]
        L2_2.description = L3_2
        return L2_2
      else
        L2_2 = A0_2.reward_type
        L3_2 = L2_1.reward_type
        L3_2 = L3_2.energy
        if L2_2 ~= L3_2 then
          L2_2 = A0_2.reward_type
          L3_2 = L2_1.reward_type
          L3_2 = L3_2.relic_coins
          if L2_2 ~= L3_2 then
            L2_2 = A0_2.reward_type
            L3_2 = L2_1.reward_type
            L3_2 = L3_2.elixir
            if L2_2 ~= L3_2 then
              L2_2 = A0_2.reward_type
              L3_2 = L2_1.reward_type
              L3_2 = L3_2.pet_coins
              if L2_2 ~= L3_2 then
                L2_2 = A0_2.reward_type
                L3_2 = L2_1.reward_type
                L3_2 = L3_2.pet_fragments
                if L2_2 ~= L3_2 then
                  goto lbl_155
                end
              end
            end
          end
        end
        L2_2 = {}
        L3_2 = TRSTR
        L4_2 = L2_1.reward_type
        L4_2 = L4_2._tostring
        L5_2 = A0_2.reward_type
        L4_2 = L4_2[L5_2]
        L3_2 = L3_2[L4_2]
        L2_2.title = L3_2
        L2_2.color = "#efd955"
        L3_2 = TRSTR
        L4_2 = L2_1.reward_type
        L4_2 = L4_2._tostring
        L5_2 = A0_2.reward_type
        L4_2 = L4_2[L5_2]
        L5_2 = ".descr"
        L4_2 = L4_2 .. L5_2
        L3_2 = L3_2[L4_2]
        L2_2.description = L3_2
        do return L2_2 end
        goto lbl_891
        ::lbl_155::
        L2_2 = A0_2.reward_type
        L3_2 = L2_1.reward_type
        L3_2 = L3_2.sign_chaos
        if L2_2 ~= L3_2 then
          L2_2 = A0_2.reward_type
          L3_2 = L2_1.reward_type
          L3_2 = L3_2.sign_order
          if L2_2 ~= L3_2 then
            L2_2 = A0_2.reward_type
            L3_2 = L2_1.reward_type
            L3_2 = L3_2.sign_nature
            if L2_2 ~= L3_2 then
              L2_2 = A0_2.reward_type
              L3_2 = L2_1.reward_type
              L3_2 = L3_2.sign_darkness
              if L2_2 ~= L3_2 then
                L2_2 = A0_2.reward_type
                L3_2 = L2_1.reward_type
                L3_2 = L3_2.sign_soul
                if L2_2 ~= L3_2 then
                  goto lbl_194
                end
              end
            end
          end
        end
        L2_2 = {}
        L3_2 = TRSTR
        L4_2 = L2_1.reward_type
        L4_2 = L4_2._tostring
        L5_2 = A0_2.reward_type
        L4_2 = L4_2[L5_2]
        L3_2 = L3_2[L4_2]
        L2_2.title = L3_2
        L2_2.color = "#efd955"
        L3_2 = TRSTR
        L3_2 = L3_2["skin_coins.descr"]
        L2_2.description = L3_2
        do return L2_2 end
        goto lbl_891
        ::lbl_194::
        L2_2 = A0_2.reward_type
        L3_2 = L2_1.reward_type
        L3_2 = L3_2.skin_coins
        if L2_2 == L3_2 then
          L2_2 = ""
          L3_2 = math
          L3_2 = L3_2.floor
          L4_2 = A0_2.reward_amount
          if not L4_2 then
            L4_2 = 1
          end
          L5_2 = L2_1.skin_currency
          L5_2 = #L5_2
          L4_2 = L4_2 / L5_2
          L3_2 = L3_2(L4_2)
          L4_2 = ipairs
          L5_2 = L2_1.skin_currency
          L4_2, L5_2, L6_2 = L4_2(L5_2)
          for L7_2, L8_2 in L4_2, L5_2, L6_2 do
            L9_2 = L2_2
            L10_2 = TRSTR
            L11_2 = "icon_"
            L12_2 = L8_2
            L11_2 = L11_2 .. L12_2
            L10_2 = L10_2[L11_2]
            L11_2 = L3_2
            L12_2 = " "
            L2_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
          end
          L4_2 = {}
          L5_2 = TRSTR
          L5_2 = L5_2["hero_skin.skin_signs"]
          L4_2.title = L5_2
          L4_2.color = "#efd955"
          L5_2 = L2_2
          L6_2 = "\n"
          L7_2 = TRSTR
          L7_2 = L7_2["skin_coins.descr"]
          L5_2 = L5_2 .. L6_2 .. L7_2
          L4_2.description = L5_2
          return L4_2
        else
          L2_2 = A0_2.reward_type
          L3_2 = L2_1.reward_type
          L3_2 = L3_2.skin
          if L2_2 == L3_2 then
            L2_2 = L14_1
            L3_2 = A0_2
            L4_2 = A1_2
            return L2_2(L3_2, L4_2)
          else
            L2_2 = A0_2.reward_type
            L3_2 = L2_1.extra_reward_type
            L3_2 = L3_2.skin_chest
            if L2_2 == L3_2 then
              L2_2 = A0_2.reward_tag
              if L2_2 ~= "" then
                L2_2 = {}
                L3_2 = TRSTR
                L4_2 = "chest."
                L5_2 = A0_2.reward_tag
                L6_2 = ".name"
                L4_2 = L4_2 .. L5_2 .. L6_2
                L3_2 = L3_2[L4_2]
                L2_2.title = L3_2
                L2_2.color = "#efd955"
                return L2_2
            end
            else
              L2_2 = A0_2.reward_type
              L3_2 = L2_1.extra_reward_type
              L3_2 = L3_2.perk
              if L2_2 == L3_2 then
                L2_2 = L3_1.instance
                L3_2 = L1_1.perks
                L3_2 = L3_2.by_id
                L4_2 = A0_2.reward_id
                L3_2 = L3_2[L4_2]
                L4_2 = 0
                L5_2 = A0_2.id
                if L5_2 then
                  L5_2 = L2_2.model
                  L5_2 = L5_2.perks
                  L6_2 = L5_2
                  L5_2 = L5_2.get
                  L7_2 = L3_2.name
                  L5_2 = L5_2(L6_2, L7_2)
                  L4_2 = L5_2.level
                  if not A1_2 then
                    L4_2 = L4_2 + 1
                  end
                end
                L5_2 = L10_1.format_modifier
                L6_2 = L3_2
                L7_2 = L4_2
                L5_2 = L5_2(L6_2, L7_2)
                L6_2 = {}
                L7_2 = TRSTR
                L8_2 = "perks."
                L9_2 = L3_2.name
                L10_2 = ".title"
                L8_2 = L8_2 .. L9_2 .. L10_2
                L7_2 = L7_2[L8_2]
                L6_2.title = L7_2
                L7_2 = L3_2.name
                if L7_2 == "bank_capacity" then
                  L7_2 = "#a64deb"
                  if L7_2 then
                    goto lbl_310
                  end
                end
                L7_2 = "#4ce3fb"
                ::lbl_310::
                L6_2.color = L7_2
                if L4_2 == 0 then
                  L7_2 = TRSTR
                  L8_2 = "perks."
                  L9_2 = L3_2.name
                  L10_2 = ".description.initial"
                  L8_2 = L8_2 .. L9_2 .. L10_2
                  L7_2 = L7_2[L8_2]
                  if L7_2 then
                    goto lbl_332
                  end
                end
                L7_2 = L0_1.format
                L8_2 = {}
                L9_2 = TRSTR
                L10_2 = "perks."
                L11_2 = L3_2.name
                L12_2 = ".description"
                L10_2 = L10_2 .. L11_2 .. L12_2
                L9_2 = L9_2[L10_2]
                L8_2.modifier = L5_2
                L8_2[1] = L9_2
                L7_2 = L7_2(L8_2)
                ::lbl_332::
                L6_2.description = L7_2
                return L6_2
              else
                L2_2 = A0_2.reward_type
                L3_2 = L2_1.extra_reward_type
                L3_2 = L3_2.pair_chest
                if L2_2 == L3_2 then
                  L2_2 = A0_2.amount
                  if L2_2 then
                    L2_2 = {}
                    L3_2 = TRSTR
                    L3_2 = L3_2.pair_chest
                    L2_2.title = L3_2
                    L2_2.color = "#efd955"
                    L3_2 = L0_1.format
                    L4_2 = {}
                    L5_2 = "#{icon_stone} x ${amount}"
                    L6_2 = A0_2.amount
                    L4_2.amount = L6_2
                    L4_2[1] = L5_2
                    L3_2 = L3_2(L4_2)
                    L2_2.description = L3_2
                    return L2_2
                  end
                  L2_2 = L3_1.instance
                  L3_2 = L3_1.instance
                  L3_2 = L3_2.model
                  L3_2 = L3_2.pair_chests
                  L4_2 = A0_2.reward_id
                  L3_2 = L3_2[L4_2]
                  L4_2 = L3_2
                  L3_2 = L3_2.get_quantums_configuration
                  L3_2, L4_2, L5_2 = L3_2(L4_2)
                  L6_2 = {}
                  L7_2 = TRSTR
                  L7_2 = L7_2.pair_chest
                  L6_2.title = L7_2
                  L6_2.color = "#efd955"
                  L7_2 = L0_1.format
                  L8_2 = {}
                  L9_2 = "#{icon_stone} ${pairs} x ${quantums}"
                  L10_2 = L4_1.int_to_string
                  L11_2 = L3_2
                  L10_2 = L10_2(L11_2)
                  L8_2.pairs = L10_2
                  L10_2 = L4_1.int_to_string
                  L11_2 = L4_2
                  L10_2 = L10_2(L11_2)
                  L8_2.quantums = L10_2
                  L8_2[1] = L9_2
                  L7_2 = L7_2(L8_2)
                  L6_2.description = L7_2
                  return L6_2
                else
                  L2_2 = A0_2.reward_type
                  L3_2 = L2_1.reward_type
                  L3_2 = L3_2.relic
                  if L2_2 == L3_2 then
                    L2_2 = L5_1.get_relic_name
                    L3_2 = A0_2.reward_id
                    L2_2 = L2_2(L3_2)
                    L3_2 = "#efd955"
                    L4_2 = {}
                    L4_2.title = L2_2
                    L4_2.color = L3_2
                    L5_2 = L5_1.get_relic_descr
                    L6_2 = A0_2.reward_id
                    L7_2 = nil
                    L5_2 = L5_2(L6_2, L7_2)
                    L6_2 = "\n"
                    L7_2 = L5_1.get_relic_alert_descr
                    L7_2 = L7_2()
                    L5_2 = L5_2 .. L6_2 .. L7_2
                    L4_2.description = L5_2
                    return L4_2
                  else
                    L2_2 = A0_2.reward_type
                    L3_2 = L2_1.extra_reward_type
                    L3_2 = L3_2.battle_pass_unlock
                    if L2_2 == L3_2 then
                      L2_2 = {}
                      L3_2 = TRSTR
                      L4_2 = "season_battle."
                      L5_2 = A0_2.reward_tag
                      L4_2 = L4_2 .. L5_2
                      L3_2 = L3_2[L4_2]
                      L2_2.title = L3_2
                      L2_2.color = "#4ce3fb"
                      L3_2 = L0_1.format
                      L4_2 = {}
                      L5_2 = TRSTR
                      L5_2 = L5_2["season_battle.battle_pass_description"]
                      L6_2 = TRSTR
                      L7_2 = "season_battle."
                      L8_2 = A0_2.reward_tag
                      L7_2 = L7_2 .. L8_2
                      L6_2 = L6_2[L7_2]
                      L4_2.pass = L6_2
                      L4_2[1] = L5_2
                      L3_2 = L3_2(L4_2)
                      L2_2.description = L3_2
                      return L2_2
                    else
                      L2_2 = A0_2.reward_type
                      L3_2 = L2_1.extra_reward_type
                      L3_2 = L3_2.legend_soul_stone_rnd
                      if L2_2 == L3_2 then
                        L2_2 = {}
                        L3_2 = TRSTR
                        L3_2 = L3_2["collection.reward_legend_soul_stone"]
                        L2_2.title = L3_2
                        L3_2 = L5_1.get_legend_hero_color
                        L3_2 = L3_2()
                        L2_2.color = L3_2
                        L3_2 = L0_1.format
                        L4_2 = {}
                        L5_2 = "#{icon_legend_stone} x ${quantums}"
                        L6_2 = L4_1.int_to_string
                        L7_2 = A0_2.reward_amount
                        L8_2 = A0_2.reward_variants
                        if not L8_2 then
                          L8_2 = 1
                        end
                        L7_2 = L7_2 * L8_2
                        L6_2 = L6_2(L7_2)
                        L4_2.quantums = L6_2
                        L4_2[1] = L5_2
                        L3_2 = L3_2(L4_2)
                        L2_2.description = L3_2
                        return L2_2
                      else
                        L2_2 = A0_2.reward_type
                        L3_2 = L2_1.extra_reward_type
                        L3_2 = L3_2.soul_stone_rnd
                        if L2_2 == L3_2 then
                          L2_2 = A0_2.reward_amount
                          if not L2_2 then
                            L2_2 = A0_2.amount
                          end
                          L3_2 = A0_2.reward_variants
                          if not L3_2 then
                            L3_2 = A0_2.variants
                          end
                          L4_2 = {}
                          L5_2 = TRSTR
                          L5_2 = L5_2["dungeon.popup.soul_stone"]
                          L4_2.title = L5_2
                          L4_2.color = "#ffffff"
                          L5_2 = L0_1.format
                          L6_2 = {}
                          L7_2 = "#{icon_stone} x ${quantums}"
                          L8_2 = L4_1.int_to_string
                          L9_2 = L3_2 or L9_2
                          if not L3_2 then
                            L9_2 = 1
                          end
                          L9_2 = L2_2 * L9_2
                          L8_2 = L8_2(L9_2)
                          L6_2.quantums = L8_2
                          L6_2[1] = L7_2
                          L5_2 = L5_2(L6_2)
                          L4_2.description = L5_2
                          return L4_2
                        else
                          L2_2 = A0_2.reward_type
                          L3_2 = L2_1.extra_reward_type
                          L3_2 = L3_2.titan_soul_stone_rnd
                          if L2_2 == L3_2 then
                            L2_2 = A0_2.reward_amount
                            if not L2_2 then
                              L2_2 = A0_2.amount
                            end
                            L3_2 = A0_2.reward_variants
                            if not L3_2 then
                              L3_2 = A0_2.variants
                            end
                            L4_2 = {}
                            L5_2 = TRSTR
                            L5_2 = L5_2.reward_titan_soul_stone
                            L4_2.title = L5_2
                            L4_2.color = "#ffffff"
                            L5_2 = L0_1.format
                            L6_2 = {}
                            L7_2 = "#{icon_titan_stone} x ${quantums}"
                            L8_2 = L4_1.int_to_string
                            L9_2 = L3_2 or L9_2
                            if not L3_2 then
                              L9_2 = 1
                            end
                            L9_2 = L2_2 * L9_2
                            L8_2 = L8_2(L9_2)
                            L6_2.quantums = L8_2
                            L6_2[1] = L7_2
                            L5_2 = L5_2(L6_2)
                            L4_2.description = L5_2
                            return L4_2
                          else
                            L2_2 = A0_2.reward_type
                            L3_2 = L2_1.extra_reward_type
                            L3_2 = L3_2.legend_titan_soul_stone_rnd
                            if L2_2 == L3_2 then
                              L2_2 = A0_2.reward_amount
                              if not L2_2 then
                                L2_2 = A0_2.amount
                              end
                              L3_2 = A0_2.reward_variants
                              if not L3_2 then
                                L3_2 = A0_2.variants
                              end
                              L4_2 = {}
                              L5_2 = TRSTR
                              L5_2 = L5_2.reward_legend_titan_soul_stone
                              L4_2.title = L5_2
                              L5_2 = L5_1.get_legend_hero_color
                              L5_2 = L5_2()
                              L4_2.color = L5_2
                              L5_2 = L0_1.format
                              L6_2 = {}
                              L7_2 = "#{icon_legend_titan_stone} x ${quantums}"
                              L8_2 = L4_1.int_to_string
                              L9_2 = L3_2 or L9_2
                              if not L3_2 then
                                L9_2 = 1
                              end
                              L9_2 = L2_2 * L9_2
                              L8_2 = L8_2(L9_2)
                              L6_2.quantums = L8_2
                              L6_2[1] = L7_2
                              L5_2 = L5_2(L6_2)
                              L4_2.description = L5_2
                              return L4_2
                            else
                              L2_2 = A0_2.reward_type
                              L3_2 = L2_1.extra_reward_type
                              L3_2 = L3_2.none
                              if L2_2 == L3_2 then
                                L2_2 = A0_2.chest_type
                                if L2_2 then
                                  L2_2 = A0_2.amount
                                  if not L2_2 then
                                    L2_2 = L5_1.calc_chest_stone
                                    L3_2 = A0_2.chest_type
                                    L2_2 = L2_2(L3_2)
                                  end
                                  if L2_2 then
                                    L3_2 = L0_1.format
                                    L4_2 = {}
                                    L5_2 = "${icon_stone} x ${quantums}"
                                    L6_2 = L4_1.int_to_string
                                    L7_2 = L2_2
                                    L6_2 = L6_2(L7_2)
                                    L4_2.quantums = L6_2
                                    L6_2 = A0_2.chest_stone_icon
                                    if not L6_2 then
                                      L6_2 = "#{icon_stone}"
                                    end
                                    L4_2.icon_stone = L6_2
                                    L4_2[1] = L5_2
                                    L3_2 = L3_2(L4_2)
                                    if L3_2 then
                                      goto lbl_600
                                    end
                                  end
                                  L3_2 = nil
                                  ::lbl_600::
                                  L4_2 = A0_2.reward_chest
                                  if not L4_2 then
                                    L4_2 = A0_2.chest
                                  end
                                  L5_2 = {}
                                  L6_2 = TRSTR
                                  L7_2 = "chest."
                                  L8_2 = L4_2
                                  L9_2 = ".name"
                                  L7_2 = L7_2 .. L8_2 .. L9_2
                                  L6_2 = L6_2[L7_2]
                                  L5_2.title = L6_2
                                  L5_2.color = "#efd955"
                                  L5_2.description = L3_2
                                  return L5_2
                              end
                              else
                                L2_2 = A0_2.reward_type
                                L3_2 = L2_1.reward_type
                                L3_2 = L3_2.attackpoints
                                if L2_2 == L3_2 then
                                  L2_2 = {}
                                  L3_2 = TRSTR
                                  L3_2 = L3_2.attackpoints
                                  L2_2.title = L3_2
                                  L2_2.color = "#efd955"
                                  L3_2 = TRSTR
                                  L3_2 = L3_2["resource.attackpoints.description"]
                                  L2_2.description = L3_2
                                  return L2_2
                                else
                                  L2_2 = A0_2.reward_type
                                  L3_2 = L2_1.extra_reward_type
                                  L3_2 = L3_2.skillpoints
                                  if L2_2 == L3_2 then
                                    L2_2 = {}
                                    L3_2 = TRSTR
                                    L3_2 = L3_2.skillpoints
                                    L2_2.title = L3_2
                                    L2_2.color = "#efd955"
                                    L3_2 = TRSTR
                                    L3_2 = L3_2["resource.skillpoints.description"]
                                    L2_2.description = L3_2
                                    return L2_2
                                  else
                                    L2_2 = A0_2.reward_type
                                    L3_2 = L2_1.reward_type
                                    L3_2 = L3_2.money
                                    if L2_2 ~= L3_2 then
                                      L2_2 = A0_2.reward_type
                                      L3_2 = L2_1.reward_type
                                      L3_2 = L3_2.gems
                                      if L2_2 ~= L3_2 then
                                        goto lbl_667
                                      end
                                    end
                                    L2_2 = {}
                                    L3_2 = TRSTR
                                    L4_2 = L2_1.reward_type
                                    L4_2 = L4_2._tostring
                                    L5_2 = A0_2.reward_type
                                    L4_2 = L4_2[L5_2]
                                    L3_2 = L3_2[L4_2]
                                    L2_2.title = L3_2
                                    L2_2.color = "#efd955"
                                    do return L2_2 end
                                    goto lbl_891
                                    ::lbl_667::
                                    L2_2 = A0_2.reward_type
                                    L3_2 = L2_1.extra_reward_type
                                    L3_2 = L3_2.rune_rnd
                                    if L2_2 == L3_2 then
                                      L2_2 = tonumber
                                      L3_2 = A0_2.reward_tag
                                      L2_2 = L2_2(L3_2)
                                      L3_2 = L5_1.quality_to_color
                                      L4_2 = L2_2
                                      L3_2 = L3_2(L4_2)
                                      L4_2 = L5_1.quality_to_name
                                      L5_2 = L2_2
                                      L4_2 = L4_2(L5_2)
                                      L5_2 = "#ffffff"
                                      L3_2 = L3_2 .. L4_2 .. L5_2
                                      L4_2 = L0_1.format
                                      L5_2 = {}
                                      L6_2 = TRSTR
                                      L6_2 = L6_2["rnd_rune.quality"]
                                      L5_2.quality = L3_2
                                      L5_2[1] = L6_2
                                      L4_2 = L4_2(L5_2)
                                      L5_2 = "#efd955"
                                      L6_2 = {}
                                      L6_2.title = L4_2
                                      L6_2.color = L5_2
                                      L7_2 = TRSTR
                                      L7_2 = L7_2["rune.descr"]
                                      L6_2.description = L7_2
                                      return L6_2
                                    else
                                      L2_2 = A0_2.reward_type
                                      L3_2 = L2_1.extra_reward_type
                                      L3_2 = L3_2.titans_rune_rnd
                                      if L2_2 == L3_2 then
                                        L2_2 = tonumber
                                        L3_2 = A0_2.reward_tag
                                        L2_2 = L2_2(L3_2)
                                        L3_2 = L5_1.quality_to_color
                                        L4_2 = L2_2
                                        L3_2 = L3_2(L4_2)
                                        L4_2 = L5_1.quality_to_name
                                        L5_2 = L2_2
                                        L4_2 = L4_2(L5_2)
                                        L5_2 = "#ffffff"
                                        L3_2 = L3_2 .. L4_2 .. L5_2
                                        L4_2 = L0_1.format
                                        L5_2 = {}
                                        L6_2 = TRSTR
                                        L6_2 = L6_2["rnd_titans_rune.quality"]
                                        L5_2.quality = L3_2
                                        L5_2[1] = L6_2
                                        L4_2 = L4_2(L5_2)
                                        L5_2 = "#efd955"
                                        L6_2 = {}
                                        L6_2.title = L4_2
                                        L6_2.color = L5_2
                                        L7_2 = TRSTR
                                        L7_2 = L7_2["titans_rune.descr"]
                                        L6_2.description = L7_2
                                        return L6_2
                                      else
                                        L2_2 = A0_2.reward_type
                                        L3_2 = L2_1.extra_reward_type
                                        L3_2 = L3_2.rune
                                        if L2_2 == L3_2 then
                                          L2_2 = L1_1.runes
                                          L2_2 = L2_2.by_id
                                          L3_2 = A0_2.reward_id
                                          L2_2 = L2_2[L3_2]
                                          L3_2 = TRSTR
                                          L4_2 = "rune."
                                          L5_2 = L2_2.group_id
                                          L6_2 = ".name"
                                          L4_2 = L4_2 .. L5_2 .. L6_2
                                          L3_2 = L3_2[L4_2]
                                          L4_2 = "#efd955"
                                          L5_2 = {}
                                          L5_2.title = L3_2
                                          L5_2.color = L4_2
                                          L6_2 = TRSTR
                                          L6_2 = L6_2["rune.descr"]
                                          L5_2.description = L6_2
                                          return L5_2
                                        else
                                          L2_2 = A0_2.reward_type
                                          L3_2 = L2_1.extra_reward_type
                                          L3_2 = L3_2.titans_rune
                                          if L2_2 == L3_2 then
                                            L2_2 = L1_1.titans_runes
                                            L2_2 = L2_2.by_id
                                            L3_2 = A0_2.reward_id
                                            L2_2 = L2_2[L3_2]
                                            L3_2 = TRSTR
                                            L4_2 = "rune."
                                            L5_2 = L2_2.group_id
                                            L6_2 = ".name"
                                            L4_2 = L4_2 .. L5_2 .. L6_2
                                            L3_2 = L3_2[L4_2]
                                            L4_2 = "#efd955"
                                            L5_2 = {}
                                            L5_2.title = L3_2
                                            L5_2.color = L4_2
                                            L6_2 = TRSTR
                                            L6_2 = L6_2["titans_rune.descr"]
                                            L5_2.description = L6_2
                                            return L5_2
                                          else
                                            L2_2 = A0_2.reward_type
                                            L3_2 = L2_1.reward_type
                                            L3_2 = L3_2.titans_arena_attack
                                            if L2_2 == L3_2 then
                                              L2_2 = {}
                                              L3_2 = TRSTR
                                              L3_2 = L3_2.titans_arena_attack
                                              L2_2.title = L3_2
                                              L2_2.color = "#efd955"
                                              L3_2 = TRSTR
                                              L3_2 = L3_2["titans_arena_attack.get_info"]
                                              L2_2.description = L3_2
                                              return L2_2
                                            else
                                              L2_2 = A0_2.reward_type
                                              L3_2 = L2_1.extra_reward_type
                                              L3_2 = L3_2.titan_soul_stone_rnd
                                              if L2_2 == L3_2 then
                                                L2_2 = {}
                                                L3_2 = TRSTR
                                                L3_2 = L3_2.titan_soul_stone_rnd
                                                L2_2.title = L3_2
                                                L2_2.color = "#efd955"
                                                return L2_2
                                              else
                                                L2_2 = A0_2.reward_type
                                                L3_2 = L2_1.extra_reward_type
                                                L3_2 = L3_2.elemental_stone
                                                if L2_2 ~= L3_2 then
                                                  L2_2 = A0_2.reward_type
                                                  L3_2 = L2_1.extra_reward_type
                                                  L3_2 = L3_2.elemental_stone_1
                                                  if L2_2 ~= L3_2 then
                                                    L2_2 = A0_2.reward_type
                                                    L3_2 = L2_1.extra_reward_type
                                                    L3_2 = L3_2.elemental_stone_2
                                                    if L2_2 ~= L3_2 then
                                                      L2_2 = A0_2.reward_type
                                                      L3_2 = L2_1.extra_reward_type
                                                      L3_2 = L3_2.elemental_stone_3
                                                      if L2_2 ~= L3_2 then
                                                        L2_2 = A0_2.reward_type
                                                        L3_2 = L2_1.extra_reward_type
                                                        L3_2 = L3_2.elemental_stone_4
                                                        if L2_2 ~= L3_2 then
                                                          L2_2 = A0_2.reward_type
                                                          L3_2 = L2_1.extra_reward_type
                                                          L3_2 = L3_2.elemental_stone_5
                                                          if L2_2 ~= L3_2 then
                                                            goto lbl_850
                                                          end
                                                        end
                                                      end
                                                    end
                                                  end
                                                end
                                                L2_2 = {}
                                                L3_2 = TRSTR
                                                L4_2 = L2_1.extra_reward_type
                                                L4_2 = L4_2._tostring
                                                L5_2 = A0_2.reward_type
                                                L4_2 = L4_2[L5_2]
                                                L3_2 = L3_2[L4_2]
                                                L2_2.title = L3_2
                                                L2_2.color = "#efd955"
                                                L3_2 = TRSTR
                                                L3_2 = L3_2["elemental_stone.descr"]
                                                L2_2.description = L3_2
                                                do return L2_2 end
                                                goto lbl_891
                                                ::lbl_850::
                                                L2_2 = A0_2.reward_type
                                                L3_2 = L2_1.extra_reward_type
                                                L3_2 = L3_2.titan_fragment_rnd
                                                if L2_2 == L3_2 then
                                                  L2_2 = {}
                                                  L3_2 = TRSTR
                                                  L3_2 = L3_2.titan_fragment_descr
                                                  L2_2.title = L3_2
                                                  L2_2.color = "#efd955"
                                                  return L2_2
                                                else
                                                  L2_2 = A0_2.reward_type
                                                  L3_2 = L2_1.reward_type
                                                  L3_2 = L3_2.titan_attack
                                                  if L2_2 == L3_2 then
                                                    L2_2 = {}
                                                    L3_2 = TRSTR
                                                    L3_2 = L3_2.titan_attack
                                                    L2_2.title = L3_2
                                                    L2_2.color = "#efd955"
                                                    L3_2 = TRSTR
                                                    L3_2 = L3_2["titan_attack.descr"]
                                                    L2_2.description = L3_2
                                                    return L2_2
                                                  else
                                                    L2_2 = A0_2.reward_type
                                                    L3_2 = L2_1.extra_reward_type
                                                    L3_2 = L3_2.paragon_mana
                                                    if L2_2 == L3_2 then
                                                      L2_2 = {}
                                                      L3_2 = TRSTR
                                                      L3_2 = L3_2.paragon_mana
                                                      L2_2.title = L3_2
                                                      L2_2.color = "#ffffff"
                                                      L3_2 = TRSTR
                                                      L3_2 = L3_2["paragon.popup.paragon_mana"]
                                                      L2_2.description = L3_2
                                                      return L2_2
                                                    end
                                                  end
                                                end
                                              end
                                            end
                                          end
                                        end
                                      end
                                    end
                                  end
                                end
                              end
                            end
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  ::lbl_891::
end

L11_1.get_reward_info = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "title"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "description"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "status"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "preview"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "content"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "scores_icon"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2.visible = false
  end
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = 180
  L12_2 = 240
  L10_2 = L10_2(L11_2, L12_2)
  L4_2.size = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = 180
  L12_2 = 240
  L10_2 = L10_2(L11_2, L12_2)
  L5_2.size = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = 180
  L12_2 = 240
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.size = L10_2
  L10_2 = 6
  L11_2 = A1_2.color
  L12_2 = A1_2.title
  L11_2 = L11_2 .. L12_2
  L4_2.caption = L11_2
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = 0
  L13_2 = 0
  L11_2 = L11_2(L12_2, L13_2)
  L4_2.position = L11_2
  L11_2 = MyGUI
  L11_2 = L11_2.IntSize
  L12_2 = 180
  L13_2 = L4_2.textSize
  L13_2 = L13_2.height
  L11_2 = L11_2(L12_2, L13_2)
  L4_2.size = L11_2
  L11_2 = A1_2.description
  if L11_2 then
    L5_2.visible = true
    L11_2 = A1_2.description
    L5_2.caption = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 0
    L13_2 = L4_2.top
    L14_2 = L4_2.height
    L13_2 = L13_2 + L14_2
    L13_2 = L13_2 + L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L5_2.position = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = 180
    L13_2 = L5_2.textSize
    L13_2 = L13_2.height
    L11_2 = L11_2(L12_2, L13_2)
    L5_2.size = L11_2
  else
    L5_2.visible = false
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 0
    L13_2 = L4_2.top
    L14_2 = L4_2.height
    L13_2 = L13_2 + L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L5_2.position = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = 180
    L13_2 = 0
    L11_2 = L11_2(L12_2, L13_2)
    L5_2.size = L11_2
  end
  L11_2 = A1_2.status
  if L11_2 then
    L6_2.visible = true
    L11_2 = A1_2.status
    L6_2.caption = L11_2
    L11_2 = L3_2.status_icon
    if L11_2 and L9_2 then
      L11_2 = L9_2.width
      L12_2 = MyGUI
      L12_2 = L12_2.IntSize
      L13_2 = 180 - L11_2
      L14_2 = L6_2.height
      L12_2 = L12_2(L13_2, L14_2)
      L6_2.size = L12_2
      L12_2 = math
      L12_2 = L12_2.ceil
      L13_2 = L6_2.textSize
      L13_2 = L13_2.height
      L13_2 = L13_2 / 12
      L12_2 = L12_2(L13_2)
      if 1 < L12_2 then
        L14_2 = A0_2
        L13_2 = A0_2.create_text
        L15_2 = L6_2
        L13_2 = L13_2(L14_2, L15_2)
        L6_2.caption = L13_2
      end
      L13_2 = MyGUI
      L13_2 = L13_2.IntSize
      L14_2 = L6_2.textSize
      L14_2 = L14_2.width
      L15_2 = L6_2.textSize
      L15_2 = L15_2.height
      L13_2 = L13_2(L14_2, L15_2)
      L6_2.size = L13_2
    else
      L11_2 = MyGUI
      L11_2 = L11_2.IntSize
      L12_2 = 180
      L13_2 = L6_2.textSize
      L13_2 = L13_2.height
      L11_2 = L11_2(L12_2, L13_2)
      L6_2.size = L11_2
    end
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 0
    L13_2 = L5_2.top
    L14_2 = L5_2.height
    L13_2 = L13_2 + L14_2
    L13_2 = L13_2 + L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L6_2.position = L11_2
  else
    L6_2.visible = false
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 0
    L13_2 = L5_2.top
    L14_2 = L5_2.height
    L13_2 = L13_2 + L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L6_2.position = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = 180
    L13_2 = 0
    L11_2 = L11_2(L12_2, L13_2)
    L6_2.size = L11_2
  end
  L11_2 = 0
  L12_2 = A1_2.skin_id
  if L12_2 then
    L12_2 = L3_2.skip_bnt
    if not L12_2 then
      L7_2.visible = true
      L11_2 = 2
      L12_2 = MyGUI
      L12_2 = L12_2.IntPoint
      L13_2 = 60
      L14_2 = L6_2.top
      L15_2 = L6_2.height
      L14_2 = L14_2 + L15_2
      L14_2 = L14_2 + L10_2
      L14_2 = L14_2 + L11_2
      L12_2 = L12_2(L13_2, L14_2)
      L7_2.position = L12_2
      L12_2 = MyGUI
      L12_2 = L12_2.IntSize
      L13_2 = 60
      L14_2 = 22
      L12_2 = L12_2(L13_2, L14_2)
      L7_2.size = L12_2
      L13_2 = L7_2
      L12_2 = L7_2.eventMouseButtonPressed
      
      function L14_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = A0_2.root
        L1_3 = L0_3
        L0_3 = L0_3.hide
        L0_3(L1_3)
        L0_3 = nil
        L1_3 = A1_2.titan_skin
        if L1_3 then
          L1_3 = require
          L2_3 = "window.titans.info.new_skin_modal"
          L1_3 = L1_3(L2_3)
          L2_3 = A1_2.skin_id
          L3_3 = {}
          L4_3 = A1_2.status
          L3_3.status = L4_3
          L3_3.preview = true
          L4_3 = L3_2.header
          L3_3.header = L4_3
          L4_3 = A0_2._action
          L1_3 = L1_3(L2_3, L3_3, L4_3)
          L0_3 = L1_3
        else
          L1_3 = require
          L2_3 = "window.new_skin_modal"
          L1_3 = L1_3(L2_3)
          L2_3 = A1_2.skin_id
          L3_3 = {}
          L4_3 = A1_2.status
          L3_3.status = L4_3
          L3_3.preview = true
          L4_3 = L3_2.header
          L3_3.header = L4_3
          L4_3 = A0_2._action
          L1_3 = L1_3(L2_3, L3_3, L4_3)
          L0_3 = L1_3
        end
        L2_3 = L0_3
        L1_3 = L0_3.show
        L1_3(L2_3)
      end
      
      L12_2(L13_2, L14_2)
  end
  else
    L12_2 = A1_2.hero_id
    if L12_2 then
      L7_2.visible = true
      L11_2 = 2
      L12_2 = MyGUI
      L12_2 = L12_2.IntPoint
      L13_2 = 60
      L14_2 = L6_2.top
      L15_2 = L6_2.height
      L14_2 = L14_2 + L15_2
      L14_2 = L14_2 + L10_2
      L14_2 = L14_2 + L11_2
      L12_2 = L12_2(L13_2, L14_2)
      L7_2.position = L12_2
      L12_2 = MyGUI
      L12_2 = L12_2.IntSize
      L13_2 = 60
      L14_2 = 22
      L12_2 = L12_2(L13_2, L14_2)
      L7_2.size = L12_2
      L13_2 = L7_2
      L12_2 = L7_2.eventMouseButtonPressed
      
      function L14_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2.root
        L1_3 = L0_3
        L0_3 = L0_3.hide
        L0_3(L1_3)
        L0_3 = require
        L1_3 = "window.heroes_info.heroes_info_modal"
        L0_3 = L0_3(L1_3)
        L2_3 = L0_3
        L1_3 = L0_3.show_not_opened_hero_window
        L3_3 = A1_2.hero_id
        L1_3(L2_3, L3_3)
      end
      
      L12_2(L13_2, L14_2)
    else
      L7_2.visible = false
      L12_2 = MyGUI
      L12_2 = L12_2.IntPoint
      L13_2 = 60
      L14_2 = L6_2.top
      L15_2 = L6_2.height
      L14_2 = L14_2 + L15_2
      L12_2 = L12_2(L13_2, L14_2)
      L7_2.position = L12_2
      L12_2 = MyGUI
      L12_2 = L12_2.IntSize
      L13_2 = 60
      L14_2 = 0
      L12_2 = L12_2(L13_2, L14_2)
      L7_2.size = L12_2
    end
  end
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = 12
  L14_2 = 12
  L12_2 = L12_2(L13_2, L14_2)
  L8_2.position = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = 180
  L14_2 = L7_2.top
  L15_2 = L7_2.height
  L14_2 = L14_2 + L15_2
  L14_2 = L14_2 - L11_2
  L12_2 = L12_2(L13_2, L14_2)
  L8_2.size = L12_2
  L12_2 = A0_2.root
  L12_2 = L12_2.widget
  L13_2 = MyGUI
  L13_2 = L13_2.IntSize
  L14_2 = L8_2.width
  L14_2 = L14_2 + 18
  L15_2 = L8_2.height
  L15_2 = L15_2 + 21
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.size = L13_2
  L12_2 = L6_2.visible
  if L12_2 then
    L12_2 = L3_2.status_icon
    if L12_2 and L9_2 then
      L9_2.visible = true
      L12_2 = L3_2.status_icon
      L9_2.image = L12_2
      L12_2 = L6_2.textSize
      L12_2 = L12_2.width
      L13_2 = {}
      L14_2 = L12_2
      L15_2 = L6_2.top
      L16_2 = L6_2.height
      L15_2 = L15_2 + L16_2
      L16_2 = L9_2.height
      L15_2 = L15_2 - L16_2
      L15_2 = L15_2 + 2
      L13_2[1] = L14_2
      L13_2[2] = L15_2
      L9_2.position = L13_2
      L13_2 = L8_1.center_widgets_in_container_h
      L14_2 = L8_2
      L15_2 = {}
      L16_2 = L6_2
      L17_2 = L9_2
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L16_2 = 0
      L13_2(L14_2, L15_2, L16_2)
    end
  end
end

L11_1.update_info = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.instance
  L3_2 = A1_2.level
  L3_2 = L3_2.donate_id
  if L3_2 then
    L3_2 = L2_2.model
    L3_2 = L3_2.season_battle
    L4_2 = L3_2
    L3_2 = L3_2.has_battle_pass
    L5_2 = A1_2.level_name
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L3_2 = true
      return L3_2
    end
  end
  L3_2 = false
  return L3_2
end

L11_1.is_pay_pass = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  if not A3_2 then
    L4_2 = {}
    A3_2 = L4_2
  end
  L4_2 = L11_1.get_reward_info
  L5_2 = A2_2
  L6_2 = A3_2.is_taken
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L3_1.instance
  L6_2 = L5_2.model
  L6_2 = L6_2.season_battle
  L6_2 = L6_2.state
  L6_2 = L6_2.progress
  L7_2 = A3_2.show_status
  if L7_2 then
    L7_2 = A3_2.is_taken
    if L7_2 then
      L7_2 = "#0fe7ff"
      L8_2 = TRSTR
      L8_2 = L8_2["season_reward.taken"]
      L7_2 = L7_2 .. L8_2
      L4_2.status = L7_2
    else
      L8_2 = A0_2
      L7_2 = A0_2.is_pay_pass
      L9_2 = A2_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = A2_2.progress_target
        if L6_2 < L7_2 then
          L7_2 = "#f2db22"
          L8_2 = L0_1.format
          L9_2 = {}
          L10_2 = TRSTR
          L10_2 = L10_2["season_reward.need_pass_and_progress"]
          L11_2 = "#ffffff"
          L12_2 = TRSTR
          L12_2 = L12_2.icon_season_progress
          L13_2 = L4_1.int_to_string
          L14_2 = A2_2.progress_target
          L14_2 = L14_2 - L6_2
          L13_2 = L13_2(L14_2)
          L14_2 = "#f2db22"
          L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
          L9_2.progress_amount = L11_2
          L11_2 = TRSTR
          L12_2 = "season_battle."
          L13_2 = A2_2.level_name
          L12_2 = L12_2 .. L13_2
          L11_2 = L11_2[L12_2]
          L9_2.pass = L11_2
          L9_2[1] = L10_2
          L8_2 = L8_2(L9_2)
          L7_2 = L7_2 .. L8_2
          L4_2.status = L7_2
        else
          L7_2 = "#f2db22"
          L8_2 = L0_1.format
          L9_2 = {}
          L10_2 = TRSTR
          L10_2 = L10_2["season_reward.need_pass"]
          L11_2 = TRSTR
          L12_2 = "season_battle."
          L13_2 = A2_2.level_name
          L12_2 = L12_2 .. L13_2
          L11_2 = L11_2[L12_2]
          L9_2.pass = L11_2
          L9_2[1] = L10_2
          L8_2 = L8_2(L9_2)
          L7_2 = L7_2 .. L8_2
          L4_2.status = L7_2
        end
      else
        L7_2 = A2_2.progress_target
        if L6_2 < L7_2 then
          L7_2 = "#0fe7ff"
          L8_2 = L0_1.format
          L9_2 = {}
          L10_2 = TRSTR
          L10_2 = L10_2["season_reward.need_progress"]
          L11_2 = "#ffffff"
          L12_2 = TRSTR
          L12_2 = L12_2.icon_season_progress
          L13_2 = L4_1.int_to_string
          L14_2 = A2_2.progress_target
          L14_2 = L14_2 - L6_2
          L13_2 = L13_2(L14_2)
          L11_2 = L11_2 .. L12_2 .. L13_2
          L9_2.progress_amount = L11_2
          L9_2[1] = L10_2
          L8_2 = L8_2(L9_2)
          L7_2 = L7_2 .. L8_2
          L4_2.status = L7_2
        end
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.update_info
  L9_2 = L4_2
  L10_2 = A3_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.show_on_widget
  L9_2 = A1_2
  L7_2(L8_2, L9_2)
end

L11_1.show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L11_1.close = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.caption
  L3_2 = {}
  L5_2 = L2_2
  L4_2 = L2_2.gmatch
  L6_2 = "%S+"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = MyGUI
    L8_2 = L8_2.LanguageManager
    L8_2 = L8_2.getOnlyText
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L11_2 = {}
    L11_2.word = L7_2
    L12_2 = string
    L12_2 = L12_2.len
    L13_2 = L8_2
    L12_2 = L12_2(L13_2)
    L11_2.len = L12_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = {}
  L5_2 = {}
  L6_2 = -1
  L7_2 = -1
  L8_2 = #L3_2
  L9_2 = 1
  while L8_2 >= L9_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L5_2
    L12_2 = 1
    L13_2 = L3_2[L8_2]
    L13_2 = L13_2.word
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L7_2 + 1
    L11_2 = L3_2[L8_2]
    L11_2 = L11_2.len
    L7_2 = L10_2 + L11_2
    L10_2 = L6_2 + 1
    L11_2 = L3_2[L9_2]
    L11_2 = L11_2.len
    L10_2 = L10_2 + L11_2
    while L8_2 > L9_2 and L7_2 < L10_2 do
      L8_2 = L8_2 - 1
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L5_2
      L13_2 = 1
      L14_2 = L3_2[L8_2]
      L14_2 = L14_2.word
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = L7_2 + 1
      L12_2 = L3_2[L8_2]
      L12_2 = L12_2.len
      L7_2 = L11_2 + L12_2
    end
    if L9_2 < L8_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L3_2[L9_2]
      L13_2 = L13_2.word
      L11_2(L12_2, L13_2)
      L11_2 = L6_2 + 1
      L12_2 = L3_2[L9_2]
      L12_2 = L12_2.len
      L6_2 = L11_2 + L12_2
      L9_2 = L9_2 + 1
    end
    L8_2 = L8_2 - 1
  end
  L10_2 = table
  L10_2 = L10_2.concat
  L11_2 = L4_2
  L12_2 = " "
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = table
  L11_2 = L11_2.concat
  L12_2 = L5_2
  L13_2 = " "
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L10_2
  L13_2 = "\n"
  L14_2 = L11_2
  L12_2 = L12_2 .. L13_2 .. L14_2
  return L12_2
end

L11_1.create_text = L15_1
return L11_1
