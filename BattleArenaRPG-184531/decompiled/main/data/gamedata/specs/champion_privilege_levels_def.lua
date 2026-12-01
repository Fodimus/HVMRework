field({
  name = "level",
  type = "integer",
  iskey = true
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  optional = true
})
field({name = "arena_keys", type = "number"})
field({
  name = "market_refresh",
  type = "number"
})
field({
  name = "arena_schield",
  type = "number"
})
field({
  name = "arena_refresh",
  type = "number"
})
field({
  name = "spaceport_refresh",
  type = "number"
})
field({
  name = "relic_refresh",
  type = "number"
})
field({
  name = "arena_chest",
  type = "number"
})
