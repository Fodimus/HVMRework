local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.mail.mail_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.guild_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.chest"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.iap"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.actions.special_actions"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1.element_class
L13_1 = L13_1(L14_1)

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._layout_name = "mail_cell.layout"
end

L13_1._init = L14_1

function L14_1(A0_2, ...)
  local L1_2
end

L13_1.setup_opened = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.unreaded
  if L1_2 then
    L1_2 = A0_2.layout
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "letter_icon"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.selected = true
    L1_2 = L5_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.get_user_profile_data
    L3_2 = "unreaded_mails"
    L1_2 = L1_2(L2_2, L3_2)
    if not L1_2 then
      L1_2 = {}
    end
    L2_2 = L0_1.remove
    L3_2 = L1_2
    L4_2 = A0_2.id
    L2_2(L3_2, L4_2)
    L2_2 = L5_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "unreaded_mails"
    L5_2 = L1_2
    L2_2(L3_2, L4_2, L5_2)
  end
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.mark_readed
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.mark_readed = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.options
  L1_2 = L1_2.rewards
  return L1_2
end

L13_1.get_rewards = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.options
  L1_2 = L1_2.remove_at
  return L1_2
end

L13_1.get_remove_at = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.options
  L1_2 = L1_2.created_at
  return L1_2
end

L13_1.get_created_at = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.text_params
  L1_2 = L1_2.button
  return L1_2
end

