field({
  name = "id",
  type = "integer",
  iskey = true,
  validate = "list_index"
})
field({name = "category", type = "string"})
field({
  name = "reward_amount",
  type = "number"
})
field({
  name = "progress_target",
  type = "number"
})
field({name = "level_from", type = "number"})
field({name = "level_to", type = "number"})
