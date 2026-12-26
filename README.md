Add your fflag offsets with ```_G.flag_offsets = "someflagoffsets"```, specifically a format provided in json.
```lua
_G.flag_offsets = "fflags.json"
loadstring(game:HttpGet("https://raw.githubusercontent.com/water5202/MFlag/refs/heads/main/MFlag.luau"))()
```
# How to use
```lua
luavm_setfflag("DFFlagDebugDisplayFPS", true)
luavm_getfflag("DFFlagDebugDisplayFPS") --> returns true
```
You must include the prefix by default (auto detect).
# What format for my offsets
The json format you should use in your dump<br>
```json
{
  "FFlagOffsets": {
    "FFlags": {
      "DebugDisplayFPS": 141471274
    }
  }
}
```