L13_1.get_button = L14_1
L14_1 = {}
L14_1.titans_arena = true
L14_1.depths_chaos = true

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.is_action
  if L1_2 == "beginner_booster" then
    L2_2 = application
    L2_2 = L2_2.resources
    L3_2 = L2_2
    L2_2 = L2_2.GetImage
    L4_2 = "gamedata/art/actions/beginner_booster_icon.nxi"
    return L2_2(L3_2, L4_2)
  elseif L1_2 == "bastion" then
    L2_2 = "bastion/icon_common.nxi"
    L3_2 = require
    L4_2 = "client.actions.special_actions"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2[L1_2]
    L5_2 = L4_2
    L4_2 = L4_2.get
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.text_params
    if L5_2 then
      L5_2 = A0_2.text_params
      L5_2 = L5_2.season_id
      if L5_2 then
        L5_2 = L4_2.current_season
        L6_2 = A0_2.text_params
        L6_2 = L6_2.season_id
        if L5_2 == L6_2 then
          L2_2 = L4_2.icon
        else
          L5_2 = L10_1.bastion_seasons
          L5_2 = L5_2.by_id
          L6_2 = A0_2.text_params
          L6_2 = L6_2.season_id
          L5_2 = L5_2[L6_2]
          if not L5_2 then
            L5_2 = {}
          end
          L6_2 = L5_2.reskin
          if not L6_2 then
            L6_2 = ""
          end
          if L6_2 ~= "" then
            L7_2 = "_"
            L8_2 = L6_2
            L6_2 = L7_2 .. L8_2
          end
          L7_2 = "bastion/icon_common"
          L8_2 = L6_2
          L9_2 = ".nxi"
          L2_2 = L7_2 .. L8_2 .. L9_2
        end
    end
    else
      L2_2 = L4_2.icon
    end
    L5_2 = application
    L5_2 = L5_2.resources
    L6_2 = L5_2
    L5_2 = L5_2.GetImage
    L7_2 = "gamedata/art/"
    L8_2 = L2_2
    L7_2 = L7_2 .. L8_2
    return L5_2(L6_2, L7_2)
  elseif L1_2 == "fortune" or L1_2 == "fortune_action" then
    L2_2 = "actions/icon_fortune_2.nxi"
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.season_id
      if L3_2 then
        L3_2 = L10_1.fortune_action
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.season_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L2_2 = L3_2.icon
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "tournament" then
    L2_2 = images
    L2_2 = L2_2.icons
    L2_2 = L2_2.tournament_icon
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.season_id
      if L3_2 then
        L3_2 = L10_1.tournament_seasons
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.season_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = L3_2.reskin
          if L4_2 and L4_2 ~= "" then
            L5_2 = images
            L5_2 = L5_2.icons
            L6_2 = L4_2
            L7_2 = "_tournament_icon"
            L6_2 = L6_2 .. L7_2
            L2_2 = L5_2[L6_2]
          end
        end
      end
    end
    return L2_2
  elseif L1_2 == "treasure" then
    L2_2 = "treasure/icon_common_common.nxi"
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.action_id
      if L3_2 then
        L3_2 = L10_1.treasure_seasons
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.action_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = L3_2.reskin_icon
          if not L4_2 then
            L4_2 = ""
          end
          L5_2 = "treasure/icon_common_"
          L6_2 = L4_2
          L7_2 = ".nxi"
          L2_2 = L5_2 .. L6_2 .. L7_2
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "cyber" then
    L2_2 = "cyber/icon_cyber_common.nxi"
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.season_id
      if L3_2 then
        L3_2 = L10_1.collection_seasons
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.season_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = L3_2.pass_reskin
          if not L4_2 then
            L4_2 = ""
          end
          if L4_2 and L4_2 ~= "" then
            L5_2 = "_"
            L6_2 = L4_2
            L4_2 = L5_2 .. L6_2
          end
          L5_2 = "cyber/icon_cyber_common"
          L6_2 = L4_2
          L7_2 = ".nxi"
          L2_2 = L5_2 .. L6_2 .. L7_2
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "collection" then
    L2_2 = "collection/icon_common_collection.nxi"
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.season_id
      if L3_2 then
        L3_2 = L10_1.collection_seasons
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.season_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = L3_2.pass_reskin
          if not L4_2 then
            L4_2 = ""
          end
          if L4_2 and L4_2 ~= "" then
            L5_2 = "_"
            L6_2 = L4_2
            L4_2 = L5_2 .. L6_2
          end
          L5_2 = "collection/icon"
          L6_2 = L4_2
          L7_2 = "_collection.nxi"
          L2_2 = L5_2 .. L6_2 .. L7_2
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "vip_tree" then
    L2_2 = "vip_tree/action_icon_common.nxi"
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.season_id
      if L3_2 then
        L3_2 = L10_1.vip_tree
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.season_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = L3_2.skin
          if not L4_2 then
            L4_2 = ""
          end
          L5_2 = "vip_tree/action_icon_"
          L6_2 = L4_2
          L7_2 = ".nxi"
          L2_2 = L5_2 .. L6_2 .. L7_2
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "valor_tree" then
    L2_2 = "valor_tree/action_icon_1_common.nxi"
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.season_id
      if L3_2 then
        L3_2 = L10_1.valor_tree
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.season_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = L3_2.skin
          if not L4_2 then
            L4_2 = "common"
          end
          L5_2 = "valor_tree/action_icon_1_"
          L6_2 = L4_2
          L7_2 = ".nxi"
          L2_2 = L5_2 .. L6_2 .. L7_2
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "clanwar" then
    L2_2 = "clanwars/icon_common.nxi"
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.season_id
      if L3_2 then
        L3_2 = L10_1.clanwar_seasons
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.season_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = L3_2.reskin
          if L4_2 and L4_2 ~= "" then
            L5_2 = "clanwars/icon_common"
            L6_2 = L4_2
            L7_2 = ".nxi"
            L2_2 = L5_2 .. L6_2 .. L7_2
          end
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "equality_arena" then
    L2_2 = "eq_arena/icon_common.nxi"
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "story_event" then
    L2_2 = "story_event/story_event_icon.nxi"
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "titans_pve" then
    L2_2 = "titans/icon_common.nxi"
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "festive_event" then
    L2_2 = "festive_event/halloween/icon_common.nxi"
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.season_id
      if L3_2 then
        L3_2 = L10_1.festive_event
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.season_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = L3_2.reskin
          L5_2 = L5_1.instance
          L5_2 = L5_2.model
          L5_2 = L5_2.actions
          L5_2 = L5_2.festive_event
          L6_2 = L5_2
          L5_2 = L5_2.get_pass
          L7_2 = L3_2.start_at
          L7_2 = L7_2 + 1
          L8_2 = true
          L5_2 = L5_2(L6_2, L7_2, L8_2)
          if L5_2 then
            L6_2 = L10_1.festive_event_settings
            L6_2 = L6_2.advanced_pass_donate_id
            if L5_2 == L6_2 then
              L6_2 = "festive_event/"
              L7_2 = L4_2
              L8_2 = "/icon_advance.nxi"
              L2_2 = L6_2 .. L7_2 .. L8_2
          end
          elseif L5_2 then
            L6_2 = "festive_event/"
            L7_2 = L4_2
            L8_2 = "/icon_gold.nxi"
            L2_2 = L6_2 .. L7_2 .. L8_2
          else
            L6_2 = "festive_event/"
            L7_2 = L4_2
            L8_2 = "/icon_common.nxi"
            L2_2 = L6_2 .. L7_2 .. L8_2
          end
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "depths_chaos_event" then
    L2_2 = 1
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.season_id
      if L3_2 then
        L3_2 = L10_1.depths_chaos_seasons
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.season_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = L5_1.instance
          L4_2 = L4_2.model
          L4_2 = L4_2.donate
          L5_2 = ipairs
          L6_2 = L10_1.depths_chaos_quest_pass_rewards
          L6_2 = L6_2.by_donate_id_sorted
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          for L8_2, L9_2 in L5_2, L6_2, L7_2 do
            L10_2 = L9_2.donate_id
            L10_2 = L4_2[L10_2]
            L10_2 = L10_2.last_purchased_at
            if 0 < L10_2 then
              L11_2 = L3_2.from
              if L10_2 >= L11_2 then
                L11_2 = L3_2.to
                if L10_2 <= L11_2 then
                  L2_2 = L8_2
                end
              end
            end
          end
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/depths_chaos_quests/icon_pass_"
    L6_2 = L2_2
    L7_2 = ".nxi"
    L5_2 = L5_2 .. L6_2 .. L7_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "hike_event" then
    L2_2 = "hike_event/common/action_icon.nxi"
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.season_id
      if L3_2 then
        L3_2 = L10_1.hike_event
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.season_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = L5_1.instance
          L4_2 = L4_2.model
          L4_2 = L4_2.actions
          L4_2 = L4_2.hike_event
          L5_2 = L4_2
          L4_2 = L4_2.get_pass
          L6_2 = L3_2.start_at
          L6_2 = L6_2 + 1
          L7_2 = true
          L4_2 = L4_2(L5_2, L6_2, L7_2)
          if L4_2 then
            L5_2 = L10_1.hike_event_settings
            L5_2 = L5_2.advanced_pass_donate_id
            if L4_2 == L5_2 then
              L2_2 = "hike_event/common/action_icon_pass_advanced.nxi"
          end
          elseif L4_2 then
            L2_2 = "hike_event/common/action_icon_pass.nxi"
          else
            L2_2 = "hike_event/common/action_icon.nxi"
          end
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  elseif L1_2 == "hero_event" then
    L2_2 = "hero_event/common/icon_common.nxi"
    L3_2 = A0_2.text_params
    if L3_2 then
      L3_2 = A0_2.text_params
      L3_2 = L3_2.season_id
      if L3_2 then
        L3_2 = L10_1.hero_event_seasons
        L3_2 = L3_2.by_id
        L4_2 = A0_2.text_params
        L4_2 = L4_2.season_id
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = L3_2.reskin
          L5_2 = L5_1.instance
          L5_2 = L5_2.model
          L5_2 = L5_2.actions
          L5_2 = L5_2.hero_event
          L6_2 = L5_2
          L5_2 = L5_2.get_pass
          L7_2 = L3_2.from
          L7_2 = L7_2 + 1
          L8_2 = true
          L5_2 = L5_2(L6_2, L7_2, L8_2)
          if L5_2 then
            L6_2 = L10_1.hero_event_settings
            L6_2 = L6_2.advanced_pass_donate_id
            if L5_2 == L6_2 then
              L6_2 = "hero_event/"
              L7_2 = L4_2
              L8_2 = "/icon_advance.nxi"
              L2_2 = L6_2 .. L7_2 .. L8_2
          end
          elseif L5_2 then
            L6_2 = "hero_event/"
            L7_2 = L4_2
            L8_2 = "/icon_gold.nxi"
            L2_2 = L6_2 .. L7_2 .. L8_2
          else
            L6_2 = "hero_event/"
            L7_2 = L4_2
            L8_2 = "/icon_common.nxi"
            L2_2 = L6_2 .. L7_2 .. L8_2
          end
        end
      end
    end
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetImage
    L5_2 = "gamedata/art/"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    return L3_2(L4_2, L5_2)
  else
    L2_2 = L14_1[L1_2]
    if L2_2 then
      L2_2 = L1_2
      L3_2 = "/icon_common.nxi"
      L2_2 = L2_2 .. L3_2
      L3_2 = A0_2.text_params
      if L3_2 then
        L3_2 = A0_2.text_params
        L3_2 = L3_2.season_id
        if L3_2 then
          L3_2 = L1_2
          L4_2 = "_seasons"
          L3_2 = L3_2 .. L4_2
          L3_2 = L10_1[L3_2]
          if L3_2 then
            L4_2 = L3_2.by_id
            L5_2 = A0_2.text_params
            L5_2 = L5_2.season_id
            L4_2 = L4_2[L5_2]
            L5_2 = L12_1[L1_2]
            if L4_2 and L5_2 then
              L7_2 = L5_2
              L6_2 = L5_2.get
              L8_2 = A0_2.options
              L8_2 = L8_2.created_at
              L6_2 = L6_2(L7_2, L8_2)
              L2_2 = L6_2.icon
            end
          end
        end
      end
      L3_2 = application
      L3_2 = L3_2.resources
      L4_2 = L3_2
      L3_2 = L3_2.GetImage
      L5_2 = "gamedata/art/"
      L6_2 = L2_2
      L5_2 = L5_2 .. L6_2
      return L3_2(L4_2, L5_2)
    end
  end
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A1_2
  L2_2 = A1_2.findSkinWidget
  L4_2 = "icon_background"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/actions/mail_resource_background.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L3_2 = A1_2
  L2_2 = A1_2.findSkinWidget
  L4_2 = "icon_background"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
