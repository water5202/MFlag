local base = getbase()
local offsets = httpget(_G.flag_offsets) --> specifically .json
local offsets_table = {}

local decoded = game:GetService("HttpService"):JSONDecode(offsets)
for k,v in decoded.FFlagOffsets.FFlags do
    offsets_table[k] = string.format("0x%x", v)
end

local prefixes = {"FFlag", "DFFlag", "SFFlag", "FInt", "DFInt", "SFInt", "FString", "DFString", "SFString", "FLog", "DFLog", "SFLog"}
local function strip_name(FVariable: string)
    local stripped = FVariable
    for _, prefix in prefixes do
        local name, count = string.gsub(FVariable, "^"..prefix, "", 1)
        if count > 0 then
            stripped = name
        end
    end
    return stripped
end

local function luavm_setfflag(FVariable: string, Value: number | string | boolean)
    if not FVariable then return end
    local stripped = strip_name(FVariable)
    if not offsets_table[stripped] then return end
    if string.find(FVariable, "Int") and type(Value) == "number" then
        memory_write("int", base + offsets_table[stripped], Value)
    elseif string.find(FVariable, "String") and type(Value) == "string" then
        memory_write("string", base + offsets_table[stripped], Value)
    elseif string.find(FVariable, "Flag") and type(Value) == "boolean" then
        memory_write("byte", base + offsets_table[stripped], Value and 1 or 0)
    elseif string.find(FVariable, "Log") and type(Value) == "number" then
        memory_write("byte", base + offsets_table[stripped], Value)
    end
end

local function luavm_getfflag(FVariable: string)
    if not FVariable then return end
    local stripped = strip_name(FVariable)
    if not offsets_table[stripped] then return end
    if string.find(FVariable, "Int") then -- dword
        return memory_read("int", base + offsets_table[stripped])
    elseif string.find(FVariable, "String") then -- utf8
        return memory_read("string", base + offsets_table[stripped])
    elseif string.find(FVariable, "Flag") then -- byte
        return memory_read("byte", base + offsets_table[stripped]) == 1
    elseif string.find(FVariable, "Log") then -- byte
        return memory_read("byte", base + offsets_table[stripped])
    end
end

_G.flag_offsets = nil
_G.luavm_getfflag = luavm_getfflag
_G.luavm_setfflag = luavm_setfflag