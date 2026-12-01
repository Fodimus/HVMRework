local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.season_battle.reward_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L5_1
L8_1 = L8_1(L9_1)
L9_1 = L5_1.get_reward_info
L8_1.get_reward_info_base = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = assert
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  A0_2._window = L3_2
  A0_2._action = "guild_bp"
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.guild_bp_perks
  L4_2 = L3_2
  L3_2 = L3_2.get_modifier
  L5_2 = A0_2.name
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.action
  if L4_2 == "add" then
    return L3_2
  else
    L4_2 = A0_2.action
    if L4_2 == "multiply" then
      L4_2 = math
      L4_2 = L4_2.floor
      L5_2 = L3_2 - 100
      L5_2 = L5_2 + 0.5
      L4_2 = L4_2(L5_2)
      L5_2 = "%"
      L4_2 = L4_2 .. L5_2
      return L4_2
    end
  end
end

L8_1.perk_format_modifier = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L8_1.get_reward_info_base
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.reward_type
    L4_2 = L1_1.reward_type
    L4_2 = L4_2.item
    if L3_2 == L4_2 then
      L3_2 = L4_1.items
      L3_2 = L3_2.by_id
      L4_2 = A0_2.reward_id
      L3_2 = L3_2[L4_2]
      L4_2 = L3_2.category
      L5_2 = L1_1.item_category_types
      L5_2 = L5_2.parts
      if L4_2 == L5_2 then
        L2_2.description = nil
      end
  end
  else
    if L2_2 then
      L3_2 = A0_2.reward_type
      L4_2 = L1_1.reward_type
      L4_2 = L4_2.relic
      if L3_2 == L4_2 then
        L3_2 = L6_1.get_relic_usage
        L4_2 = A0_2.reward_tag
        L3_2 = L3_2(L4_2)
        L4_2 = L3_2
        L5_2 = "\n"
        L6_2 = L2_2.description
        L4_2 = L4_2 .. L5_2 .. L6_2
        L2_2.description = L4_2
    end
    elseif L2_2 then
      L3_2 = A0_2.reward_type
      L4_2 = L1_1.extra_reward_type
      L4_2 = L4_2.perk
      if L3_2 == L4_2 then
        L3_2 = L2_1.instance
        L4_2 = L4_1.guild_bp_perks
        L4_2 = L4_2.by_id
        L5_2 = A0_2.reward_id
        L4_2 = L4_2[L5_2]
        L5_2 = 0
        L6_2 = A0_2.id
        if L6_2 then
          L6_2 = L3_2.model
          L6_2 = L6_2.guild_bp_perks
          L7_2 = L6_2
          L6_2 = L6_2.get
          L8_2 = L4_2.name
          L6_2 = L6_2(L7_2, L8_2)
          L5_2 = L6_2.level
          if not A1_2 then
            L5_2 = L5_2 + 1
          end
        end
        L6_2 = L8_1.perk_format_modifier
        L7_2 = L4_2
        L8_2 = L5_2
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = {}
        L8_2 = TRSTR
        L9_2 = "perks."
        L10_2 = L4_2.name
        L11_2 = ".title"
        L9_2 = L9_2 .. L10_2 .. L11_2
        L8_2 = L8_2[L9_2]
        L7_2.title = L8_2
        L7_2.color = "#4ce3fb"
        if L5_2 == 0 then
          L8_2 = TRSTR
          L9_2 = "perks."
          L10_2 = L4_2.name
          L11_2 = ".description.initial"
          L9_2 = L9_2 .. L10_2 .. L11_2
          L8_2 = L8_2[L9_2]
          if L8_2 then
            goto lbl_98
          end
        end
        L8_2 = L0_1.format
        L9_2 = {}
        L10_2 = TRSTR
        L11_2 = "perks."
        L12_2 = L4_2.name
        L13_2 = ".description"
        L11_2 = L11_2 .. L12_2 .. L13_2
        L10_2 = L10_2[L11_2]
        L9_2.modifier = L6_2
        L9_2[1] = L10_2
        L8_2 = L8_2(L9_2)
        ::lbl_98::
        L7_2.description = L8_2
        L2_2 = L7_2
      end
    end
  end
  if L2_2 then
    return L2_2
  end
  L3_2 = A0_2.reward_type
  L4_2 = L1_1.reward_type
  L4_2 = L4_2.arena_coins
  if L3_2 ~= L4_2 then
    L3_2 = A0_2.reward_type
    L4_2 = L1_1.reward_type
    L4_2 = L4_2.expedition_coins
    if L3_2 ~= L4_2 then
      L3_2 = A0_2.reward_type
      L4_2 = L1_1.reward_type
      L4_2 = L4_2.attackpoints
      if L3_2 ~= L4_2 then
        L3_2 = A0_2.reward_type
        L4_2 = L1_1.reward_type
        L4_2 = L4_2.money
        if L3_2 ~= L4_2 then
          L3_2 = A0_2.reward_type
          L4_2 = L1_1.reward_type
          L4_2 = L4_2.titans_coins
          if L3_2 ~= L4_2 then
            goto lbl_139
          end
        end
      end
    end
  end
  L3_2 = {}
  L4_2 = TRSTR
  L5_2 = L1_1.reward_type
  L5_2 = L5_2._tostring
  L6_2 = A0_2.reward_type
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2[L5_2]
  L3_2.title = L4_2
  L3_2.color = "#efd955"
  do return L3_2 end
  goto lbl_371
  ::lbl_139::
  L3_2 = A0_2.reward_type
  L4_2 = L1_1.extra_reward_type
  L4_2 = L4_2.none
  if L3_2 == L4_2 then
    L3_2 = A0_2.reward_chest
    if L3_2 ~= "" then
      L3_2 = A0_2.chest_type
      if not L3_2 then
        L3_2 = L4_1.chest_types
        L3_2 = L3_2.by_type
        L4_2 = A0_2.reward_chest
        L3_2 = L3_2[L4_2]
      end
      L4_2 = L6_1.calc_chest_stone
      L5_2 = L3_2
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = {}
        L6_2 = TRSTR
        L7_2 = "chest."
        L8_2 = A0_2.reward_chest
        L9_2 = ".name"
        L7_2 = L7_2 .. L8_2 .. L9_2
        L6_2 = L6_2[L7_2]
        L5_2.title = L6_2
        L5_2.color = "#efd955"
        L6_2 = L0_1.format
        L7_2 = {}
        L8_2 = "#{icon_stone} x ${amount}"
        L7_2.amount = L4_2
        L7_2[1] = L8_2
        L6_2 = L6_2(L7_2)
        L5_2.description = L6_2
        return L5_2
      end
      L5_2 = {}
      L6_2 = TRSTR
      L7_2 = "chest."
      L8_2 = A0_2.reward_chest
      L9_2 = ".name"
      L7_2 = L7_2 .. L8_2 .. L9_2
      L6_2 = L6_2[L7_2]
      L5_2.title = L6_2
      L5_2.color = "#efd955"
      return L5_2
  end
  else
    L3_2 = A0_2.reward_type
    L4_2 = L1_1.extra_reward_type
    L4_2 = L4_2.none
    if L3_2 == L4_2 then
      L3_2 = A0_2.reward_tag
      if L3_2 == "safe" then
        L3_2 = A0_2.personal_progress_target
        L4_2 = nil
        L5_2 = L2_1.instance
        L6_2 = L5_2.model
        L6_2 = L6_2.guild_battle_pass
        L7_2 = L6_2
        L6_2 = L6_2.get_season_def
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L7_2 = L6_2.to
          if L7_2 then
            goto lbl_209
          end
        end
        L4_2 = "---"
        goto lbl_216
        ::lbl_209::
        L7_2 = L7_1.timediff_tostring
        L8_2 = L6_2.to
        L10_2 = L5_2
        L9_2 = L5_2.server_time
        L9_2 = L9_2(L10_2)
        L8_2 = L8_2 - L9_2
        L7_2 = L7_2(L8_2)
        L4_2 = L7_2
        ::lbl_216::
        L7_2 = {}
        L8_2 = TRSTR
        L8_2 = L8_2["season_battle.battle_pass_safe"]
        L7_2.title = L8_2
        L7_2.color = "#efd955"
        L8_2 = L0_1.format
        L9_2 = {}
        L10_2 = TRSTR
        L10_2 = L10_2["guild_bp.battle_pass_safe.description"]
        L11_2 = L3_1.int_to_string
        L12_2 = L3_2
        L11_2 = L11_2(L12_2)
        L9_2.progress_count = L11_2
        L11_2 = L4_1.guild_bp_settings
        L11_2 = L11_2.safe_personal_coef
        L9_2.stone_count = L11_2
        L9_2.timer = L4_2
        L9_2[1] = L10_2
        L8_2 = L8_2(L9_2)
        L7_2.description = L8_2
        return L7_2
    end
    else
      L3_2 = A0_2.reward_type
      L4_2 = L1_1.extra_reward_type
      L4_2 = L4_2.red_envelope
      if L3_2 == L4_2 then
        L3_2 = {}
        L4_2 = TRSTR
        L4_2 = L4_2["red_envelope.info_reward_title"]
        L3_2.title = L4_2
        L3_2.color = "#efd955"
        L4_2 = TRSTR
        L5_2 = "red_envelope.info_reward_"
        L6_2 = A0_2.reward_tag
        L5_2 = L5_2 .. L6_2
        L4_2 = L4_2[L5_2]
        L5_2 = [[


]]
        L6_2 = L6_1.get_red_envelope_info_reward_text
        L7_2 = L1_1.red_envelope_type
        L8_2 = A0_2.reward_tag
        L7_2 = L7_2[L8_2]
        L8_2 = A0_2.reward_id
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = "\n"
        L8_2 = L6_1.get_red_envelope_info_all_reward_text
        L9_2 = A0_2.reward_id
        L8_2 = L8_2(L9_2)
        L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
        L3_2.description = L4_2
        return L3_2
      else
        L3_2 = A0_2.reward_type
        L4_2 = L1_1.reward_type
        L4_2 = L4_2.gems
        if L3_2 == L4_2 then
          L3_2 = {}
          L4_2 = TRSTR
          L4_2 = L4_2.gems
          L3_2.title = L4_2
          L3_2.color = "#efd955"
          return L3_2
        else
          L3_2 = A0_2.reward_type
          L4_2 = L1_1.reward_type
          L4_2 = L4_2.skin_rnd
          if L3_2 == L4_2 then
            L3_2 = {}
            L4_2 = TRSTR
            L4_2 = L4_2.skin_rnd
            L3_2.title = L4_2
            L3_2.color = "#efd955"
            L4_2 = TRSTR
            L4_2 = L4_2["skin_rnd.popup.descr"]
            L3_2.description = L4_2
            L4_2 = A0_2.reward_id
            L3_2.skins_rnd = L4_2
            return L3_2
          else
            L3_2 = A0_2.reward_type
            L4_2 = L1_1.extra_reward_type
            L4_2 = L4_2.legend_soul_stone_rnd
            if L3_2 == L4_2 then
              L3_2 = {}
              L4_2 = TRSTR
              L4_2 = L4_2["collection.reward_legend_soul_stone"]
              L3_2.title = L4_2
              L4_2 = L6_1.get_legend_hero_color
              L4_2 = L4_2()
              L3_2.color = L4_2
              L4_2 = L0_1.format
              L5_2 = {}
              L6_2 = "#{icon_legend_stone} x ${amount}"
              L7_2 = A0_2.reward_amount
              L8_2 = A0_2.reward_variants
              if not L8_2 then
                L8_2 = 1
              end
              L7_2 = L7_2 * L8_2
              L5_2.amount = L7_2
              L5_2[1] = L6_2
              L4_2 = L4_2(L5_2)
              L3_2.description = L4_2
              return L3_2
            else
              L3_2 = A0_2.reward_type
              L4_2 = L1_1.reward_type
              L4_2 = L4_2.relic_rnd
              if L3_2 == L4_2 then
                L3_2 = {}
                L4_2 = TRSTR
                L4_2 = L4_2.relic_rnd
                L3_2.title = L4_2
                L3_2.color = "#efd955"
                L4_2 = TRSTR
                L4_2 = L4_2["relic_rnd.popup.descr"]
                L3_2.description = L4_2
                L4_2 = A0_2.reward_id
                L3_2.relics_rnd = L4_2
                return L3_2
              else
                L3_2 = A0_2.reward_type
                L4_2 = L1_1.extra_reward_type
                L4_2 = L4_2.titan_fragment_rnd
                if L3_2 == L4_2 then
                  L3_2 = tonumber
                  L4_2 = A0_2.reward_tag
                  L3_2 = L3_2(L4_2)
                  if not L3_2 then
                    L3_2 = 1
                  end
                  L4_2 = L6_1.quality_to_color
                  L5_2 = L3_2
                  L4_2 = L4_2(L5_2)
                  L5_2 = L6_1.quality_to_name
                  L6_2 = L3_2
                  L5_2 = L5_2(L6_2)
                  L6_2 = "#ffffff"
                  L4_2 = L4_2 .. L5_2 .. L6_2
                  L5_2 = L0_1.format
                  L6_2 = {}
                  L7_2 = TRSTR
                  L7_2 = L7_2.titan_fragment_descr_format
                  L6_2.quality = L4_2
                  L6_2[1] = L7_2
                  L5_2 = L5_2(L6_2)
                  L6_2 = {}
                  L6_2.title = L5_2
                  L6_2.color = "#efd955"
                  return L6_2
                end
              end
            end
          end
        end
      end
    end
  end
  ::lbl_371::
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.check_personal_progress
  L5_2 = A0_2.def
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.model
  L5_2 = L4_2
  L4_2 = L4_2.check_guild_progress
  L6_2 = A0_2.def
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = "#ffffff"
  if not L3_2 then
    L6_2 = L5_2
    L7_2 = TRSTR
    L7_2 = L7_2.icon_personal_progress
    L8_2 = L3_1.int_to_string
    L9_2 = A0_2.def
    L9_2 = L9_2.personal_progress_target
    L9_2 = L9_2 - A1_2
    L8_2 = L8_2(L9_2)
    L9_2 = "#f2db22"
    L5_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
    if not L4_2 then
      L6_2 = L5_2
      L7_2 = "#ffffff, #f2db22"
      L5_2 = L6_2 .. L7_2
    end
  end
  if not L4_2 then
    L6_2 = L5_2
    L7_2 = "#ffffff"
    L8_2 = TRSTR
    L8_2 = L8_2.icon_guild_progress
    L9_2 = L3_1.int_to_string
    L10_2 = A0_2.def
    L10_2 = L10_2.guild_progress_target
    L10_2 = L10_2 - A2_2
    L9_2 = L9_2(L10_2)
    L10_2 = "#f2db22"
    L5_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2
  end
  return L5_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  if not A3_2 then
    L4_2 = {}
    A3_2 = L4_2
  end
  L4_2 = L9_1
  L5_2 = A2_2.def
  L6_2 = A3_2.is_taken
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = A3_2.show_status
  if L5_2 then
    L5_2 = L2_1.instance
    L6_2 = A0_2._window
    L7_2 = L6_2
    L6_2 = L6_2.get_personal_progress
    L6_2 = L6_2(L7_2)
    L7_2 = A0_2._window
    L8_2 = L7_2
    L7_2 = L7_2.get_guild_progress
    L7_2 = L7_2(L8_2)
    L8_2 = A2_2.model
    L9_2 = L8_2
    L8_2 = L8_2.can_take
    L10_2 = L5_2
    L11_2 = A2_2.def
    L12_2 = L6_2
    L13_2 = L7_2
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L10_2 = A3_2.is_taken
    if L10_2 then
      L10_2 = "#0fe7ff"
      L11_2 = TRSTR
      L11_2 = L11_2["season_reward.taken"]
      L10_2 = L10_2 .. L11_2
      L4_2.status = L10_2
    elseif not L8_2 then
      L10_2 = A2_2.model
      L11_2 = L10_2
      L10_2 = L10_2.check_personal_progress
      L12_2 = A2_2.def
      L13_2 = L6_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = A2_2.model
      L12_2 = L11_2
      L11_2 = L11_2.check_guild_progress
      L13_2 = A2_2.def
      L14_2 = L7_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L9_2 == "need progress" then
        L12_2 = L10_1
        L13_2 = A2_2
        L14_2 = L6_2
        L15_2 = L7_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L13_2 = "#0fe7ff"
        L14_2 = L0_1.format
        L15_2 = {}
        L16_2 = TRSTR
        L16_2 = L16_2["season_reward.need_progress"]
        L15_2.progress_amount = L12_2
        L15_2[1] = L16_2
        L14_2 = L14_2(L15_2)
        L13_2 = L13_2 .. L14_2
        L4_2.status = L13_2
      elseif L9_2 == "need pass" then
        if L10_2 and L11_2 then
          L12_2 = "#f2db22"
          L13_2 = L0_1.format
          L14_2 = {}
          L15_2 = TRSTR
          L15_2 = L15_2["season_reward.need_pass"]
          L16_2 = TRSTR
          L17_2 = "season_battle."
          L18_2 = A2_2.pass_def
          L18_2 = L18_2.level
          L17_2 = L17_2 .. L18_2
          L16_2 = L16_2[L17_2]
          L14_2.pass = L16_2
          L14_2[1] = L15_2
          L13_2 = L13_2(L14_2)
          L12_2 = L12_2 .. L13_2
          L4_2.status = L12_2
        else
          L12_2 = L10_1
          L13_2 = A2_2
          L14_2 = L6_2
          L15_2 = L7_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L13_2 = "#f2db22"
          L14_2 = L0_1.format
          L15_2 = {}
          L16_2 = TRSTR
          L16_2 = L16_2["season_reward.need_pass_and_progress"]
          L15_2.progress_amount = L12_2
          L17_2 = TRSTR
          L18_2 = "season_battle."
          L19_2 = A2_2.pass_def
          L19_2 = L19_2.level
          L18_2 = L18_2 .. L19_2
          L17_2 = L17_2[L18_2]
          L15_2.pass = L17_2
          L15_2[1] = L16_2
          L14_2 = L14_2(L15_2)
          L13_2 = L13_2 .. L14_2
          L4_2.status = L13_2
        end
      end
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.update_info
  L7_2 = L4_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.show_on_widget
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
end

L8_1.show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L8_1.close = L11_1
return L8_1