end

L13_1.make_background_visible = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.guild_icon
  if L1_2 then
    L1_2 = A0_2.layout
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "guild_frame"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
    L3_2 = A0_2
    L2_2 = A0_2.make_background_visible
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    L2_2 = L2_1.setup_guild_icon
    L3_2 = A0_2.layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "guild_icon"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.guild_icon
    L2_2(L3_2, L4_2)
  else
    L1_2 = A0_2.item_icon
    if L1_2 then
      L1_2 = A0_2.layout
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "item_icon"
      L1_2 = L1_2(L2_2, L3_2)
      L1_2.visible = true
      L1_2 = L7_1.fill_layout
      L2_2 = A0_2.layout
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "item_icon"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = A0_2.item_icon
      L4_2 = false
      L1_2(L2_2, L3_2, L4_2)
    else
      L1_2 = A0_2.chest_icon
      if L1_2 then
        L1_2 = L8_1
        L1_2 = L1_2()
        A0_2.chest_obj = L1_2
        L1_2 = A0_2.layout
        L2_2 = L1_2
        L1_2 = L1_2.findWidget
        L3_2 = "chest_icon"
        L1_2 = L1_2(L2_2, L3_2)
        L2_2 = {}
        L2_2.widget = L1_2
        L3_2 = {}
        L4_2 = L1_2.width
        L4_2 = L4_2 / 2
        L5_2 = L1_2.height
        L5_2 = L5_2 - 10
        L3_2[1] = L4_2
        L3_2[2] = L5_2
        L2_2.pos = L3_2
        L2_2.scale = 0.3
        L3_2 = A0_2.chest_amount
        if L3_2 then
          L3_2 = A0_2.layout
          L4_2 = L3_2
          L3_2 = L3_2.findWidget
          L5_2 = "chest_amount"
          L3_2 = L3_2(L4_2, L5_2)
          L4_2 = "x"
          L5_2 = A0_2.chest_amount
          L4_2 = L4_2 .. L5_2
          L3_2.caption = L4_2
        end
        L3_2 = A0_2.chest_icon
        if L3_2 == "pairs" then
          L2_2.animation_name = "/images/chests.nxa#pairs"
          L3_2 = A0_2.text_params
          L3_2 = L3_2.chest_id
          if not L3_2 then
            goto lbl_132
          end
          L3_2 = L10_1.pair_chests
          L3_2 = L3_2.by_id
          L4_2 = A0_2.text_params
          L4_2 = L4_2.chest_id
          L3_2 = L3_2[L4_2]
          if L3_2 then
            L4_2 = L3_2.legend
            if L4_2 then
              L4_2 = L3_2.titan
              if L4_2 then
                L4_2 = "/images/chests.nxa#titan_legend_pairs"
                if L4_2 then
                  goto lbl_93
                end
              end
              L4_2 = "/images/chests.nxa#legend_pairs"
              ::lbl_93::
              L2_2.animation_name = L4_2
              L2_2.scale = 0.25
          end
          else
            if L3_2 then
              L4_2 = L3_2.pet
              if L4_2 then
                L2_2.animation_name = "/images/chests.nxa#pet_pairs"
                L2_2.scale = 0.25
                L4_2 = {}
                L5_2 = L1_2.width
                L5_2 = L5_2 / 2
                L6_2 = L1_2.height
                L6_2 = L6_2 - 5
                L4_2[1] = L5_2
                L4_2[2] = L6_2
                L2_2.pos = L4_2
            end
            elseif L3_2 then
              L4_2 = L3_2.titan
              if L4_2 then
                L2_2.animation_name = "/images/chests.nxa#titan_pairs"
                L2_2.scale = 0.25
              end
            end
          end
        else
          L3_2 = string
          L3_2 = L3_2.find
          L4_2 = A0_2.chest_icon
          L5_2 = "unic_heroes_chest"
          L3_2 = L3_2(L4_2, L5_2)
          if L3_2 then
            L2_2.animation_name = "/images/animations/unic_heroes_chest.nxa"
            L3_2 = A0_2.chest_icon
            L2_2.type = L3_2
          else
            L3_2 = A0_2.chest_icon
            L2_2.type = L3_2
          end
        end
        ::lbl_132::
        L3_2 = A0_2.chest_obj
        L4_2 = L3_2
        L3_2 = L3_2.load
        L5_2 = L2_2
        L3_2(L4_2, L5_2)
        L3_2 = A0_2.chest_obj
        L4_2 = L3_2
        L3_2 = L3_2.play
        L5_2 = "chest_ready"
        L6_2 = true
        L3_2(L4_2, L5_2, L6_2)
      else
        L1_2 = A0_2.avatar_icon
        if L1_2 then
          L1_2 = A0_2.layout
          L2_2 = L1_2
          L1_2 = L1_2.findWidget
          L3_2 = "main_hex"
          L1_2 = L1_2(L2_2, L3_2)
          L2_2 = L4_1.fill_season_reward
          L3_2 = L1_2
          L4_2 = {}
          L5_2 = L9_1.reward_type
          L5_2 = L5_2.avatar
          L4_2.reward_type = L5_2
          L5_2 = A0_2.avatar_icon
          L4_2.reward_tag = L5_2
          L5_2 = {}
          L5_2.template = "medium"
          L5_2.multistate = 1
          L2_2 = L2_2(L3_2, L4_2, L5_2)
          L3_2 = {}
          L4_2 = -2
          L5_2 = 9
          L3_2[1] = L4_2
          L3_2[2] = L5_2
          L2_2.position = L3_2
        else
          L1_2 = A0_2.is_subscribe
          if L1_2 then
            L1_2 = L10_1.donate
            L1_2 = L1_2.by_id
            L2_2 = A0_2.text_params
            L2_2 = L2_2.subscribe_id
            L1_2 = L1_2[L2_2]
            L2_2 = A0_2.layout
            L3_2 = L2_2
            L2_2 = L2_2.findWidget
            L4_2 = "action_icon"
            L2_2 = L2_2(L3_2, L4_2)
            L4_2 = A0_2
            L3_2 = A0_2.make_background_visible
            L5_2 = L2_2
            L3_2(L4_2, L5_2)
            L3_2 = "gamedata/art/purchase_icons/"
            L4_2 = L1_2.icon
            L5_2 = ".nxi"
            L3_2 = L3_2 .. L4_2 .. L5_2
            L4_2 = application
            L4_2 = L4_2.resources
            L5_2 = L4_2
            L4_2 = L4_2.GetDelayedImage
            L6_2 = L3_2
            L7_2 = false
            L4_2 = L4_2(L5_2, L6_2, L7_2)
            L6_2 = L2_2
            L5_2 = L2_2.findSkinWidget
            L7_2 = "front_icon"
            L5_2 = L5_2(L6_2, L7_2)
            L5_2.image = L4_2
            L6_2 = L2_2
            L5_2 = L2_2.findSkinWidget
            L7_2 = "front_icon"
            L5_2 = L5_2(L6_2, L7_2)
            L5_2.visible = true
            L2_2.visible = true
          else
            L1_2 = A0_2.is_quantum_converter
            if L1_2 then
              L1_2 = A0_2.layout
              L2_2 = L1_2
              L1_2 = L1_2.findWidget
              L3_2 = "action_icon"
              L1_2 = L1_2(L2_2, L3_2)
              L1_2.visible = true
              L1_2 = A0_2.layout
              L2_2 = L1_2
              L1_2 = L1_2.findWidget
              L3_2 = "action_icon"
              L1_2 = L1_2(L2_2, L3_2)
              L2_2 = L1_2
              L1_2 = L1_2.findSkinWidget
              L3_2 = "icon"
              L1_2 = L1_2(L2_2, L3_2)
              L2_2 = application
              L2_2 = L2_2.resources
              L3_2 = L2_2
              L2_2 = L2_2.GetImage
              L4_2 = "gamedata/art/purchase_icons/ng_icon_quantum_converter.nxi"
              L2_2 = L2_2(L3_2, L4_2)
              L1_2.image = L2_2
            else
              L1_2 = A0_2.card_id
              if L1_2 then
                L1_2 = A0_2.card_id
                if L1_2 ~= 0 then
                  L1_2 = A0_2.layout
                  L2_2 = L1_2
                  L1_2 = L1_2.findWidget
                  L3_2 = "action_icon"
                  L1_2 = L1_2(L2_2, L3_2)
                  L1_2.visible = true
                  L1_2 = L10_1.bonus_cards
                  L1_2 = L1_2.by_id
                  L2_2 = A0_2.card_id
                  L1_2 = L1_2[L2_2]
                  L2_2 = A0_2.layout
                  L3_2 = L2_2
                  L2_2 = L2_2.findWidget
                  L4_2 = "action_icon"
                  L2_2 = L2_2(L3_2, L4_2)
                  L3_2 = L2_2
                  L2_2 = L2_2.findSkinWidget
                  L4_2 = "icon"
                  L2_2 = L2_2(L3_2, L4_2)
                  L3_2 = application
                  L3_2 = L3_2.resources
                  L4_2 = L3_2
                  L3_2 = L3_2.GetImage
                  L5_2 = "gamedata/art/"
                  L6_2 = L1_2.icon
                  L5_2 = L5_2 .. L6_2
                  L3_2 = L3_2(L4_2, L5_2)
                  L2_2.image = L3_2
              end
              else
                L1_2 = A0_2.is_action
                if L1_2 then
                  L1_2 = L15_1
                  L2_2 = A0_2
                  L1_2 = L1_2(L2_2)
                  if L1_2 then
                    L2_2 = A0_2.layout
                    L3_2 = L2_2
                    L2_2 = L2_2.findWidget
                    L4_2 = "action_icon"
                    L2_2 = L2_2(L3_2, L4_2)
                    L2_2.visible = true
                    L2_2 = A0_2.layout
                    L3_2 = L2_2
                    L2_2 = L2_2.findWidget
                    L4_2 = "action_icon"
                    L2_2 = L2_2(L3_2, L4_2)
                    L3_2 = L2_2
                    L2_2 = L2_2.findSkinWidget
                    L4_2 = "icon"
                    L2_2 = L2_2(L3_2, L4_2)
                    L2_2.image = L1_2
                  end
                else
                  L1_2 = A0_2.image_icon
                  if L1_2 then
                    L1_2 = A0_2.image_icon
                    if L1_2 == "assignments_pass" then
                      L1_2 = A0_2.layout
                      L2_2 = L1_2
                      L1_2 = L1_2.findWidget
                      L3_2 = "action_icon"
                      L1_2 = L1_2(L2_2, L3_2)
                      L1_2.visible = true
                      L3_2 = A0_2
                      L2_2 = A0_2.make_background_visible
                      L4_2 = L1_2
                      L2_2(L3_2, L4_2)
                      L3_2 = L1_2
                      L2_2 = L1_2.findSkinWidget
                      L4_2 = "icon_round"
                      L2_2 = L2_2(L3_2, L4_2)
                      L3_2 = images
                      L3_2 = L3_2.assignments
                      L3_2 = L3_2.pass
                      L2_2.image = L3_2
                      L3_2 = L1_2
                      L2_2 = L1_2.findSkinWidget
                      L4_2 = "icon_round"
                      L2_2 = L2_2(L3_2, L4_2)
                      L2_2.visible = true
                    end
                  else
                    L1_2 = A0_2.layout
                    L2_2 = L1_2
                    L1_2 = L1_2.findWidget
                    L3_2 = "letter_icon"
                    L1_2 = L1_2(L2_2, L3_2)
                    L1_2.visible = true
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

L13_1.build_icon = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.type
  L1_2 = L1_2 ~= "permanent"
  return L1_2
end

L13_1.get_show_button = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    A1_2.enabled = false
  end
  L2_2 = A0_2.tab
  L3_2 = L2_2
  L2_2 = L2_2.on_get_click
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
end

L13_1.on_btn_click = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    A1_2.enabled = false
  end
  L2_2 = A0_2.tab
  L3_2 = L2_2
  L2_2 = L2_2.on_second_click
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
end

L13_1.on_second_btn_click = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = #L2_2
    if L3_2 ~= 0 then
      L3_2 = A0_2.text_params
      L3_2 = A0_2.text_params
      L3_2 = L3_2.always_hide_reward
    end
  end
  L3_2 = not L3_2 or L3_2
  L4_2 = A0_2.text
  if L4_2 then
    L4_2 = A0_2.text
  end
  L4_2 = L4_2 ~= "" or L4_2
  L6_2 = A0_2
  L5_2 = A0_2.get_show_button
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.type
  L6_2 = A0_2.text_params
  if L6_2 then
    L6_2 = A0_2.text_params
    L6_2 = L6_2 == "invite" or L6_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_remove_at
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2 or L8_2
  L8_2 = L7_2 and L7_2 ~= 0
  L9_2 = MyGUI
  L9_2 = L9_2.LayoutManager
  L9_2 = L9_2.getInstancePtr
  L9_2 = L9_2()
  L10_2 = L9_2
  L9_2 = L9_2.loadLayout
  L11_2 = "ui/mail_events/"
  L12_2 = A0_2._layout_name
  L11_2 = L11_2 .. L12_2
  L12_2 = ""
  L13_2 = A1_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = L9_2[1]
  A0_2.layout = L9_2
  L9_2 = A0_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "header"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.header
  L9_2.caption = L10_2
  L9_2 = A0_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "content_text"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.text
  L9_2.caption = L10_2
  L9_2 = log
  L9_2 = L9_2.debug
  L10_2 = "[mail]"
  L11_2 = A0_2.type
  L12_2 = "text:"
  L13_2 = A0_2.text
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = A0_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "dot"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.unreaded
  L9_2.visible = L10_2
  L9_2 = A0_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "letter_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.unreaded
  L10_2 = not L10_2
  L9_2.selected = L10_2
  L10_2 = A0_2
  L9_2 = A0_2.build_icon
  L9_2(L10_2)
  L9_2 = A0_2.layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "get_button"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = L5_2
  L9_2.enabled = true
  if L5_2 then
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3
      
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_btn_click
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L12_2 = A0_2
    L11_2 = A0_2.get_button
    L11_2 = L11_2(L12_2)
    L12_2 = nil
    L13_2 = A0_2.is_subscribe
    if L13_2 then
      L13_2 = L10_1.donate
      L13_2 = L13_2.by_id
      L14_2 = A0_2.text_params
      L14_2 = L14_2.subscribe_id
      L13_2 = L13_2[L14_2]
      L14_2 = L11_1
      L15_2 = L14_2
      L14_2 = L14_2.get_localized_price
      L16_2 = L13_2
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = TRSTR
      L15_2 = L15_2[L11_2]
      L16_2 = L14_2
      L11_2 = L15_2 .. L16_2
      L12_2 = "nx_common_gold_button"
    else
      L13_2 = A0_2.card_id
      if L13_2 then
        L13_2 = A0_2.card_id
        if L13_2 ~= 0 then
          L13_2 = L10_1.bonus_cards
          L13_2 = L13_2.by_id
          L14_2 = A0_2.card_id
          L13_2 = L13_2[L14_2]
          L14_2 = L10_1.donate
          L14_2 = L14_2.by_id
          L15_2 = L13_2.donate_id
          L14_2 = L14_2[L15_2]
          L15_2 = L11_1
          L16_2 = L15_2
          L15_2 = L15_2.get_localized_price
          L17_2 = L14_2
          L15_2 = L15_2(L16_2, L17_2)
          L11_2 = L15_2
          L12_2 = "nx_common_gold_button"
      end
      elseif L11_2 then
        L13_2 = TRSTR
        L11_2 = L13_2[L11_2]
        L12_2 = "nx_common_gold_button"
      elseif L3_2 then
        L13_2 = TRSTR
        L11_2 = L13_2.take
        L12_2 = "nx_common_gold_button"
      else
        L13_2 = A0_2.type
        if L13_2 == "invite" then
          L13_2 = TRSTR
          L11_2 = L13_2.GO_TO
          L12_2 = "nx_common_blue_button"
        else
          L13_2 = TRSTR
          L11_2 = L13_2.remove
          L12_2 = "nx_common_red_button"
        end
      end
    end
    L13_2 = L3_1.change_button_skin
    L14_2 = L9_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L9_2.caption = L11_2
    L13_2 = L3_1.setup_button_click
    L14_2 = L9_2
    L15_2 = L10_2
    L13_2(L14_2, L15_2)
  end
  L10_2 = A0_2.layout
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "second_button"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.visible = L6_2
  L10_2.enabled = true
  if L6_2 then
    function L11_2(A0_3)
      local L1_3, L2_3, L3_3
      
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_second_btn_click
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L12_2 = nil
    L13_2 = nil
    L14_2 = A0_2.text_params
    L14_2 = L14_2.second_button
    if L14_2 then
      L14_2 = TRSTR
      L15_2 = A0_2.text_params
      L15_2 = L15_2.second_button
      L12_2 = L14_2[L15_2]
      L13_2 = "nx_common_blue_button"
    else
      L14_2 = TRSTR
      L12_2 = L14_2.remove
      L13_2 = "nx_common_red_button"
    end
    L14_2 = L3_1.change_button_skin
    L15_2 = L10_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L10_2.caption = L12_2
    L14_2 = L3_1.setup_button_click
    L15_2 = L10_2
    L16_2 = L11_2
    L14_2(L15_2, L16_2)
  end
  L11_2 = A0_2.layout
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "content_text"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2 = L11_2.size
  L12_2 = A0_2.layout
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "content_text"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2 = L12_2.textSize
  L13_2 = A0_2.layout
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "content_text"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.size = L12_2
  L13_2 = L12_2.height
  L14_2 = L11_2.height
  L13_2 = L13_2 - L14_2
  if not L4_2 then
    L14_2 = L12_2.height
    L13_2 = -L14_2
  end
  L14_2 = A0_2.layout
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "life_period"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L14_2.position
  L16_2 = L15_2.top
  L16_2 = L16_2 + L13_2
  L15_2.top = L16_2
  L16_2 = A0_2.layout
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "rewards"
  L16_2 = L16_2(L17_2, L18_2)
  L16_2.visible = L3_2
  if L3_2 then
    L16_2 = L4_1.fill_loot
    L17_2 = A0_2.layout
    L18_2 = L17_2
    L17_2 = L17_2.findWidget
    L19_2 = "rewards_label"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L2_2
    L16_2(L17_2, L18_2)
  end
  if L5_2 or L3_2 then
    if not L3_2 or not L8_2 then
      L16_2 = L14_2.height
      L16_2 = L13_2 + L16_2
      L17_2 = L9_2.height
      L13_2 = L16_2 - L17_2
    end
  elseif not L8_2 then
    L16_2 = L14_2.top
    L16_2 = L13_2 + L16_2
    L17_2 = L9_2.bottom
    L13_2 = L16_2 - L17_2
  else
    L16_2 = L9_2.height
    L13_2 = L13_2 - L16_2
  end
  L14_2.position = L15_2
  L16_2 = A0_2.layout
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "main_hex"
  L16_2 = L16_2(L17_2, L18_2)
  L16_2 = L16_2.size
  L17_2 = math
  L17_2 = L17_2.max
  L18_2 = L16_2.height
  L18_2 = L18_2 + L13_2
  L19_2 = tonumber
  L20_2 = A0_2.layout
  L21_2 = L20_2
  L20_2 = L20_2.getUserString
  L22_2 = "MinHeight"
  L20_2, L21_2, L22_2 = L20_2(L21_2, L22_2)
  L19_2, L20_2, L21_2, L22_2 = L19_2(L20_2, L21_2, L22_2)
  L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
  L16_2.height = L17_2
  L17_2 = A0_2.layout
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "main_hex"
  L17_2 = L17_2(L18_2, L19_2)
  L17_2.size = L16_2
  L16_2 = A0_2.layout
  L16_2 = L16_2.height
  L17_2 = A0_2.border
  L17_2 = L17_2 * 2
  L16_2 = L16_2 + L17_2
  A0_2.height = L16_2
  L17_2 = A0_2
  L16_2 = A0_2.update_content
  L16_2(L17_2)
end

L13_1.setup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_created_at
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2 - L2_2
    return L3_2
  end
  return L1_2
end

L13_1.sort_time = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_rewards
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = next
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = 0
      if L2_2 then
        goto lbl_14
      end
    end
  end
  L2_2 = 1
  ::lbl_14::
  return L2_2
end

L13_1.sort_priority = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_remove_at
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 or L3_2
  if not L2_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 - L1_2
  L5_2 = A0_2
  L4_2 = A0_2.get_created_at
  L4_2 = L4_2(L5_2)
  if L4_2 and L4_2 ~= 0 then
    L5_2 = L1_2 - L4_2
    L6_2 = A0_2.layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "date"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["mail.time_ago_format"]
    L10_2 = L6_1.timediff_tostring
    L11_2 = L5_2
    L12_2 = true
    L10_2 = L10_2(L11_2, L12_2)
    L8_2.time = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
  else
    L5_2 = A0_2.layout
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "date"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.caption = ""
  end
  if not L2_2 or L2_2 == 0 or 0 < L3_2 then
    if L2_2 and L2_2 ~= 0 then
      L5_2 = A0_2.layout
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "life_period"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["mail.will_be_removed_after_format"]
      L9_2 = L6_1.timediff_tostring
      L10_2 = L3_2
      L11_2 = true
      L9_2 = L9_2(L10_2, L11_2)
      L7_2.time = L9_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2.caption = L6_2
    end
  else
    L5_2 = A0_2.layout
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "life_period"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["mail.will_be_removed_after_format"]
    L9_2 = L6_1.timediff_tostring
    L10_2 = 0
    L11_2 = true
    L9_2 = L9_2(L10_2, L11_2)
    L7_2.time = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
    L5_2 = true
    return L5_2
  end
end

L13_1.update_content = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.layout
  L2_2 = L2_2.position
  L3_2 = A0_2.border
  L3_2 = A1_2 + L3_2
  L2_2.top = L3_2
  L3_2 = A0_2.layout
  L3_2.position = L2_2
end

L13_1.update_position = L16_1

function L16_1(A0_2)
  local L1_2
end

L13_1.on_window_close = L16_1
return L13_1
