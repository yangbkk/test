-- This file was protected using Luraph Obfuscator v14.9 [https://lura.ph/]

local HttpService = game:GetService("HttpService")
local tbl, tbl2, fn, tbl3, fn2

do
    local Players = game:GetService("Players")
    local v = getgenv
    local genv = v and getgenv() or _G
    local duckyConfig = genv.DuckyConfig
    local duckyConfig2 = duckyConfig or {}
    genv.DuckyConfig = duckyConfig2
    local duckyConfig3 = genv.DuckyConfig

    for k, v2 in pairs({
        PC_NAME = "PC-1",
        discord_id = "",
        API_BASE = "https://auth.ducky.host/api",
        API_KEY = "RWuSJweCxK0XNgT2MLfvOEbHnPIrhDVspA6tQU1m",
        UPDATE_INTERVAL = 10,
    }) do
        if duckyConfig3[k] == nil then
            duckyConfig3[k] = v2
        end
    end

    tbl = {}
    tbl.API_BASE = duckyConfig3.API_BASE
    tbl.API_KEY = duckyConfig3.API_KEY
    tbl.DISCORD_ID = duckyConfig3.discord_id
    tbl.PC_NAME = duckyConfig3.PC_NAME
    tbl.UPDATE_INTERVAL = duckyConfig3.UPDATE_INTERVAL
    local v2 = request
    local request_ = v2 or http_request

    if not request_ then
        local v3 = syn
        request_ = v3 and syn.request
    end

    if not request_ then
        local v3 = fluxus
        request_ = v3 and fluxus.request
    end

    tbl.findPath = function(arg, arg2)
        local v3 = nil
        local v4 = arg
        local v5 = next

        while true do
            local v6, v7 = v5(arg2, v3)
            if v6 == nil then
                break
            end
            v3 = v6
            local v8 = v4 and v4:FindFirstChild(v7)
            v4 = v8
            if not v8 then
                return nil
            end
        end

        return v4
    end

    tbl.safeRequire = function(arg, arg2)
        if not arg then
            return nil
        end
        local ok, result = pcall(require, arg)
        if ok and result ~= nil and (not arg2 or type(result) == arg2) then
            return result
        end
        return nil
    end

    tbl.requirePath = function(arg, arg2, arg3)
        return tbl.safeRequire(tbl.findPath(arg, arg2), arg3)
    end

    local tbl4 = {}

    tbl.findLoadedModule = function(arg)
        local v3 = nil
        local v4 = tbl4[arg]
        if v4 then
            return v4
        end

        if type(getloadedmodules) ~= "function" then
            return nil
        end
        local ok, result = pcall(getloadedmodules)
        if not ok or type(result) ~= "table" then
            return nil
        end
        local v5 = next

        while true do
            local v6, v7 = v5(result, v3)
            if v6 == nil then
                break
            end
            v3 = v6
            if v7.Name == arg then
                tbl4[arg] = v7
                return v7
            end
        end

        return nil
    end

    tbl.valueOf = function(arg)
        if not arg then
            return nil
        end

        local ok, result = pcall(function()
            return arg.Value
        end)

        if not ok then
            return nil
        end
        return result
    end

    local function fn3(arg, arg2, ...)
        local v3 = table.pack(...)
        local flag = false
        local flag2 = false
        local v4 = nil

        task.spawn(function()
            local ok, result = pcall(arg2, table.unpack(v3, 1, v3.n))
            flag2 = ok
            v4 = result
            flag = true
        end)

        local n = 0

        while not flag and n < arg do
            n = n + task.wait(0.25)
        end

        return flag, flag2, v4
    end

    local flag = true
    local n = 0

    local function fn4(arg)
        n = n + 1

        if flag or n % 6 == 0 then
            warn(("%s (fail #%d)"):format(arg, n))
            flag = false
        end
    end

    local function fn5()
        if not flag then
            print("[DUCKY.HOST] Sync recovered")
        end

        flag = true
        n = 0
    end

    tbl.send = function(arg, arg2)
        if not request_ then
            fn4("[DUCKY.HOST] no http request function available (request/http_request/syn.request/fluxus.request)")
            return nil
        end
        local ok, result = pcall(HttpService.JSONEncode, HttpService, arg2)
        if not ok then
            fn4("[DUCKY.HOST] failed to encode " .. arg .. " payload: " .. tostring(result))
            return nil
        end

        local v3, v4, v5 = fn3(20, request_, {
            Url = tbl.API_BASE .. arg,
            Method = "PUT",
            Headers = {
                ["Content-Type"] = "application/json",
                ["x-api-key"] = tbl.API_KEY,
            },
            Body = result,
        })

        if not v3 then
            fn4("[DUCKY.HOST] request to " .. arg .. " timed out after 20s")
            return nil
        end

        if not v4 then
            fn4("[DUCKY.HOST] request to " .. arg .. " failed: " .. tostring(v5))
            return nil
        end

        if v5 and v5.StatusCode and v5.StatusCode >= 400 then
            fn4(("[DUCKY.HOST] %s returned %s: %s"):format(arg, tostring(v5.StatusCode), tostring(v5.Body)))
            return nil
        end
        fn5()
        if not v5 or type(v5.Body) ~= "string" or v5.Body == "" then
            return nil
        end
        local ok2, result2 = pcall(HttpService.JSONDecode, HttpService, v5.Body)
        local v6 = ok2 and result2 or nil
        return v6
    end

    tbl.waitForPlayer = function()
        repeat
            task.wait(10)
        until game:IsLoaded()

        local localPlayer = Players.LocalPlayer

        while not localPlayer do
            Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
            localPlayer = Players.LocalPlayer
        end

        return localPlayer
    end

    local function fn6(arg, arg2)
        local v3, v4, v5 = fn3(30, arg, arg2)
        if not v3 then
            return false, "collect timed out after 30s"
        end
        return v4, v5
    end

    tbl.run = function(placeId, arg, arg2)
        local v3 = tbl.waitForPlayer()
        local str = arg2 or "PlaceId " .. tostring(placeId)
        print("[DUCKY.HOST] Loaded for " .. str)
        local flag2 = true
        local n2 = 0

        while true do
            local v4, v5 = fn6(arg, v3)

            if v4 and type(v5) == "table" then
                if not flag2 then
                    print("[DUCKY.HOST] " .. str .. " collect recovered")
                end

                flag2 = true
                n2 = 0
                v5.placeId = placeId
                v5.discordId = tbl.DISCORD_ID
                v5.pcName = tbl.PC_NAME
                v5.username = v3.Name
                v5.userid = v3.UserId
                v5.displayName = v3.DisplayName
                tbl.send("/update", v5)
            else
                local n3 = n2 + 1
                n2 = n3

                if flag2 or n3 % 6 == 0 then
                    warn(("[DUCKY.HOST] %s collect failed (fail #%d): %s"):format(str, n3, tostring(v5)))
                end

                flag2 = false
            end

            task.wait(tbl.UPDATE_INTERVAL + math.random(0, 5))
        end
    end

    tbl2 = {
        [97598239454123] = true,
        [73504898027860] = true,
        [77085202503540] = true,
        [107289568786498] = true,
        [112469282445074] = true,
        [126987765280963] = true,
        [129343810645058] = true,
        [133438856880402] = true,
        [137395689498699] = true,
    }

    local function fn7(arg, ...)
        local v3 = arg

        for i, v4 in ipairs({...}) do
            if v3 == nil then
                return nil, v4
            end
            local v5 = v3:WaitForChild(v4, 15)
            v3 = v5
            if v5 == nil then
                return nil, v4
            end
        end

        return v3
    end

    local module = nil

    local function fn8(arg)
        if module then
            return module
        end

        pcall(function()
            local playerScripts = fn7(arg, "PlayerScripts", "Controllers", "GardenSyncController")
            if not playerScripts then
                return
            end
            module = require(playerScripts)
        end)

        return module
    end

    local function fn9(arg)
        local tbl5 = {}
        local v3 = fn8(arg)
        if not v3 then
            return tbl5, false
        end

        local ok, result = pcall(function()
            return v3:GetGarden(arg.UserId)
        end)

        if not ok or type(result) ~= "table" then
            return tbl5, false
        end

        for k, v4 in pairs(result) do
            local v5 = v4

            local ok2, result2 = pcall(function()
                return v3:GetPlant(arg.UserId, k)
            end)

            if ok2 and type(result2) == "table" then
                v5 = result2
            end

            if type(v5) == "table" then
                local plantName = v5.PlantName
                local seedName = plantName or v5.SeedName or v5.Name or v5.Seed or "Unknown"
                local mutation = v5.Mutation
                local mutationType = mutation or v5.MutationType or ""
                table.insert(tbl5, {fruitId = tostring(k), name = seedName, mutation = mutationType})
            end
        end

        return tbl5, true
    end

    local gardens = workspace:FindFirstChild("Gardens")

    local function fn10(arg, arg2)
        for i, v3 in ipairs(arg2) do
            local attribute = arg:GetAttribute(v3)
            if attribute ~= nil then
                return attribute
            end
        end

        return nil
    end

    local function fn11(arg)
        local v3 = fn10(arg, {"Id", "ID", "FruitId", "UUID"})
        if v3 ~= nil and tostring(v3) ~= "" then
            return tostring(v3)
        end
        return nil
    end

    local function fn12(arg)
        return fn10(arg, {"FruitName", "Fruit"})
    end

    local function fn13(arg)
        return tonumber(fn10(arg, {"Weight", "WeightKg", "Kg"}))
    end

    local function fn14(arg)
        local v3 = fn10(arg, {"Mutation", "Mutate"})
        local str = v3 or ""
        return str
    end

    local function fn15(arg)
        if typeof(arg) ~= "Instance" or arg.Parent == nil then
            return false
        end

        if gardens and arg:IsDescendantOf(gardens) then
            return false
        end
        local flag2 = fn11(arg) ~= nil and type(fn12(arg)) == "string" and fn13(arg) ~= nil
        return flag2
    end

    local function fn16(arg)
        local tbl5 = {}

        return tbl5, pcall(function()
            local tbl6 = {}
            local character = arg.Character

            if character then
                local tool = character:FindFirstChildOfClass("Tool")

                if tool then
                    table.insert(tbl6, tool)
                end
            end

            local backpack = arg:FindFirstChild("Backpack")

            if backpack then
                for i, child in ipairs(backpack:GetChildren()) do
                    table.insert(tbl6, child)
                end
            end

            local tbl7 = {}

            for i, v3 in ipairs(tbl6) do
                if fn15(v3) then
                    local v4 = fn11(v3)
                    local v5 = tbl7[v4]

                    if not v5 or v3:IsA("Tool") and not v5:IsA("Tool") then
                        tbl7[v4] = v3
                    end
                end
            end

            for k, v3 in pairs(tbl7) do
                local insert = table.insert
                local tbl8 = {id = k, name = tostring(fn12(v3))}
                local v4 = fn13(v3)
                local weight = v4 or 0
                tbl8.weight = weight
                tbl8.mutation = fn14(v3)
                insert(tbl5, tbl8)
            end
        end)
    end

    local v3 = nil
    local flag2 = false
    local v4 = nil
    local v5 = nil
    local data = nil

    local function fn17()
        if flag2 then
            return
        end
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        v4 = tbl.requirePath(ReplicatedStorage, {"SharedData", "PetData"}, "table")
        v5 = tbl.requirePath(ReplicatedStorage, {"SharedModules", "SeedData"}, "table")
        local v6 = tbl.requirePath(ReplicatedStorage, {"SharedModules", "GearShopData"}, "table")

        if v6 and type(v6.Data) == "table" then
            data = v6.Data
        end

        local v7 = v4
        local v8 = v7 or v5 or data
        local flag3 = v8 ~= nil
        flag2 = flag3
    end

    local function fn18()
        if v3 then
            return v3
        end
        fn17()
        local tbl5 = {}

        if v4 then
            for k, v6 in pairs(v4) do
                if type(v6) == "table" and type(v6.Rarity) == "string" then
                    tbl5[k] = v6.Rarity
                end
            end
        end

        if v5 then
            for i, v6 in ipairs(v5) do
                if type(v6) == "table" and type(v6.SeedName) == "string" and type(v6.Rarity) == "string" then
                    tbl5[v6.SeedName] = v6.Rarity
                end
            end
        end

        if data then
            for i, v6 in ipairs(data) do
                if type(v6) == "table" and type(v6.ItemName) == "string" and type(v6.Rarity) == "string" then
                    tbl5[v6.ItemName] = v6.Rarity
                end
            end
        end

        v3 = tbl5
        return tbl5
    end

    local n2 = 0

    local function fn19()
        n2 = n2 + 1
        if n2 % 30 ~= 1 then
            return nil
        end
        local v6 = fn18()
        if next(v6) ~= nil then
            return v6
        end
        v3 = nil
        n2 = 0
        return nil
    end

    local function fn20(arg)
        local tbl5 = {}

        for i, child in ipairs(arg:GetChildren()) do
            table.insert(tbl5, child.Name)
        end

        local str = #tbl5 > 0 and table.concat(tbl5, ", ") or "(ว่าง)"
        return str
    end

    local tbl5 = {"Sheckles", "Leaves"}

    local function fn21(arg)
        for i, v6 in ipairs(tbl5) do
            local v7 = arg:FindFirstChild(v6)
            if v7 and type(v7.Value) == "number" then
                return v7
            end
        end

        for i, child in ipairs(arg:GetChildren()) do
            if child:IsA("ValueBase") and type(child.Value) == "number" then
                return child
            end
        end

        return nil
    end

    local tbl6 = nil

    local function fn22()
        if tbl6 then
            return tbl6
        end
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local sharedModules = fn7(ReplicatedStorage, "SharedModules", "Networking")
        local sharedData = fn7(ReplicatedStorage, "SharedData", "PetData")
        if not sharedModules or not sharedData then
            return nil
        end
        local v6 = tbl.safeRequire(sharedModules, "table")
        local v7 = tbl.safeRequire(sharedData, "table")
        if not v6 or not v7 then
            return nil
        end
        tbl6 = {networking = v6, petData = v7}
        return tbl6
    end

    local function fn23()
        local tbl7 = {}
        local v6 = fn22()
        if not v6 then
            return tbl7, false
        end

        local ok, result = pcall(function()
            return v6.networking.Pets.GetEquippedPets:Fire()
        end)

        if not ok or type(result) ~= "table" then
            return tbl7, false
        end
        local petData = v6.petData

        for k, v7 in result do
            if type(v7) == "table" and type(v7.Id) == "string" then
                local name = v7.Name
                local ok2, result2 = pcall(petData.GetDisplayName, name, v7.Size)
                local v8 = result2

                if not ok2 or result2 == nil or result2 == "" then
                    local str = name or "Unknown"
                    v8 = str
                end

                local str = tostring(v8)
                local str2 = str

                if v7.Type == "Rainbow" then
                    str2 = str .. " (Rainbow)"
                end

                local v9 = tbl7[str2]
                local n3 = v9 or 0
                tbl7[str2] = n3 + 1
            end
        end

        return tbl7, true
    end

    fn = function(arg)
        local backpack = arg:WaitForChild("Backpack", 15)

        if not backpack then
            error("ไม่เจอ Backpack ใน 15 วิ (PlaceId " .. tostring(game.PlaceId) .. ")")
        end

        local leaderstats = arg:WaitForChild("leaderstats", 15)

        if not leaderstats then
            error("ไม่เจอ leaderstats ใน 15 วิ — เกมนี้น่าจะเป็นมินิเกมคนละระบบกับ Garden หลัก (PlaceId " .. tostring(game.PlaceId) .. ") ที่มีใน player: " .. fn20(arg))
        end

        local v6 = fn21(leaderstats)

        if not v6 then
            error("ไม่เจอสกุลเงินใน leaderstats เลย (PlaceId " .. tostring(game.PlaceId) .. ") leaderstats ที่มีจริง: " .. fn20(leaderstats))
        end

        local tbl7 = {}
        local tbl8 = {}
        local tbl9 = {}

        for i, child in ipairs(backpack:GetChildren()) do
            local attribute = child:GetAttribute("MainCategory")

            if attribute == "Seed" then
                tbl7[child.Name] = child:GetAttribute("Count")
            elseif attribute == "Gear" then
                tbl8[child.Name] = child:GetAttribute("Count")
            end

            if child:GetAttribute("Pet") then
                local name = child.Name
                local v7 = tbl9[child.Name]
                local n3 = v7 or 0
                tbl9[name] = n3 + 1
            end
        end

        local v7, v8 = fn9(arg)
        local ok, result, result2 = pcall(fn23)
        local tbl10 = result
        local flag3 = result2

        if not ok then
            tbl10 = {}
            flag3 = false
        end

        local v9, v10 = fn16(arg)

        return {
            sheckles = v6.Value,
            currencyName = v6.Name,
            seeds = tbl7,
            gear = tbl8,
            pets = tbl9,
            plants = v7,
            plantsOk = v8,
            equippedPets = tbl10,
            equippedOk = flag3,
            crops = v9,
            cropsOk = v10,
            itemRarity = fn19(),
        }
    end

    tbl3 = {
        [2753915549] = true,
        [4442272183] = true,
        [79091703265657] = true,
        [7449423635] = true,
        [100117331123089] = true,
    }

    local tbl7 = {
        ["Death Step"] = "BuyDeathStep",
        ["Sharkman Karate"] = "BuySharkmanKarate",
        ["Electric Claw"] = "BuyElectricClaw",
        ["Dragon Talon"] = "BuyDragonTalon",
        Godhuman = "BuyGodhuman",
        ["Super human"] = "BuySuperhuman",
        ["Sanguine Art"] = "BuySanguineArt",
    }

    local function fn24()
        local placeId = game.PlaceId
        if placeId == 2753915549 then
            return 1
        end

        if placeId == 4442272183 or placeId == 79091703265657 then
            return 2
        end

        if placeId ~= 7449423635 and placeId ~= 100117331123089 then
            return 0
        end
        return 3
    end

    local tbl8 = {
        [0] = "Common",
        [1] = "Uncommon",
        [2] = "Rare",
        [3] = "Legendary",
        [4] = "Mythical",
    }

    local v6 = nil

    local function fn25()
        if v6 and v6.Parent then
            return v6
        end
        v6 = tbl.findPath(game:GetService("ReplicatedStorage"), {"Remotes", "CommF_"})
        return v6
    end

    local function fn26(...)
        local v7 = fn25()
        if not v7 then
            return false, nil
        end
        return pcall(v7.InvokeServer, v7, ...)
    end

    local function fn27()
        local getInventoryWeapons, v7 = fn26("getInventoryWeapons")
        if getInventoryWeapons and type(v7) == "table" then
            return v7
        end
        return {}
    end

    local function fn28(arg)
        if type(arg) ~= "table" then
            return nil
        end
        local rarity = arg.Rarity
        if type(rarity) == "number" then
            return tbl8[rarity]
        end

        if type(rarity) == "string" and rarity ~= "" then
            return rarity
        end
        return nil
    end

    local function fn29(arg)
        local tbl9 = {}
        local backpack = arg:FindFirstChild("Backpack")

        if backpack then
            local v7 = next
            local children, v8 = backpack:GetChildren()

            for k, v9 in v7, children, v8 do
                local level = v9:FindFirstChild("Level")

                if level then
                    local name = v9.Name
                    local num = tonumber(level.Value)
                    local n3 = num or 0
                    tbl9[name] = n3
                end
            end
        end

        local character = arg.Character

        if character then
            local v7 = next
            local children, v8 = character:GetChildren()

            for k, v9 in v7, children, v8 do
                local ok, result = pcall(function()
                    return v9:IsA("Tool")
                end)

                if ok and result then
                    local level = v9:FindFirstChild("Level")

                    if level then
                        local name = v9.Name
                        local num = tonumber(level.Value)
                        local n3 = num or 0
                        tbl9[name] = n3
                    end
                end
            end
        end

        return tbl9
    end

    local function fn30(arg)
        local ok, result = pcall(function()
            return arg.Data.Level.Value
        end)

        local n3 = ok and result or 0
        return n3
    end

    local v7 = nil
    local flag3 = false

    local function fn31(arg)
        if not flag3 then
            flag3 = true

            local ok, result = pcall(function()
                return game:GetService("ReplicatedStorage").Modules.Asset.GetFruitName
            end)

            if ok and result then
                local ok2, result2 = pcall(require, result)

                if ok2 and type(result2) == "function" then
                    v7 = result2
                end
            end
        end

        if v7 then
            local ok, result = pcall(v7, arg, true)
            if ok and type(result) == "string" and result ~= "" then
                return result
            end
        end

        local ok, result = pcall(function()
            return string.split(arg, "-")[2]
        end)

        if ok and result then
            return result
        end
        return nil
    end

    local function fn32(arg)
        local ok, result = pcall(function()
            return arg.Data.DevilFruit.Value
        end)

        if not ok or type(result) ~= "string" or result == "" then
            return "None"
        end
        local v8 = fn31(result)
        local str = v8 or "None"
        return str
    end

    local function fn33(arg)
        if type(arg) ~= "string" then
            return nil, nil
        end
        local match, v8 = arg:match("^(.-)%s*%((.+)%)%s*$")
        local v9 = match

        if match == "" then
            v9 = nil
        end

        return v9, v8
    end

    local function fn34(arg, arg2)
        if type(arg2) ~= "string" or arg2 == "" then
            return false
        end

        if arg[arg2] then
            return true
        end
        local v8, v9 = fn33(arg2)
        if v8 and arg[v8] then
            return true
        end

        if v9 and arg[v9] then
            return true
        end
        return false
    end

    local function fn35(arg)
        local n3 = 0

        pcall(function()
            if arg.Data.DevilFruit.Value == "" then
                return
            end

            if arg:FindFirstChild("Backpack") then
                for k, child in pairs(arg.Backpack:GetChildren()) do
                    if child.ToolTip == "Blox Fruit" and child:FindFirstChild("Level") then
                        n3 = child.Level.Value
                        return
                    end
                end
            end

            if arg.Character and arg.Character:FindFirstChildOfClass("Tool") then
                local tool = arg.Character:FindFirstChildOfClass("Tool")

                if tool.ToolTip == "Blox Fruit" and tool:FindFirstChild("Level") then
                    n3 = tool.Level.Value
                end
            end
        end)

        return n3
    end

    local flag4 = false
    local v8 = nil

    local function fn36()
        if v8 then
            return v8, true
        end
        local tbl9 = {}
        local flag5 = false

        pcall(function()
            local v9 = fn25()

            if not flag4 then
                if not v9:InvokeServer("AwakeningChanger", "Check") then
                    return
                end
                flag4 = true
            end

            flag5 = true
            local n3 = 0
            local response = v9:InvokeServer("getAwakenedAbilities")

            for k, v10 in pairs(response) do
                n3 = n3 + 1

                if v10.Key and v10.Awakened then
                    table.insert(tbl9, v10.Key)
                end
            end

            if #tbl9 == n3 and n3 ~= 0 then
                tbl9 = {"Awakened"}
                v8 = tbl9
            end
        end)

        return tbl9, flag5
    end

    local tbl9 = {}

    local function fn37()
        local tbl10 = {}
        local flag5 = false

        pcall(function()
            local v9 = fn25()

            for k, v10 in pairs(tbl7) do
                if tbl9[k] then
                    flag5 = true
                    table.insert(tbl10, k)
                else
                    local ok, result = pcall(function()
                        return v9:InvokeServer(v10, true)
                    end)

                    if ok then
                        flag5 = true

                        if tonumber(result) == 1 then
                            tbl9[k] = true
                            table.insert(tbl10, k)
                        end
                    end
                end
            end
        end)

        return tbl10, flag5
    end

    local v9 = nil

    local function fn38()
        if v9 then
            return v9
        end
        local itemReplicationService = game:GetService("ReplicatedStorage"):FindFirstChild("ItemReplicationService")
        if not itemReplicationService then
            return nil
        end
        local ok, result = pcall(require, itemReplicationService)
        if not ok or type(result) ~= "table" or type(result.GetItems) ~= "function" then
            return nil
        end
        local n3 = os.clock() + 3

        while result.IsInitialized ~= true and os.clock() < n3 do
            task.wait(0.1)
        end

        if result.IsInitialized ~= true then
            return nil
        end
        v9 = result
        return result
    end

    local v10 = nil

    local function fn39()
        if v10 then
            return v10
        end
        local v11 = tbl.safeRequire(game:GetService("ReplicatedStorage"):FindFirstChild("ItemConfig"), "table")
        if not v11 or type(v11.tryGet) ~= "function" then
            return nil
        end
        v10 = v11
        return v11
    end

    local function fn40()
        local v11 = nil
        local v12 = fn38()
        if not v12 then
            return {}
        end

        local ok, result = pcall(function()
            return v12:GetItems("Mastery")
        end)

        if not ok or type(result) ~= "table" then
            return {}
        end
        local tbl10 = {}
        local v13 = next

        while true do
            local v14, v15 = v13(result, v11)
            if v14 == nil then
                break
            end
            v11 = v14

            if type(v15) == "table" and type(v15.ItemId) == "number" then
                local num = tonumber(v15.Value)

                if num then
                    tbl10[v15.ItemId] = num
                end
            end
        end

        return tbl10
    end

    local v11 = nil

    local function fn41()
        if v11 then
            return v11
        end
        local v12 = fn39()
        if not v12 then
            return {}
        end
        local tbl10 = {}

        for i = 1, 3000 do
            local ok, result = pcall(v12.tryGet, i)

            if ok and type(result) == "table" then
                local quality = result.Quality
                local rarity = type(quality) == "table" and quality.Rarity or nil

                if type(rarity) == "string" and rarity ~= "" then
                    local index = result.Index
                    local storageKey = type(index) == "table" and index.StorageKey or nil

                    if type(storageKey) == "string" and storageKey ~= "" and tbl10[storageKey] == nil then
                        tbl10[storageKey] = rarity
                    end

                    local display = result.Display
                    local name = type(display) == "table" and display.Name or nil

                    if type(name) == "string" and name ~= "" and tbl10[name] == nil then
                        tbl10[name] = rarity
                    end
                end
            end
        end

        if next(tbl10) ~= nil then
            v11 = tbl10
        end

        return tbl10
    end

    local function fn42(arg, ...)
        if type(arg) ~= "table" then
            return nil
        end

        for i = 1, select("#", ...) do
            local value = select(i, ...)

            if type(value) == "string" and value ~= "" then
                local v12 = arg[value]
                if v12 then
                    return v12
                end
            end
        end

        return nil
    end

    local function fn43(arg)
        local name = nil

        pcall(function()
            if not arg.Character then
                return
            end
            local tool = arg.Character:FindFirstChildOfClass("Tool")

            if tool and tool.ToolTip == "Sword" then
                name = tool.Name
            end
        end)

        return name
    end

    local function fn44(arg, arg2, arg3, arg4)
        local v12 = nil
        local v13 = fn38()
        local v14 = fn39()
        if not v13 or not v14 then
            return nil
        end

        local ok, result = pcall(function()
            return v13:GetItems("Quantity")
        end)

        if not ok or type(result) ~= "table" then
            return nil
        end
        local tbl10 = {}
        local tbl11 = {}
        local v15 = next

        while true do
            local v16, v17 = v15(result, v12)
            if v16 == nil then
                break
            end
            v12 = v16

            if type(v17) == "table" and type(v17.ItemId) == "number" then
                local num = tonumber(v17.Value)
                local n3 = num or 0

                if n3 > 0 then
                    local ok2, result2 = pcall(v14.tryGet, v17.ItemId)

                    if ok2 and type(result2) == "table" then
                        local moveset = result2.Moveset

                        if type(moveset) == "table" and moveset.Type == "Sword" then
                            local index = result2.Index
                            local storageKey = type(index) == "table" and index.StorageKey or nil

                            if type(storageKey) ~= "string" or storageKey == "" then
                                local display = result2.Display
                                local name = type(display) == "table" and display.Name or nil
                                storageKey = name
                            end

                            if type(storageKey) == "string" and storageKey ~= "" and not tbl11[storageKey] then
                                tbl11[storageKey] = true
                                local quality = result2.Quality
                                local rarity = type(quality) == "table" and quality.Rarity or nil
                                local insert = table.insert
                                local tbl12 = {name = storageKey}
                                local v18 = arg[v17.ItemId]
                                local mastery = v18 or arg3[storageKey] or 0
                                tbl12.mastery = mastery
                                local equipped = storageKey == arg4
                                tbl12.equipped = equipped
                                local v19 = rarity or fn42(arg2, storageKey)
                                tbl12.rarity = v19
                                insert(tbl10, tbl12)
                            end
                        end
                    end
                end
            end
        end

        if next(tbl10) == nil then
            return nil
        end
        return tbl10, tbl11
    end

    local function fn45(arg, arg2, arg3, arg4)
        local tbl10 = {}
        local tbl11 = {}

        for k, v12 in pairs(arg) do
            if type(v12) == "table" and v12.Type == "Sword" and type(v12.Name) == "string" then
                local name = v12.Name

                if not tbl11[name] then
                    tbl11[name] = true
                    local insert = table.insert
                    local tbl12 = {name = name}
                    local v13 = arg3[name]
                    local mastery = v13 or 0
                    tbl12.mastery = mastery
                    local equipped = name == arg4
                    tbl12.equipped = equipped
                    local v14 = fn28(v12)
                    local v15 = v14 or fn42(arg2, name)
                    tbl12.rarity = v15
                    insert(tbl10, tbl12)
                end
            end
        end

        return tbl10, tbl11
    end

    local function fn46(arg, arg2, arg3, arg4, arg5)
        local tbl10 = arg5 or {}
        local v12 = tbl10
        local v13 = fn43(arg)
        local v14, v15 = fn44(v12, arg3, arg4, v13)
        local v16 = v14
        local v17 = v15

        if not v14 then
            local v18, v19 = fn45(arg2, arg3, arg4, v13)
            v16 = v18
            v17 = v19
        end

        if v13 and not v17[v13] then
            local insert = table.insert
            local tbl11 = {name = v13}
            local v18 = arg4[v13]
            local mastery = v18 or 0
            tbl11.mastery = mastery
            tbl11.equipped = true
            tbl11.rarity = fn42(arg3, v13)
            insert(v16, 1, tbl11)
        end

        return v16
    end

    local function fn47(arg, arg2)
        local tbl10 = {}
        local tbl11 = {}

        for k, v12 in pairs(arg) do
            if type(v12) == "table" and v12.Type == "Wear" and type(v12.Name) == "string" then
                local name = v12.Name

                if not tbl11[name] then
                    tbl11[name] = true
                    local insert = table.insert
                    local tbl12 = {name = name}
                    local v13 = fn28(v12)
                    local v14 = v13 or fn42(arg2, name)
                    tbl12.rarity = v14
                    insert(tbl10, tbl12)
                end
            end
        end

        return tbl10
    end

    local function fn48()
        local v12 = tbl.requirePath(game:GetService("ReplicatedStorage"), {"Controllers", "UI", "Inventory", "RemoteUtil"}, "table")
        if not v12 or type(v12.getTiles) ~= "function" then
            return {}
        end
        local ok, result = pcall(v12.getTiles)
        if not ok or type(result) ~= "table" or type(result.await) ~= "function" then
            return {}
        end

        local ok2, result2 = pcall(function()
            return result:await()
        end)

        if ok2 and type(result2) == "table" then
            return result2
        end
        return {}
    end

    local function fn49(arg, arg2, arg3, arg4)
        local v12 = nil
        local tbl10 = {}
        local tbl11 = {}
        local tbl12 = arg4 or {}
        local v13 = tbl12
        local v14 = fn39()
        if not v14 then
            return tbl10, tbl11
        end
        local v15 = fn48()
        local v16 = next

        while true do
            local v17, v18 = v16(v15, v12)
            if v17 == nil then
                break
            end
            v12 = v17

            if type(v18) == "table" and type(v18.ItemId) == "number" then
                local ok, result = pcall(v14.tryGet, v18.ItemId)

                if ok and type(result) == "table" then
                    local display = result.Display
                    local name = type(display) == "table" and display.Name or nil

                    if type(name) == "string" and name ~= "" then
                        local v19 = string.split(name, "-")[2]
                        local v20 = v19 or name

                        if (fn34(arg, v20) or fn34(arg, name)) and not tbl11[v20] then
                            tbl11[v20] = true
                            local quality = result.Quality
                            local rarity = type(quality) == "table" and quality.Rarity or nil
                            local insert = table.insert
                            local tbl13 = {name = v20, equipped = false}
                            local v21 = v13[v18.ItemId]
                            local mastery = v21 or arg3[name] or arg3[v20] or 0
                            tbl13.mastery = mastery
                            local v22 = rarity or fn42(arg2, v20, name)
                            tbl13.rarity = v22
                            insert(tbl10, tbl13)
                        end
                    end
                end
            end
        end

        return tbl10, tbl11
    end

    local v12 = nil

    local function fn50()
        if v12 then
            return v12
        end
        local tbl10 = {}

        pcall(function()
            local v13 = nil
            local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("GetFruits")
            local v14 = next

            while true do
                local v15, v16 = v14(response, v13)
                if v15 == nil then
                    break
                end
                v13 = v15

                if type(v16) == "table" and type(v16.Name) == "string" then
                    tbl10[v16.Name] = true
                    local v17 = string.split(v16.Name, "-")[2]

                    if v17 then
                        tbl10[v17] = true
                    end
                end
            end
        end)

        if next(tbl10) ~= nil then
            v12 = tbl10
        end

        return tbl10
    end

    local function fn51(arg)
        local details = arg:FindFirstChild("Details")
        if not details then
            return nil
        end
        local line1 = details:FindFirstChild("Line-1")
        local line2 = details:FindFirstChild("Line-2")
        local text = line1 and line1.Text or nil
        if type(text) ~= "string" or text == "" then
            return nil
        end
        local text2 = line2 and line2.Text or nil
        if type(text2) == "string" and text2 ~= "" then
            return text .. " " .. text2
        end
        return text
    end

    local function fn52(arg, arg2, arg3, arg4, arg5)
        local playerGui = arg:FindFirstChild("PlayerGui")
        if not playerGui then
            return
        end
        local tileGrid = nil

        pcall(function()
            tileGrid = playerGui.Inventory.Inventory.Main.PageContent.TileGrid
        end)

        if not tileGrid then
            return
        end
        local v13 = fn50()
        local v14 = next
        local children, v15 = tileGrid:GetChildren()

        for k, v16 in v14, children, v15 do
            local v17 = fn51(v16)

            if v17 and fn34(v13, v17) and not arg5[v17] then
                arg5[v17] = true
                local insert = table.insert
                local tbl10 = {name = v17, equipped = false}
                local v18 = arg3[v17 .. "-" .. v17]
                local mastery = v18 or arg3[v17] or 0
                tbl10.mastery = mastery
                tbl10.rarity = fn42(arg2, v17, v17 .. "-" .. v17)
                insert(arg4, tbl10)
            end
        end
    end

    local function fn53(arg, arg2, arg3, arg4)
        local ok, result, result2 = pcall(fn49, fn50(), arg2, arg3, arg4)
        if ok and type(result) == "table" and next(result) ~= nil then
            return result, result2
        end
        local tbl10 = {}
        local tbl11 = {}
        local backpack = arg:FindFirstChild("Backpack")

        if backpack then
            local v13 = next
            local children, v14 = backpack:GetChildren()

            for k, v15 in v13, children, v14 do
                if v15.ToolTip == "Blox Fruit" then
                    local name = v15.Name
                    local v16 = string.split(name, "-")[2]
                    local v17 = v16 or name

                    if not tbl11[v17] then
                        tbl11[v17] = true
                        local insert = table.insert
                        local tbl12 = {name = v17, equipped = false}
                        local v18 = arg3[name]
                        local mastery = v18 or 0
                        tbl12.mastery = mastery
                        tbl12.rarity = fn42(arg2, v17, name)
                        insert(tbl10, tbl12)
                    end
                end
            end
        end

        pcall(fn52, arg, arg2, arg3, tbl10, tbl11)
        return tbl10, tbl11
    end

    local v13 = nil

    local function fn54()
        if not v13 then
            local v14 = tbl.requirePath(game:GetService("ReplicatedStorage"), {"Modules", "Net"}, "table")
            if not v14 or type(v14.RemoteFunction) ~= "function" then
                return nil
            end

            local ok, result = pcall(function()
                return v14:RemoteFunction("GetCraftPlayerData")
            end)

            if not ok or not result then
                return nil
            end
            v13 = result
        end

        local ok, result = pcall(function()
            return v13:InvokeServer()
        end)

        local flag5 = ok and type(result) == "table" and result or nil
        return flag5
    end

    local tbl10 = {["Mirror Fractal"] = false, ["Leviathan Heart"] = false}

    local function fn55()
        local v14 = nil

        if not tbl10["Mirror Fractal"] or not tbl10["Leviathan Heart"] then
            local v15 = fn54()
            local etcItems = type(v15) == "table" and type(v15.EtcItems) == "table" and v15.EtcItems or nil

            if etcItems then
                local v16 = next

                while true do
                    local v17, v18 = v16(tbl10, v14)
                    if v17 == nil then
                        break
                    end
                    v14 = v17

                    if not v18 then
                        local num = tonumber(etcItems[v17])

                        if num and num > 0 then
                            tbl10[v17] = true
                        end
                    end
                end
            end
        end

        return tbl10["Mirror Fractal"], tbl10["Leviathan Heart"]
    end

    local function fn56(arg, arg2)
        local flag5 = false

        pcall(function()
            local v14, v15, v16 = pairs(arg2)
            local v17 = v16
            local v18 = v14
            local v19 = v15

            while true do
                local v20, v21 = v18(v19, v17)
                if v20 == nil then
                    break
                end

                for k, v22 in pairs(v21) do
                    if v22 == "Valkyrie Helm" then
                        flag5 = true
                        return
                    end
                end

                v17 = v20
            end
        end)

        if flag5 then
            return true
        end

        local ok, result = pcall(function()
            local backpack = arg.Backpack
            local flag6 = backpack and arg.Backpack:FindFirstChild("Valkyrie Helm") ~= nil

            if not flag6 then
                local character = arg.Character
                flag6 = character and arg.Character:FindFirstChild("Valkyrie Helm") ~= nil
            end

            return flag6
        end)

        local flag6 = ok and result or false
        return flag6
    end

    local tbl11 = {
        {"Cursed Dual Katana", "CDK"},
        {"Shark Anchor", "SA"},
        {"Soul Guitar", "SG"},
    }

    local function fn57(arg, arg2, arg3, arg4)
        local tbl12 = {}

        pcall(function()
            local tbl13 = {}

            for k, v14 in pairs(arg2) do
                if type(v14) == "table" and type(v14.Name) == "string" then
                    tbl13[v14.Name] = true
                end
            end

            for i, v14 in ipairs(tbl11) do
                if tbl13[v14[1]] then
                    table.insert(tbl12, v14[2])
                end
            end

            if arg3 then
                table.insert(tbl12, "Heart")
            end

            if arg4 then
                local n3 = 0
                local character = arg.Character
                local godhuman = character and arg.Character:FindFirstChild("Godhuman")

                if not godhuman then
                    local backpack = arg.Backpack
                    godhuman = backpack and arg.Backpack:FindFirstChild("Godhuman")
                end

                if godhuman then
                    local level = godhuman:FindFirstChild("Level")

                    if level and level:IsA("IntValue") then
                        n3 = level.Value
                    end
                end

                table.insert(tbl12, "GOD [" .. n3 .. "]")
            end
        end)

        return table.concat(tbl12, " ")
    end

    local n3 = 1

    local function fn58()
        local v14 = fn25()

        if n3 == 1 then
            local flag5 = false

            pcall(function()
                if v14:InvokeServer("Alchemist", "1") == -2 then
                    flag5 = true
                end
            end)

            if not flag5 then
                return 1
            end
            n3 = 2
        end

        if n3 == 2 then
            local flag5 = false

            pcall(function()
                if v14:InvokeServer("Wenlocktoad", "1") == -2 then
                    flag5 = true
                end
            end)

            if not flag5 then
                return 2
            end
            n3 = 3
        end

        local n4 = 3

        pcall(function()
            if game.Players.LocalPlayer.Character:FindFirstChild("RaceTransformed") then
                n4 = 4
            end
        end)

        return n4
    end

    local function fn59(arg)
        local ok, result = pcall(function()
            return tonumber(arg.Data.Race.C.Value)
        end)

        local n4 = ok and result or 0
        return n4
    end

    local flag5 = false

    local function fn60()
        if flag5 then
            return true
        end
        local CheckTempleDoor, v14 = fn26("CheckTempleDoor")
        if not CheckTempleDoor or not v14 then
            return false
        end
        flag5 = true
        return true
    end

    local function fn61(arg)
        local ok, result = pcall(function()
            return arg.Data.Beli.Value
        end)

        local n4 = ok and result or 0
        return n4
    end

    local function fn62(arg)
        local ok, result = pcall(function()
            return arg.Data.Fragments.Value
        end)

        local n4 = ok and result or 0
        return n4
    end

    local function fn63(arg)
        local ok, result = pcall(function()
            return arg.Data.Race.Value
        end)

        local str = ok and result or ""
        return str
    end

    fn2 = function(arg)
        local v14 = nil
        local v15 = fn27()
        local v16 = fn29(arg)
        local tbl12 = {}
        local rarityOk = false
        local ok, result = pcall(fn41)

        if ok and type(result) == "table" then
            tbl12 = result
            rarityOk = next(result) ~= nil
        end

        local ok2, result2 = pcall(fn40)
        local tbl13 = result2

        if not ok2 or type(result2) ~= "table" then
            tbl13 = {}
        end

        local v17 = fn32(arg)
        local v18, v19 = fn33(v17)
        local fruitRarity = v17 ~= "None" and fn42(tbl12, v17, v18, v19) or nil
        local v20, v21 = fn53(arg, tbl12, v16, tbl13)

        if v17 ~= "None" then
            if v21[v17] then
                local v22 = next

                while true do
                    local v23, v24 = v22(v20, v14)
                    if v23 == nil then
                        break
                    end
                    v14 = v23

                    if v24.name == v17 then
                        v24.equipped = true
                        local rarity = v24.rarity
                        local v25 = rarity or fruitRarity
                        v24.rarity = v25
                    end
                end
            else
                table.insert(v20, 1, {name = v17, equipped = true, rarity = fruitRarity})
            end
        end

        local v22, v23 = fn36()
        local v24, v25 = fn37()
        local v26, v27 = fn55()
        local tbl14 = {world = fn24()}
        local flag6 = tbl9.Godhuman == true
        tbl14.type = fn57(arg, v15, v27, flag6)
        tbl14.level = fn30(arg)
        tbl14.mirror = v26
        tbl14.valk = fn56(arg, v15)
        tbl14.heart = v27
        tbl14.fruitMas = fn35(arg)
        tbl14.fruit = v17
        tbl14.fruitRarity = fruitRarity
        tbl14.awaken = v22
        tbl14.awakenOk = v23
        tbl14.melee = v24
        tbl14.meleeOk = v25
        tbl14.beli = fn61(arg)
        tbl14.fragment = fn62(arg)
        tbl14.inventory = fn46(arg, v15, tbl12, v16, tbl13)
        tbl14.wear = fn47(v15, tbl12)
        tbl14.fruitInv = v20
        tbl14.rarityOk = rarityOk
        tbl14.race = fn63(arg)
        tbl14.raceV = fn58()
        tbl14.tier = fn59(arg)
        tbl14.unlockDoor = fn60()
        return tbl14
    end
end

local tbl4 = {[142823291] = true}
local fn3, tbl5, fn4, tbl6, fn5, tbl7, fn6, tbl8, fn7, tbl9, fn8, tbl10, fn9, tbl11, fn10

do
    local function fn11(arg)
        return string.lower(tostring(arg)):gsub("[%s_%-]", "")
    end

    local function fn12()
        local ReplicatedStorage = game:GetService("ReplicatedStorage")

        local ok, result = pcall(function()
            return require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("ProfileData"))
        end)

        if ok and type(result) == "table" then
            return result
        end
        return nil
    end

    local function fn13(arg)
        local tbl12 = {}
        local materials = arg.Materials
        local owned = materials and arg.Materials.Owned

        if type(owned) == "table" then
            for k, v in pairs(owned) do
                if type(v) == "number" and fn11(k) ~= "coins" then
                    tbl12[tostring(k)] = v
                end
            end
        end

        return tbl12
    end

    local v = nil
    local flag = false
    local n = 0

    local function fn14(arg)
        local n2 = 0

        for k, v2 in pairs(arg) do
            if type(v2) == "table" then
                local itemType = v2.ItemType

                if itemType == "Knife" or itemType == "Gun" then
                    n2 = n2 + 1
                end
            end
        end

        return n2
    end

    local function fn15(arg)
        local playerGui = arg:FindFirstChild("PlayerGui")
        if not playerGui then
            return nil
        end
        local mainGUI = playerGui:FindFirstChild("MainGUI")
        if not mainGUI then
            return nil
        end
        local inventory = mainGUI:FindFirstChild("Inventory")
        if not inventory then
            return nil
        end
        return inventory:FindFirstChild("Crafting")
    end

    local function fn16(arg)
        local getupvalues_ = debug.getupvalues
        local v2 = getupvalues_ or getupvalues
        if type(getsenv) ~= "function" or type(v2) ~= "function" then
            return nil
        end
        local v3 = fn15(arg)
        if not v3 then
            return nil
        end
        local ok, result = pcall(getsenv, v3)
        if not ok or type(result) ~= "table" then
            return nil
        end
        local tbl12 = {}
        local tbl13 = {}
        local item = nil
        local n2 = 0
        local n3 = 0

        local function fn17(arg2)
            if type(arg2.Item) == "table" then
                local v4 = fn14(arg2.Item)

                if n2 < v4 then
                    n2 = v4
                    item = arg2.Item
                end
            end

            local v4 = fn14(arg2)

            if n2 < v4 then
                n2 = v4
                item = arg2
            end
        end

        local fn18 = nil

        fn18 = function(arg2, arg3)
            if arg3 > 9 or n3 >= 30000 then
                return
            end
            local kind = type(arg2)

            if kind == "table" then
                if tbl12[arg2] then
                    return
                end
                tbl12[arg2] = true
                n3 = n3 + 1
                fn17(arg2)
                local v4, v5, v6 = pairs(arg2)
                local v7 = v6
                local v8, v9, kind2

                repeat
                    v8, v9 = v4(v5, v7)
                    if v8 == nil then
                        break
                    end
                    v7 = v8
                    kind2 = type(v9)

                    if kind2 == "table" or kind2 == "function" then
                        fn18(v9, arg3 + 1)
                    end
                until n3 >= 30000
            elseif kind == "function" then
                if tbl13[arg2] then
                    return
                end
                tbl13[arg2] = true
                n3 = n3 + 1
                local ok2, result2 = pcall(v2, arg2)
                if not ok2 or type(result2) ~= "table" then
                    return
                end
                local v4, v5, v6 = pairs(result2)
                local v7 = v6
                local v8, v9, kind2

                repeat
                    v8, v9 = v4(v5, v7)
                    if v8 == nil then
                        break
                    end
                    v7 = v8
                    kind2 = type(v9)

                    if kind2 == "table" or kind2 == "function" then
                        fn18(v9, arg3 + 1)
                    end
                until n3 >= 30000
            end
        end

        fn18(result, 0)
        if type(item) == "table" then
            return item
        end
        return nil
    end

    local function fn17(arg)
        if flag then
            return v
        end

        if n >= 5 then
            return nil
        end
        n = n + 1
        local ok, result = pcall(fn16, arg)

        if ok and type(result) == "table" then
            v = result
            flag = true
        end

        return v
    end

    local function fn18(arg, arg2)
        if type(arg2) ~= "table" then
            return false
        end
        local v2 = arg2[arg]
        if type(v2) ~= "table" or type(v2.ItemType) ~= "string" then
            return false
        end
        local flag2 = v2.ItemType == "Knife" or v2.ItemType == "Gun"
        return flag2
    end

    local function fn19(arg, arg2)
        local tbl12 = {}
        local weapons = arg.Weapons
        local owned = weapons and arg.Weapons.Owned

        if type(owned) == "table" then
            local v2 = fn17(arg2)

            for k, v3 in pairs(owned) do
                if fn18(k, v2) then
                    local v4 = v2[k]
                    local rarity = type(v4) == "table" and type(v4.Rarity) == "string" and v4.Rarity ~= "" and v4.Rarity or nil
                    local insert = table.insert
                    local tbl13 = {name = tostring(k)}
                    local num = tonumber(v3)
                    local count = num or 0
                    tbl13.count = count
                    tbl13.rarity = rarity
                    insert(tbl12, tbl13)
                end
            end
        end

        return tbl12
    end

    local function fn20(arg)
        local coins = arg.Coins
        local coins2 = coins or type(arg.Currency) == "table" and arg.Currency.Coins or type(arg.Wallet) == "table" and arg.Wallet.Coins
        if type(coins2) == "number" then
            return coins2
        end
        local fn21

        fn21 = function(arg2, arg3, arg4)
            if type(arg2) ~= "table" or arg3 > 4 or arg4[arg2] then
                return nil
            end
            arg4[arg2] = true

            for k, v2 in pairs(arg2) do
                if type(v2) == "number" and fn11(k) == "coins" then
                    return v2
                end
            end

            for k, v2 in pairs(arg2) do
                if type(v2) == "table" then
                    local v3 = fn21(v2, arg3 + 1, arg4)
                    if v3 then
                        return v3
                    end
                end
            end

            return nil
        end

        local v2 = fn21(arg, 0, {})
        local n2 = v2 or 0
        return n2
    end

    local function fn21()
        local now = os.clock()
        local v2 = nil

        while os.clock() - now < 20 do
            local v3 = fn12()
            v2 = v3
            if v3 and type(v3.Weapons) == "table" and type(v3.Weapons.Owned) == "table" then
                break
            end
            task.wait(0.25)
        end

        local v3 = v2 or fn12()
        return v3
    end

    fn3 = function(arg)
        local v2 = fn21()
        if type(v2) ~= "table" then
            return {mm2DataOk = false}
        end
        local tbl12 = {mm2DataOk = true}
        local attribute = arg:GetAttribute("Level")
        local mm2Level = attribute or 0
        tbl12.mm2Level = mm2Level
        tbl12.mm2Coins = fn20(v2)
        tbl12.materials = fn13(v2)
        tbl12.weapons = fn19(v2, arg)
        return tbl12
    end

    tbl5 = {[104715542330896] = true}
    local Data = nil
    local tbl12 = {}
    local XPFormula = nil
    local flag2 = false
    local tbl13 = {hand = 0, bank = 0}
    local tbl14 = {}

    local function fn22()
        if flag2 then
            return true
        end
        local ReplicatedStorage = game:GetService("ReplicatedStorage")

        if not pcall(function()
            Data = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Core"):WaitForChild("Data"))
            local SkillsList = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Game"):WaitForChild("Skills"):WaitForChild("SkillsList"))
            XPFormula = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Game"):WaitForChild("Skills"):WaitForChild("XPFormula"))
            local v2 = pairs
            local skillIcons = SkillsList.skill_icons
            local tbl15 = skillIcons or {}

            for k in v2(tbl15) do
                if k ~= "total_level" then
                    table.insert(tbl12, k)
                end
            end
        end) or type(Data) ~= "table" or type(Data.hook) ~= "function" then
            return false
        end

        pcall(function()
            Data.hook("money", function(arg)
                if type(arg) == "table" then
                    local num = tonumber(arg.hand)
                    local hand = num or 0
                    tbl13.hand = hand
                    local num2 = tonumber(arg.bank)
                    local bank = num2 or 0
                    tbl13.bank = bank
                end
            end)
        end)

        pcall(function()
            Data.hook("xp", function(arg)
                if type(arg) == "table" then
                    tbl14 = arg
                end
            end)
        end)

        flag2 = true
        return true
    end

    local function fn23()
        local tbl15 = {}

        for i, v2 in ipairs(tbl12) do
            local v3 = tbl14[v2]
            local n2 = v3 or 0
            local ok, result = pcall(XPFormula.xp_to_level, n2)
            local v4 = ok
            local v5 = result

            if not ok then
                local ok2, result2 = pcall(XPFormula.xp_to_level, v2, n2)
                v4 = ok2
                v5 = result2
            end

            local n3 = v4 and tonumber(v5) or 1
            tbl15[v2] = n3
        end

        return tbl15
    end

    fn4 = function(arg)
        if not fn22() then
            return {blockSpinDataOk = false}
        end

        return {
            blockSpinDataOk = true,
            blockSpinHand = tbl13.hand,
            blockSpinBank = tbl13.bank,
            blockSpinLevels = fn23(),
        }
    end

    tbl6 = {[84515722934860] = true}
    local Dependencies = nil

    local function fn24()
        if Dependencies then
            return Dependencies
        end

        pcall(function()
            local ReplicatedStorage = game:GetService("ReplicatedStorage")
            Dependencies = require(ReplicatedStorage:WaitForChild("FusionPackage"):WaitForChild("Dependencies"))
        end)

        return Dependencies
    end

    local function fn25(arg)
        local v2 = arg
        local tbl15 = {}

        while type(v2) == "table" and not tbl15[v2] do
            tbl15[v2] = true
            local value = rawget(v2, "_EXTREMELY_DANGEROUS_usedAsValue")
            if value == nil then
                break
            end
            v2 = value
        end

        return v2
    end

    local function fn26(arg)
        local v2 = fn25(arg)
        if type(v2) == "table" then
            return tonumber(fn25(rawget(v2, "Amount")))
        end
        return nil
    end

    local function fn27(arg)
        local v2 = fn25(arg.ItemData)
        local v3 = fn25(arg.TraitReroll)
        local v4 = v3
        local flag3 = type(v2) == "table"

        if type(v3) ~= "table" and flag3 then
            v4 = fn25(v2.TraitReroll)
        end

        local function fn28(arg2)
            local v5 = flag3 and fn26(v2[arg2]) or nil
            return v5
        end

        return {
            traitReroll = fn26(v4),
            gem = fn28("Gem"),
            gold = fn28("Gold"),
            villainCoin = fn28("VillainCurrency"),
            statReroll = fn28("StatReroll"),
            equipmentReroll = fn28("EquipmentReroll"),
            statLock = fn28("StatLock"),
            equipmentLock = fn28("EquipmentLock"),
            eventCoin = fn28("EventCoin"),
        }
    end

    local function fn28(arg, arg2)
        local v2 = fn25(arg.PlayerOverheadData)
        if type(v2) ~= "table" then
            return nil
        end
        local v3 = v2[arg2]
        if v3 ~= nil then
            return fn25(v3)
        end
        local v4 = v2[arg2.Name]
        if v4 ~= nil then
            return fn25(v4)
        end
        local str = arg2.Name:lower()

        for k, v5 in pairs(v2) do
            local name

            if typeof(k) == "Instance" then
                name = k.Name
            else
                name = tostring(k)
            end

            if name:lower() == str then
                return fn25(v5)
            end
        end

        return nil
    end

    local function fn29(arg, arg2)
        local v2 = fn28(arg, arg2)
        if type(v2) == "table" then
            return tonumber(fn25(v2.Level))
        end
        return nil
    end

    local function fn30(arg, arg2)
        local v2 = fn25(arg)
        if type(v2) ~= "table" then
            return nil
        end

        for i, v3 in ipairs(arg2) do
            local value = rawget(v2, v3)
            if value ~= nil then
                return fn25(value)
            end
        end

        local v3, v4, v5 = pairs(v2)
        local v6 = v5
        local v7 = v3
        local v8 = v4

        while true do
            local v9, v10 = v7(v8, v6)
            if v9 == nil then
                break
            end
            local str = tostring(v9):lower()

            for i, v11 in ipairs(arg2) do
                if str == v11:lower() then
                    return fn25(v10)
                end
            end

            v6 = v9
        end

        return nil
    end

    local function fn31(arg)
        local v2 = fn25(arg)
        if v2 == true or v2 == 1 then
            return true
        end

        if type(v2) ~= "string" then
            return false
        end
        local str = v2:lower()
        local flag3 = str == "true" or str == "1" or str == "equipped"
        return flag3
    end

    local function fn32(arg)
        local v2 = fn25(arg)
        if v2 == nil then
            return ""
        end

        if type(v2) ~= "table" then
            return tostring(v2)
        end
        local v3 = fn30(v2, {"Name", "Trait", "TraitName", "Id", "ID", "Type"})
        if v3 ~= nil then
            return tostring(v3)
        end
        local tbl15 = {}

        for k, v4 in pairs(v2) do
            local v5 = fn25(v4)

            if type(v5) ~= "string" and type(v5) ~= "number" then
                if v5 == true then
                    table.insert(tbl15, tostring(k))
                end
            else
                table.insert(tbl15, tostring(v5))
            end
        end

        if #tbl15 > 0 then
            return table.concat(tbl15, ", ")
        end
        return ""
    end

    local function fn33(arg, arg2)
        if type(arg2) ~= "string" then
            return nil, nil
        end
        local v2 = fn25(arg.Information)
        local v3 = nil

        if type(v2) == "table" then
            local v4 = fn25(v2.Units)
            local flag3 = type(v4) == "table" and fn25(v4[arg2]) or nil
            v3 = flag3
        end

        if type(v3) ~= "table" then
            local v4 = fn25(arg.Assets)
            local flag3 = type(v4) == "table" and fn25(v4[arg2]) or nil
            v3 = flag3
        end

        if type(v3) ~= "table" then
            return nil, nil
        end
        local v4 = fn30(v3, {"DisplayName"})
        local v5 = fn30(v3, {"Rarity"})
        local str = v4 and tostring(v4) or nil
        local str2 = v5 and tostring(v5) or nil
        return str, str2
    end

    local function fn34(arg)
        local tbl15 = {}

        return tbl15, pcall(function()
            local v2 = fn25(arg.PlayerData)
            if type(v2) ~= "table" then
                return
            end
            local v3 = fn25(v2.UnitData)
            if type(v3) ~= "table" then
                return
            end

            for k, v4 in pairs(v3) do
                local v5 = fn25(v4)

                if type(v5) == "table" then
                    local v6 = fn30(v5, {
                        "Unit",
                        "UnitId",
                        "UnitID",
                        "UnitName",
                        "Asset",
                        "AssetId",
                        "AssetID",
                        "Type",
                    })

                    local match = v6

                    if v6 == nil then
                        match = tostring(k):match("^(.-)#")
                    end

                    local v7, v8 = fn33(arg, match)
                    local v9 = fn30(v5, {"Level", "Lvl"})
                    local v10 = fn30(v5, {"Trait", "TraitName", "Traits", "Passive", "PassiveName"})
                    local v11 = fn30(v5, {"Equipped", "IsEquipped", "Selected", "InLoadout"})
                    local v12 = fn30(v5, {"Shiny", "IsShiny"})
                    local insert = table.insert
                    local tbl16 = {uuid = tostring(k)}
                    local v13 = tostring
                    local str = v7 or match or "Unknown"
                    tbl16.name = v13(str)
                    tbl16.rarity = v8
                    local num = tonumber(v9)
                    local level = num or 1
                    tbl16.level = level
                    tbl16.trait = fn32(v10)
                    tbl16.equipped = fn31(v11)
                    tbl16.shiny = fn31(v12)
                    insert(tbl15, tbl16)
                end
            end
        end)
    end

    fn5 = function(arg)
        local v2 = fn24()
        if not v2 then
            return {unitsOk = false}
        end
        local v3 = fn27(v2)
        local v4 = fn29(v2, arg)
        local v5, v6 = fn34(v2)

        return {
            expLevel = v4,
            traitReroll = v3.traitReroll,
            gem = v3.gem,
            gold = v3.gold,
            villainCoin = v3.villainCoin,
            statReroll = v3.statReroll,
            equipmentReroll = v3.equipmentReroll,
            statLock = v3.statLock,
            equipmentLock = v3.equipmentLock,
            eventCoin = v3.eventCoin,
            units = v5,
            unitsOk = v6,
        }
    end

    tbl7 = {[127519525950247] = true, [135298823460224] = true}

    local function fn35(arg, arg2)
        if type(arg) ~= "function" then
            return arg
        end
        local ok, result = pcall(arg)
        if ok then
            return result
        end
        local ok2, result2 = pcall(arg, arg2)
        if not ok2 then
            return nil
        end
        return result2
    end

    local function fn36(arg)
        if type(arg) == "number" then
            return arg
        end

        if type(arg) == "string" then
            return tonumber(arg:gsub(",", ""))
        end
        return nil
    end

    local function fn37(arg)
        local v2 = tostring
        local str = arg or "Unknown"
        return v2(str):gsub("^Shiny%s+", "")
    end

    local v2 = nil
    local flag3 = false
    local n2 = 0

    local function fn38(arg, arg2)
        if type(arg) ~= "table" then
            return 0
        end
        local n3 = 0

        for k in pairs(arg2) do
            local value = rawget(arg, k)

            if type(value) == "table" then
                if type(rawget(value, "Rarity")) == "string" then
                    n3 = n3 + 3
                end

                if rawget(value, "Name") ~= nil then
                    n3 = n3 + 1
                end
            end
        end

        return n3
    end

    local function fn39()
        pcall(function()
            local modules = game:GetService("ReplicatedStorage"):FindFirstChild("Modules")
            local enums = modules and modules:FindFirstChild("Enums")
            if not enums then
                return
            end
            local tbl15 = {enums, enums:FindFirstChild("CSVEnums")}
            local v3, v4, v5 = ipairs(tbl15)
            local v6 = v5
            local v7 = v3
            local v8 = v4

            while true do
                local v9, v10 = v7(v8, v6)
                if v9 == nil then
                    break
                end
                v6 = v9

                if v10 then
                    for i, child in ipairs(v10:GetChildren()) do
                        if child:IsA("ModuleScript") then
                            pcall(function()
                                local module = require(child)

                                if type(module) == "table" and type(module.Build) == "function" then
                                    pcall(module.Build)
                                end
                            end)
                        end
                    end

                    v6 = v9
                end
            end
        end)
    end

    local flag4 = false
    local v3 = nil

    local function fn40()
        if v3 then
            return v3
        end

        if type(getgc) ~= "function" then
            return nil
        end
        local ok, result = pcall(getgc, true)
        if not ok or type(result) ~= "table" then
            return nil
        end
        v3 = result
        return result
    end

    local function fn41(arg)
        if not flag4 then
            flag4 = true
            fn39()
            v3 = nil
        end

        local v4 = fn40()
        if not v4 then
            return nil
        end
        local tbl15 = {}

        for k in pairs(arg) do
            table.insert(tbl15, k)
        end

        if #tbl15 == 0 then
            return nil
        end
        table.sort(tbl15)
        local tbl16 = {}
        local n3 = (n2 - 1) * 3

        for i = 0, math.min(3, #tbl15) - 1 do
            table.insert(tbl16, tbl15[(n3 + i) % #tbl15 + 1])
        end

        local v5 = nil
        local n4 = 0
        local v6, v7, v8 = ipairs(v4)
        local v9 = v8
        local v10 = v6
        local v11 = v7

        while true do
            local v12, v13 = v10(v11, v9)
            if v12 == nil then
                break
            end
            v9 = v12

            if type(v13) == "table" then
                local flag5 = false

                for i, v14 in ipairs(tbl16) do
                    if type(rawget(v13, v14)) == "table" then
                        flag5 = true
                        break
                    end
                end

                v9 = v12

                if flag5 then
                    local v14 = fn38(v13, arg)

                    if n4 < v14 then
                        n4 = v14
                        v5 = v13
                    end
                end
            end
        end

        return v5
    end

    local function fn42(arg)
        if flag3 then
            return v2
        end

        if n2 >= 15 then
            return v2
        end
        n2 = n2 + 1
        local v4 = fn41(arg)

        if type(v4) == "table" then
            v2 = v4
            flag3 = true
        end

        return v2
    end

    local tbl15 = nil

    local function fn43()
        if tbl15 then
            local v4 = tbl15[1]
            local v5 = tbl15[3]
            local v6 = fn35(tbl15[2], nil)
            local v7 = fn35(v5, nil)
            if type(v6) == "table" and type(v7) == "table" then
                return fn35(v4, nil), v6, v7
            end
            tbl15 = nil
        end

        local v4 = fn40()
        if not v4 then
            return nil
        end

        for i, v5 in ipairs(v4) do
            if type(v5) == "table" then
                local value = rawget(v5, "MaterialsInventory")
                local value2 = rawget(v5, "Attributes")
                local value3 = rawget(v5, "UnitsInventory")

                if value ~= nil and value2 ~= nil and value3 ~= nil then
                    local v6 = fn35(value, v5)
                    local v7 = fn35(value2, v5)
                    local v8 = fn35(value3, v5)
                    if type(v7) == "table" and type(v8) == "table" then
                        tbl15 = {value, value2, value3}
                        return v6, v7, v8
                    end
                end
            end
        end

        return nil
    end

    local function fn44(arg)
        local tbl16 = {}
        local tbl17 = {}

        for k, v4 in pairs(arg) do
            if type(v4) == "table" then
                local name = v4.Name
                local unitName = name or v4.UnitName or v4.Unit

                if unitName ~= nil then
                    tbl17[fn37(unitName)] = true
                end
            end
        end

        local v4 = fn42(tbl17)

        for k, v5 in pairs(arg) do
            if type(v5) == "table" then
                local v6 = tostring
                local name = v5.Name
                local unitName = name or v5.UnitName or v5.Unit or "Unknown"
                local v7 = v6(unitName)
                local v8 = fn37(v7)
                local v9 = nil

                if type(v4) == "table" then
                    local value = rawget(v4, v8)
                    local value2 = value or rawget(v4, v7)
                    v9 = value2
                end

                local rarity = nil

                if type(v5.Rarity) == "string" then
                    rarity = v5.Rarity
                elseif type(v9) == "table" and type(rawget(v9, "Rarity")) == "string" then
                    rarity = rawget(v9, "Rarity")
                end

                local insert = table.insert
                local tbl18 = {}
                local v10 = tostring
                local slotId = v5.SlotId
                local slotId2 = slotId or v5.slotId or k
                tbl18.uuid = v10(slotId2)
                tbl18.name = v7
                tbl18.rarity = rarity
                local num = tonumber(v5.Level)
                local level = num or 1
                tbl18.level = level
                local v11 = tostring
                local trait = v5.Trait
                local traitName = trait or v5.TraitName or "None"
                tbl18.trait = v11(traitName)
                local num2 = tonumber(v5.Placed)
                local n3 = num2 or 0
                local equipped = n3 > 0
                tbl18.equipped = equipped
                insert(tbl16, tbl18)
            end
        end

        return tbl16
    end

    local function fn45()
        local v4, v5, v6 = fn43()
        if type(v5) ~= "table" or type(v6) ~= "table" then
            return {manhwaDataOk = false}
        end
        local traitReroll = type(v4) == "table" and v4["Trait Reroll"] or nil
        local v7 = fn36(traitReroll)

        return {
            manhwaDataOk = true,
            manhwaLevel = fn36(v5.Level),
            manhwaGold = fn36(v5.Gold),
            manhwaGems = fn36(v5.Gems),
            manhwaTraitReroll = v7,
            manhwaUnits = fn44(v6),
            manhwaUnitsOk = true,
        }
    end

    fn6 = function()
        local ok, result = pcall(fn45)
        v3 = nil

        if not ok then
            error(result, 0)
        end

        return result
    end

    tbl8 = {[3351674303] = true}

    fn7 = function(arg)
        local leaderstats = arg:WaitForChild("leaderstats", 10)
        if not leaderstats then
            return {drivingEmpireDataOk = false}
        end
        local cash = leaderstats:FindFirstChild("Cash")
        local miles = leaderstats:FindFirstChild("Miles")
        if not cash or not miles then
            return {drivingEmpireDataOk = false}
        end
        local tbl16 = {drivingEmpireDataOk = true}
        local num = tonumber(cash.Value)
        local drivingEmpireCash = num or 0
        tbl16.drivingEmpireCash = drivingEmpireCash
        local num2 = tonumber(miles.Value)
        local drivingEmpireMiles = num2 or 0
        tbl16.drivingEmpireMiles = drivingEmpireMiles
        return tbl16
    end

    tbl9 = {[125039473548047] = true}

    local tbl16 = {
        K = 1000,
        M = 1000000,
        B = 1000000000,
        T = 1000000000000,
        Qd = 1000000000000000,
        Qn = 1e+18,
        Sx = 1e+21,
        Sp = 1e+24,
        Oc = 1e+27,
        No = 1e+30,
        Dc = 1e+33,
    }

    local function fn46(arg)
        if type(arg) == "number" then
            return arg
        end

        if type(arg) ~= "string" then
            return nil
        end
        local str = arg:gsub("[%$,]", ""):gsub("/Card", "")
        local num = tonumber(str)
        if num then
            return num
        end
        local match, v4 = str:match("^([%d%.]+)(%a*)$")
        if not match then
            return nil
        end
        local num2 = tonumber(match)
        if not num2 then
            return nil
        end
        local v5 = tbl16[v4]
        local n3 = v5 and num2 * v5 or num2
        return n3
    end

    local function fn47(arg)
        local guiHolder = arg:FindFirstChild("GuiHolder")
        local billboardGuiInfo = guiHolder and guiHolder:FindFirstChild("BillboardGuiInfo")
        if not billboardGuiInfo then
            return nil
        end

        local function fn48(arg2)
            local v4 = billboardGuiInfo:FindFirstChild(arg2)
            local text = v4 and v4:IsA("TextLabel") and v4.Text or nil
            return text
        end

        return {
            name = fn48("Name"),
            rarity = fn48("Rarity"),
            level = fn48("Level"),
            mutation = fn48("Mutation"),
            price = fn48("Price"),
        }
    end

    local function fn48(arg)
        if type(arg) == "string" then
            return tonumber(arg:match("%d+"))
        end
        return nil
    end

    local function fn49(arg)
        local v4 = tbl.findPath(arg, {"Plot_N0", "Hover", "BillboardGuiHover", "PlayerNameHover"})
        if v4 and v4:IsA("TextLabel") then
            return v4.Text
        end
        return nil
    end

    local v4 = nil

    local function fn50(arg)
        if v4 and v4.Parent and fn49(v4) == arg.Name then
            return v4
        end
        v4 = nil
        local v5 = tbl.findPath(workspace, {"MAP", "Plots"})
        if not v5 then
            return nil
        end

        for i, child in ipairs(v5:GetChildren()) do
            if fn49(child) == arg.Name then
                v4 = child
                return child
            end
        end

        return nil
    end

    local function fn51(arg)
        local tbl17 = {}
        local tbl18 = {}
        local tbl19 = {}

        for i, child in ipairs(arg:GetChildren()) do
            local v5 = fn47(child)
            local name = child.Name ~= "" and child.Name or v5 and v5.name

            if name then
                if child:FindFirstChild("CardHolder") then
                    local insert = table.insert
                    local tbl20 = {uuid = tostring(child:GetDebugId()), name = name}
                    local rarity = v5 and v5.rarity
                    tbl20.rarity = rarity
                    local level = v5 and v5.level
                    local v6 = fn48(level)
                    local level2 = v6 or 1
                    tbl20.level = level2
                    local mutation = v5 and v5.mutation or ""
                    tbl20.mutation = mutation
                    local price = v5 and v5.price
                    tbl20.price = fn46(price)
                    insert(tbl17, tbl20)
                else
                    if not tbl18[name] then
                        local tbl20 = {count = 0}
                        local rarity = v5 and v5.rarity
                        tbl20.rarity = rarity
                        local mutation = v5 and v5.mutation
                        tbl20.mutation = mutation
                        local price = v5 and v5.price
                        tbl20.price = price
                        tbl18[name] = tbl20
                        table.insert(tbl19, name)
                    end

                    local v6 = tbl18[name]
                    v6.count = v6.count + 1
                end
            end
        end

        local tbl20 = {}

        for i, v5 in ipairs(tbl19) do
            local v6 = tbl18[v5]

            table.insert(tbl20, {
                name = v5,
                rarity = v6.rarity,
                mutation = v6.mutation,
                price = fn46(v6.price),
                count = v6.count,
            })
        end

        return tbl17, tbl20
    end

    local tbl17 = {"BestCardModel", "BossSlot"}

    for i = 1, 20 do
        table.insert(tbl17, "CardSlot" .. i)
    end

    local function fn52(arg)
        local tbl18 = {}
        if not arg then
            return tbl18
        end

        for i, v5 in ipairs(tbl17) do
            local v6 = arg:FindFirstChild(v5)

            if v6 then
                local upgradePart = v6:FindFirstChild("UpgradePart")
                local attribute = upgradePart and upgradePart:GetAttribute("IsActive")
                local v7 = fn47(v6)

                if v7 and v7.name and attribute ~= false then
                    local insert = table.insert

                    local tbl19 = {
                        uuid = v5,
                        slot = v5,
                        name = v7.name,
                        rarity = v7.rarity,
                    }

                    local v8 = fn48(v7.level)
                    local level = v8 or 1
                    tbl19.level = level
                    local mutation = v7.mutation
                    local mutation2 = mutation or ""
                    tbl19.mutation = mutation2
                    tbl19.price = fn46(v7.price)
                    insert(tbl18, tbl19)
                end
            end
        end

        return tbl18
    end

    fn8 = function(arg)
        local leaderstats = arg:WaitForChild("leaderstats", 10)
        local cash = leaderstats and leaderstats:FindFirstChild("Cash")
        local backpack = arg:WaitForChild("Backpack", 10)
        local animeCardFarmCards = {}
        local animeCardFarmCardsOk = false
        local animeCardFarmPacks = {}

        if backpack then
            animeCardFarmCardsOk = true
            local v5, v6 = fn51(backpack)
            animeCardFarmCards = v5
            animeCardFarmPacks = v6
        end

        local v5 = fn50(arg)
        local plotN0 = v5 and v5:FindFirstChild("Plot_N0")
        local v6 = fn52(plotN0)
        local tbl18 = {}
        local v7 = cash and fn46(cash.Value) or nil
        tbl18.animeCardFarmCash = v7
        tbl18.animeCardFarmCards = animeCardFarmCards
        tbl18.animeCardFarmCardsOk = animeCardFarmCardsOk
        tbl18.animeCardFarmPacks = animeCardFarmPacks
        tbl18.animeCardFarmPlacedCards = v6
        local animeCardFarmPlacedOk = plotN0 ~= nil
        tbl18.animeCardFarmPlacedOk = animeCardFarmPlacedOk
        return tbl18
    end

    tbl10 = {
        [79546208627805] = true,
        [126371807511901] = true,
        [126509999114328] = true,
    }

    local tbl18 = {[126509999114328] = true}

    local function fn53(arg)
        local classProgress = arg:FindFirstChild("ClassProgress")
        if not classProgress then
            return {}, false
        end
        local tbl19 = {}

        for i, child in ipairs(classProgress:GetChildren()) do
            local insert = table.insert
            local tbl20 = {name = child.Name}
            local num = tonumber(child:GetAttribute("Level"))
            local level = num or 1
            tbl20.level = level
            local equipped = child:GetAttribute("Equipped") == true
            tbl20.equipped = equipped
            local canLevelUp = child:GetAttribute("CanLevelUp") == true
            tbl20.canLevelUp = canLevelUp
            insert(tbl19, tbl20)
        end

        return tbl19, true
    end

    fn9 = function(arg)
        local num = tonumber(arg:GetAttribute("Diamonds"))
        if not num then
            return {forestDataOk = false}
        end
        local tbl19 = {forestDataOk = true, forestDiamonds = num}

        if not tbl18[game.PlaceId] then
            local leaderstats = arg:WaitForChild("leaderstats", 10)
            local maxDays = leaderstats and leaderstats:FindFirstChild("Max Days")

            if maxDays then
                local num2 = tonumber(maxDays.Value)
                local forestMaxDays = num2 or 0
                tbl19.forestMaxDays = forestMaxDays
            end

            local v5, v6 = fn53(arg)
            tbl19.forestClasses = v5
            tbl19.forestClassesOk = v6
        end

        return tbl19
    end

    tbl11 = {
        [6918802270] = true,
        [14429426584] = true,
        [14431418008] = true,
        [14979402479] = true,
        [99664616626491] = true,
        [106600795455627] = true,
    }

    local v5 = nil
    local v6 = nil
    local v7 = nil
    local v8 = nil
    local flag5 = false

    local function fn54(arg, ...)
        return tbl.findPath(arg, {...})
    end

    local function fn55(...)
        local v9 = fn54(...)
        if v9 and v9:IsA("ModuleScript") then
            return tbl.safeRequire(v9, "table")
        end
        return nil
    end

    local function fn56(arg)
        if flag5 then
            return
        end
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local v9 = v5
        local config = v9 or fn55(ReplicatedStorage, "Config", "Powers")
        v5 = config
        local v10 = v6
        local config2 = v10 or fn55(ReplicatedStorage, "Config", "Materials")
        v6 = config2
        local playerGui = arg:FindFirstChild("PlayerGui")

        if playerGui then
            local v11 = v7
            local inventory = v11 or fn55(playerGui, "Inventory", "Information", "Item", "Sword")
            v7 = inventory
            local v12 = v8
            local inventory2 = v12 or fn55(playerGui, "Inventory", "Information", "Item", "Accessory")
            v8 = inventory2
        end

        if v5 and v6 and v7 and v8 then
            flag5 = true
        end
    end

    local function fn57(arg)
        local v9 = v5
        local v10 = v9 and v5[arg]
        if type(v10) == "table" and type(v10.RareText) == "string" then
            return v10.RareText
        end
        local v11 = v7
        local v12 = v11 and v7[arg]
        local v13 = v12
        if type(v13) == "string" then
            return v13
        end
        local v14 = v8
        local v15 = v14 and v8[arg]
        local v16 = v15
        if type(v16) == "table" and type(v16.Rarity) == "string" then
            return v16.Rarity
        end
        local v17 = v6
        local v18 = v17 and v6[arg]
        local v19 = v18
        if type(v19) == "table" and type(v19.Rarity) == "string" then
            return v19.Rarity
        end
        return "Common"
    end

    local function fn58(arg, arg2, ...)
        local v9 = tbl.valueOf(fn54(arg, ...))
        if v9 == nil then
            return arg2
        end
        return v9
    end

    local function fn59(arg)
        if type(arg) ~= "string" or arg == "" then
            return nil
        end
        local ok, result = pcall(HttpService.JSONDecode, HttpService, arg)
        if not ok then
            return nil
        end
        return result
    end

    local function fn60(arg)
        local tbl19 = {}
        if type(arg) ~= "string" or arg == "" then
            return tbl19
        end

        for match in arg:gmatch("[^,]+") do
            local str = match:gsub("^%s+", ""):gsub("%s+$", "")

            if str ~= "" then
                table.insert(tbl19, str)
            end
        end

        return tbl19
    end

    local function fn61(arg, arg2, arg3)
        local v9 = arg:FindFirstChild(arg.Name .. "Level")
        if not v9 then
            return
        end
        local num = tonumber(v9.Value)
        local n3 = num or -1

        if n3 >= 0 then
            table.insert(arg3, {name = arg.Name, level = n3, category = arg2})
        end
    end

    local function fn62(arg, arg2, arg3)
        if not arg then
            return
        end

        for i, child in ipairs(arg:GetChildren()) do
            fn61(child, arg2, arg3)
        end
    end

    fn10 = function(arg)
        local playerData = arg:WaitForChild("PlayerData", 10)
        if not playerData then
            return {hazeSeasDataOk = false}
        end
        fn56(arg)
        local hazeSeasItems = {}

        for i, v9 in ipairs(fn60(fn58(playerData, "", "CollectedFruits"))) do
            table.insert(hazeSeasItems, {
                name = v9,
                itemType = "Fruit",
                count = 1,
                rarity = fn57(v9),
            })
        end

        local v9 = ipairs
        local v10 = fn59(fn58(playerData, "", "Sword", "OwnedSwords"))
        local tbl19 = v10 or {}

        for k, v11 in v9(tbl19) do
            table.insert(hazeSeasItems, {
                name = v11,
                itemType = "Sword",
                count = 1,
                rarity = fn57(v11),
            })
        end

        for i, v11 in ipairs(fn60(fn58(playerData, "", "Accessories"))) do
            table.insert(hazeSeasItems, {
                name = v11,
                itemType = "Accessory",
                count = 1,
                rarity = fn57(v11),
            })
        end

        local v11 = pairs
        local v12 = fn59(fn58(playerData, "", "StoredItems"))
        local tbl20 = v12 or {}

        for k, v13 in v11(tbl20) do
            local insert = table.insert
            local tbl21 = {name = tostring(k), itemType = "Item"}
            local num = tonumber(v13)
            local count = num or 1
            tbl21.count = count
            tbl21.rarity = fn57(tostring(k))
            insert(hazeSeasItems, tbl21)
        end

        local num = tonumber(fn58(playerData, 0, "Doughnuts"))
        local n3 = num or 0

        if n3 > 0 then
            table.insert(hazeSeasItems, {
                name = "Doughnut",
                itemType = "Material",
                count = n3,
                rarity = fn57("Doughnut"),
            })
        end

        local hazeSeasMastery = {}
        local mastery = playerData:FindFirstChild("Mastery")

        if mastery then
            fn62(mastery:FindFirstChild("Fruit"), "Fruit", hazeSeasMastery)
            fn62(mastery:FindFirstChild("Sword"), "Sword", hazeSeasMastery)

            for i, child in ipairs(mastery:GetChildren()) do
                if child.Name ~= "Fruit" and child.Name ~= "Sword" then
                    fn61(child, "Style", hazeSeasMastery)
                end
            end
        end

        local v13 = fn58(playerData, "", "CurrentSuperPower")
        local v14 = fn58(playerData, "", "Sword", "CurrentSword")
        local tbl21 = {hazeSeasDataOk = true}
        local num2 = tonumber(fn58(playerData, 0, "Currency"))
        local hazeSeasBeli = num2 or 0
        tbl21.hazeSeasBeli = hazeSeasBeli
        local num3 = tonumber(fn58(playerData, 0, "Gems"))
        local hazeSeasGems = num3 or 0
        tbl21.hazeSeasGems = hazeSeasGems
        local num4 = tonumber(fn58(playerData, 0, "Experience", "Level"))
        local hazeSeasLevel = num4 or 0
        tbl21.hazeSeasLevel = hazeSeasLevel
        tbl21.hazeSeasRace = tostring(fn58(playerData, "", "Race"))
        tbl21.hazeSeasFruit = tostring(v13)
        local hazeSeasFruitRarity = v13 ~= "" and fn57(v13) or ""
        tbl21.hazeSeasFruitRarity = hazeSeasFruitRarity
        tbl21.hazeSeasSword = tostring(v14)
        local hazeSeasSwordRarity = v14 ~= "" and fn57(v14) or ""
        tbl21.hazeSeasSwordRarity = hazeSeasSwordRarity
        tbl21.hazeSeasStyle = tostring(fn58(playerData, "", "FightingStyle"))
        tbl21.hazeSeasAccessory = tostring(fn58(playerData, "", "EquippedAccessories"))
        local num5 = tonumber(fn58(playerData, 0, "FlashStepLevel"))
        local hazeSeasFlashStep = num5 or 0
        tbl21.hazeSeasFlashStep = hazeSeasFlashStep
        local num6 = tonumber(fn58(playerData, 0, "GeppoLevel"))
        local hazeSeasGeppo = num6 or 0
        tbl21.hazeSeasGeppo = hazeSeasGeppo
        tbl21.hazeSeasItems = hazeSeasItems
        tbl21.hazeSeasItemsOk = true
        tbl21.hazeSeasMastery = hazeSeasMastery
        local hazeSeasMasteryOk = mastery ~= nil
        tbl21.hazeSeasMasteryOk = hazeSeasMasteryOk
        return tbl21
    end
end

local tbl12 = {
    [13379208636] = true,
    [13379349730] = true,
    [13904207646] = true,
    [14012874501] = true,
    [14638336319] = true,
    [14916516914] = true,
    [14932214603] = true,
    [15030367419] = true,
    [15220308770] = true,
    [15374465998] = true,
    [15824912319] = true,
    [17688739434] = true,
    [112374853034490] = true,
    [126678335159530] = true,
}

local function fn11(arg)
    local characters = workspace:FindFirstChild("Characters")
    local actor = characters and workspace.Characters:FindFirstChild(arg.Name) and workspace.Characters[arg.Name]:FindFirstChild("Actor")

    if not actor then
        local v = workspace:FindFirstChild(arg.Name)
        local actor2 = v and workspace[arg.Name]:FindFirstChild("Actor")
        actor = actor2
    end

    return actor
end

local flag = true

local function fn12(arg)
    local v = fn11(arg)
    if not v or type(run_on_actor) ~= "function" or type(create_comm_channel) ~= "function" then
        return nil
    end
    local v2, v3 = create_comm_channel()
    local v4 = nil

    local connection = v3.Event:Connect(function(arg2)
        v4 = arg2
    end)

    local ok, result = pcall(run_on_actor, v, "\t\tlocal Channel = get_comm_channel(...)\n\t\tlocal Player = game:GetService(\"Players\").LocalPlayer\n\t\tlocal Found\n\t\tlocal Matches = filtergc(\"table\", { Keys = { \"Cache\" } }, false)\n\t\tif type(Matches) == \"table\" then\n\t\t\tfor _, Candidate in next, Matches do\n\t\t\t\tif type(Candidate) == \"table\"\n\t\t\t\t\tand type(Candidate.Cache) == \"table\"\n\t\t\t\t\tand Candidate.Cache.Player == Player\n\t\t\t\t\tand type(Candidate.Cache.Data) == \"table\"\n\t\t\t\tthen\n\t\t\t\t\tFound = Candidate.Cache.Data\n\t\t\t\t\tbreak\n\t\t\t\tend\n\t\t\tend\n\t\tend\n\n\t\tlocal Slot = Player:GetAttribute(\"Slot\")\n\t\tif Slot == nil and Found then\n\t\t\tSlot = Found.Current_Slot\n\t\tend\n\n\t\tChannel:Fire({ Data = Found, Slot = Slot })\n\t", v2)
    local n = 0

    while ok and v4 == nil and n < 2 do
        n = n + task.wait(0.1)
    end

    connection:Disconnect()

    if ok then
        flag = true
    else
        if flag then
            warn("[AOTR] actor read failed", result)
        end

        flag = false
    end

    return v4
end

local tbl13 = {"Blacklisted"}

local function fn13(arg)
    if not arg then
        return nil
    end

    local ok, result = pcall(function()
        return arg.Value
    end)

    if ok and (type(result) == "number" or type(result) == "string" or type(result) == "boolean") then
        return result
    end
    local attribute = arg:GetAttribute("Value")
    if type(attribute) ~= "number" and type(attribute) ~= "string" and type(attribute) ~= "boolean" then
        return nil
    end
    return attribute
end

local function fn14(arg)
    if type(arg) == "boolean" then
        return arg
    end

    if type(arg) == "number" then
        local flag2 = arg ~= 0
        return flag2
    end

    if type(arg) ~= "string" then
        return false
    end
    local str = arg:lower()
    local flag2 = str ~= "" and str ~= "false" and str ~= "0" and str ~= "none"
    return flag2
end

local function fn15(arg)
    local v = nil
    local tbl14 = {}
    local v2 = next

    while true do
        local v3, v4 = v2(tbl13, v)
        if v3 == nil then
            break
        end
        v = v3
        local v5 = arg:FindFirstChild(v4)
        local v6 = fn13(v5)

        if v6 ~= nil and fn14(v6) then
            table.insert(tbl14, {source = v5:GetFullName(), value = v6})
        end

        local attribute = arg:GetAttribute(v4)

        if (type(attribute) == "boolean" or type(attribute) == "string" or type(attribute) == "number") and fn14(attribute) then
            table.insert(tbl14, {source = "Attribute." .. v4, value = attribute})
        end
    end

    return tbl14
end

local function fn16(arg, arg2)
    if type(arg) == "string" then
        return arg
    end

    if type(arg) ~= "table" then
        return tostring(arg2)
    end
    local v = tostring
    local name = arg.Name
    local itemName = name or arg.ItemName or arg.Item or arg.Id or arg.ID or arg.Type or arg2
    return v(itemName)
end

local function fn17(arg)
    if type(arg) == "table" then
        local v = tonumber
        local amount = arg.Amount
        local count = amount or arg.Count or arg.Quantity or arg.Stack
        local v2 = v(count)
        local n = v2 or 1
        return n
    end

    local num = tonumber(arg)
    local n = num or 1
    return n
end

local tbl14 = {{"Modules", "Storage", "Items"}, {"Modules", "Storage"}}
local tbl15 = {"Rarity", "RareText", "Tier", "Grade", "Rank"}
local v = nil

local function fn18(arg)
    local v2 = nil
    if type(arg) ~= "table" then
        return nil
    end
    local v3 = next

    while true do
        local v4, v5 = v3(tbl15, v2)
        if v4 == nil then
            break
        end
        v2 = v4
        local value = rawget(arg, v5)
        if type(value) == "string" and value ~= "" then
            return value
        end
    end

    return nil
end

local function fn19(arg, arg2)
    if type(arg2) == "string" and arg2 ~= "" then
        return arg2
    end

    if type(arg) == "table" then
        local name = arg.Name
        local itemName = name or arg.ItemName or arg.Item or arg.DisplayName
        if itemName ~= nil then
            return tostring(itemName)
        end
    end

    return tostring(arg2)
end

local function fn20(arg, arg2)
    local v2 = nil
    if type(arg) ~= "table" then
        return
    end
    local v3 = next

    while true do
        local v4, v5 = v3(arg, v2)
        if v4 == nil then
            break
        end
        v2 = v4

        if type(v5) == "table" then
            local v6 = fn18(v5)

            if v6 then
                local v7 = fn19(v5, v4)

                if arg2[v7] == nil then
                    arg2[v7] = v6
                end
            end
        end
    end
end

local v2 = nil

local function fn21()
    local v3 = nil
    if v2 then
        return v2
    end
    local tbl16 = {}
    local v4 = tbl.findPath(game:GetService("ReplicatedStorage"), {"Modules", "Storage", "Families"})

    if v4 and v4:IsA("ModuleScript") then
        local ok, result = pcall(require, v4)

        if ok and type(result) == "table" then
            local v5 = next
            local v6 = result

            while true do
                local v7, v8 = v5(v6, v3)
                if v7 == nil then
                    break
                end
                v3 = v7

                if type(v7) == "string" and type(v8) == "table" then
                    local v9 = next

                    for k in v9, v8, nil do
                        if type(k) == "string" then
                            tbl16[k] = v7
                        end
                    end

                    v3 = v7
                end
            end
        end
    end

    v2 = tbl16
    return tbl16
end

local function fn22()
    local v3 = nil
    if v then
        return v
    end
    local tbl16 = {}
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local v4 = next
    local v5 = tbl14

    while true do
        local v6, v7 = v4(v5, v3)
        if v6 == nil then
            break
        end
        v3 = v6
        local v8 = tbl.findPath(ReplicatedStorage, v7)

        if v8 then
            local tbl17 = {}

            if v8:IsA("ModuleScript") then
                table.insert(tbl17, v8)
            else
                local ok, result = pcall(v8.GetDescendants, v8)

                if ok then
                    local v9 = next

                    for k, v10 in v9, result, nil do
                        if v10:IsA("ModuleScript") then
                            table.insert(tbl17, v10)
                        end
                    end

                    v3 = v6
                end
            end

            local v9 = nil
            local v10 = next
            local v11 = tbl17

            while true do
                local v12, v13 = v10(v11, v9)
                if v12 == nil then
                    break
                end
                v9 = v12
                local ok, result = pcall(require, v13)

                if ok and type(result) == "table" then
                    fn20(result, tbl16)
                    local v14 = next

                    for k, v15 in v14, result, nil do
                        fn20(v15, tbl16)
                    end

                    v9 = v12
                end
            end
        end
    end

    v = tbl16
    return tbl16
end

local v3 = nil
local flag2 = false

local function fn23()
    local v4 = nil
    if v3 then
        return v3, flag2
    end
    local tbl16 = {}
    local ok, result = pcall(fn22)

    if ok and type(result) == "table" then
        local v5 = next

        while true do
            local v6, v7 = v5(result, v4)
            if v6 == nil then
                break
            end
            v4 = v6
            tbl16[v6] = v7
        end

        v4 = nil
    end

    local flag3 = next(tbl16) ~= nil
    local ok2, result2 = pcall(fn21)

    if ok2 and type(result2) == "table" then
        local v5 = next

        while true do
            local v6, v7 = v5(result2, v4)
            if v6 == nil then
                break
            end
            v4 = v6

            if tbl16[v6] == nil then
                tbl16[v6] = v7
            end
        end
    end

    v3 = tbl16
    flag2 = flag3
    return tbl16, flag3
end

local function fn24(arg)
    local v4 = nil
    local tbl16 = {}
    if type(arg) ~= "table" then
        return tbl16, false, false
    end
    local v5, v6 = fn23()
    local v7 = next
    local v8 = arg

    while true do
        local v9, v10 = v7(v8, v4)
        if v9 == nil then
            break
        end
        v4 = v9

        if type(v10) == "table" then
            local v11 = next

            for k, v12 in v11, v10, nil do
                local v13 = fn16(v12, k)
                local insert = table.insert

                local tbl17 = {
                    name = v13,
                    category = tostring(v9),
                    count = fn17(v12),
                }

                local v14 = fn18(v12)
                local v15 = v14 or v5[v13]
                tbl17.rarity = v15
                insert(tbl16, tbl17)
            end

            v4 = v9
        end
    end

    return tbl16, true, v6
end

local tbl16 = {
    "Thunder Spear - Base",
    "Thunder Spear - Thruster",
    "Thunder Spear - Handle",
}

local function fn25(arg, arg2)
    local v4 = nil
    local flag3 = arg.Has_Spears ~= nil
    local tbl17 = {}
    local v5 = next

    while true do
        local v6, v7 = v5(arg2, v4)
        if v6 == nil then
            break
        end
        v4 = v6
        tbl17[v7.name] = true
    end

    local v6 = nil
    local tbl18 = {}
    local v7 = next

    while true do
        local v8, v9 = v7(tbl16, v6)
        if v8 == nil then
            break
        end
        v6 = v8

        if tbl17[v9] then
            table.insert(tbl18, v9)
        end
    end

    local tbl19 = {unlocked = flag3, parts = tbl18}
    local complete = flag3 or #tbl16 <= #tbl18
    tbl19.complete = complete
    return tbl19
end

local function fn26(arg)
    local v4 = fn15(arg)
    local aotShadowBanned = #v4 > 0
    local v5 = fn12(arg)
    local data = v5 and v5.Data

    if type(data) ~= "table" then
        return {
            aotOk = false,
            aotShadowBanned = aotShadowBanned,
            aotShadowBanEvidence = v4,
        }
    end

    local slot = v5.Slot
    local slots = data.Slots
    local flag3 = type(slots) == "table" and slot ~= nil and slots[slot] or nil

    if type(flag3) == "table" then
        local progression = flag3.Progression
        local currency = flag3.Currency
        local v6, v7, v8 = fn24(flag3.Inventory)
        local v9 = fn25(flag3, v6)
        local tbl17 = {aotOk = true, aotSlot = tostring(slot)}
        local aotLevel = type(progression) == "table" and tonumber(progression.Level) or nil
        tbl17.aotLevel = aotLevel
        local aotPrestige = type(progression) == "table" and tonumber(progression.Prestige) or nil
        tbl17.aotPrestige = aotPrestige
        local aotGold = type(currency) == "table" and tonumber(currency.Gold) or nil
        tbl17.aotGold = aotGold
        local aotGems = type(currency) == "table" and tonumber(currency.Gems) or nil
        tbl17.aotGems = aotGems
        tbl17.aotSpins = tonumber(data.Extra)
        tbl17.aotItems = v6
        tbl17.aotItemsOk = v7
        tbl17.aotRarityOk = v8
        tbl17.aotShadowBanned = aotShadowBanned
        tbl17.aotShadowBanEvidence = v4
        tbl17.aotThunderSpearUnlocked = v9.unlocked
        tbl17.aotThunderSpearComplete = v9.complete
        tbl17.aotThunderSpearParts = v9.parts
        return tbl17
    end

    local tbl17 = {aotOk = false}
    local aotSlot = slot and tostring(slot) or nil
    tbl17.aotSlot = aotSlot
    tbl17.aotShadowBanned = aotShadowBanned
    tbl17.aotShadowBanEvidence = v4
    return tbl17
end

local tbl17 = {
    [16732694052] = true,
    [17800150007] = true,
    [70451556031302] = true,
    [72907489978215] = true,
    [85537329004957] = true,
    [99519129453387] = true,
    [105044186406168] = true,
    [106011698424775] = true,
    [112780263016678] = true,
    [131716211654599] = true,
}

local tbl18 = {}

local function fn27(arg)
    local v4 = nil
    local v5 = tbl18[arg]
    if v5 then
        return v5
    end
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local ok, result = pcall(ReplicatedStorage.GetDescendants, ReplicatedStorage)
    if not ok then
        return nil
    end
    local v6 = next

    while true do
        local v7, v8 = v6(result, v4)
        if v7 == nil then
            break
        end
        v4 = v7
        if v8:IsA("ModuleScript") and v8.Name == arg then
            tbl18[arg] = v8
            return v8
        end
    end

    return nil
end

local function fn28(arg, arg2)
    local leaderstats = arg:FindFirstChild("leaderstats")
    local v4 = leaderstats and leaderstats:FindFirstChild(arg2)
    if v4 and v4:IsA("ValueBase") then
        return v4.Value
    end
    return nil
end

local function fn29(arg)
    if arg == nil then
        return nil
    end
    local str = tostring(arg):gsub("%s*[Cc]%$%s*$", ""):gsub(",", ""):gsub("[^%d%.%-]", "")
    return tonumber(str)
end

local function fn30(arg)
    local ok, result = pcall(function()
        return arg.PlayerGui.hud.safezone.equipment.Header.Complete.Text
    end)

    if ok and result then
        return tonumber(result:match("(%d+)"))
    end
    return nil
end

local function fn31()
    local legacyLocalPlayerData = fn27("legacyLocalPlayerData")
    if not legacyLocalPlayerData then
        return nil
    end
    local ok, result = pcall(require, legacyLocalPlayerData)
    if not ok or not result or type(result.fetch) ~= "function" then
        return nil
    end
    local ok2, result2 = pcall(result.fetch)
    if ok2 and result2 then
        return result2
    end
    return nil
end

local function fn32(arg)
    local stats = arg and arg:FindFirstChild("Stats")
    local rod = stats and stats:FindFirstChild("rod")
    local str = rod and tostring(rod.Value) or nil
    return str
end

local function fn33(arg)
    local v4 = nil
    local tbl19 = {}
    local flag3 = false
    local v5 = tbl.requirePath(game:GetService("ReplicatedStorage"), {"client", "legacyControllers", "DataController"})

    if v5 then
        local ok, result = pcall(function()
            return v5.PlayerDataReplicator.Data.Rods
        end)

        if ok and type(result) == "table" then
            flag3 = true
            local v6 = next

            while true do
                local v7, v8 = v6(result, v4)
                if v7 == nil then
                    break
                end
                v4 = v7
                local flag4 = type(v8) == "table"
                local insert = table.insert
                local tbl20 = {name = v7}
                local equipped = arg == v7
                tbl20.equipped = equipped
                local favorited = flag4 and v8.favorited == true
                tbl20.favorited = favorited
                insert(tbl19, tbl20)
            end
        end
    end

    return tbl19, flag3
end

local function fn34(arg)
    local v4 = fn32(fn31())
    local v5, v6 = fn33(v4)
    local v7 = fn29(fn28(arg, "C$"))
    local tbl19 = {fischDataOk = true}
    local num = tonumber(fn28(arg, "Level"))
    local fischLevel = num or 0
    tbl19.fischLevel = fischLevel
    local fischCash = v7 and v7 >= 0 and math.floor(v7) or 0
    tbl19.fischCash = fischCash
    tbl19.fischPercent = fn30(arg)
    tbl19.fischEquippedRod = v4
    tbl19.fischRods = v5
    tbl19.fischRodsOk = v6
    return tbl19
end

local tbl19 = {[107653945083776] = true, [133623616308412] = true}

local function fn35()
    local v4 = tbl.safeRequire(tbl.findLoadedModule("DataServiceClient"), "table")
    if v4 and type(v4.get) == "function" then
        return v4
    end
    return nil
end

local tbl20 = {"Gold", "Luck", "Slots", "Inventory"}

local function fn36(arg)
    local v4 = nil
    if not arg then
        return nil
    end
    local v5 = tbl.safeRequire(tbl.findLoadedModule("UpgradesInfo"), "table")
    if not v5 or type(v5.GetDisplayLevel) ~= "function" then
        return nil
    end
    local ok, result = pcall(arg.get, arg, "Upgrades")
    if not ok or type(result) ~= "table" then
        return nil
    end
    local tbl21 = {}
    local v6 = next

    while true do
        local v7, v8 = v6(tbl20, v4)
        if v7 == nil then
            break
        end
        v4 = v7
        local v9 = result[v8]

        if v9 ~= nil then
            local ok2, result2 = pcall(v5.GetDisplayLevel, v8, v9)
            local flag3 = ok2 and type(result2) == "number" and result2 or nil
            tbl21[v8] = flag3
        end
    end

    return tbl21
end

local function fn37(arg)
    local v4 = nil
    if not arg then
        return nil
    end
    local ok, result = pcall(arg.get, arg, "Items")
    if not ok or type(result) ~= "table" then
        return nil
    end
    local tbl21 = {}
    local v5 = next

    while true do
        local v6, v7 = v5(result, v4)
        if v6 == nil then
            break
        end
        v4 = v6

        if type(v7) == "table" and v7.Name then
            local insert = table.insert
            local tbl22 = {name = tostring(v7.Name)}
            local num = tonumber(v7.amount)
            local amount = num or 1
            tbl22.amount = amount
            insert(tbl21, tbl22)
        end
    end

    return tbl21
end

local function fn38(arg)
    local v4 = nil
    if not arg then
        return nil
    end
    local ok, result = pcall(arg.get, arg, "Inventory")
    if not ok or type(result) ~= "table" then
        return nil
    end
    local tbl21 = {}
    local tbl22 = {}
    local v5 = next

    while true do
        local v6, v7 = v5(result, v4)
        if v6 == nil then
            break
        end
        v4 = v6

        if type(v7) == "table" and v7.Name then
            local str = tostring(v7.Name)
            local mutation = v7.Mutation
            local str2 = mutation and tostring(v7.Mutation) or nil
            local num = tonumber(v7.Level)
            local n = num or 1
            local str3 = str2 or ""
            local str4 = str .. "|" .. str3 .. "|" .. n

            if not tbl21[str4] then
                tbl21[str4] = {name = str, mutation = str2, level = n, count = 0}
                table.insert(tbl22, str4)
            end

            tbl21[str4].count = tbl21[str4].count + 1
        end
    end

    local v6 = nil
    local tbl23 = {}
    local v7 = next

    while true do
        local v8, v9 = v7(tbl22, v6)
        if v8 == nil then
            break
        end
        v6 = v8
        table.insert(tbl23, tbl21[v9])
    end

    return tbl23
end

local function fn39(arg)
    local v4 = nil
    if not arg then
        return nil
    end
    local ok, result = pcall(arg.get, arg, "Equipped")
    if not ok or type(result) ~= "table" then
        return nil
    end
    local tbl21 = {}
    local v5 = next

    while true do
        local v6, v7 = v5(result, v4)
        if v6 == nil then
            break
        end
        v4 = v6

        if type(v7) == "table" and v7.Name then
            local insert = table.insert
            local tbl22 = {name = tostring(v7.Name)}
            local mutation = v7.Mutation
            local mutation2 = mutation and tostring(v7.Mutation) or nil
            tbl22.mutation = mutation2
            local num = tonumber(v7.Level)
            local level = num or 1
            tbl22.level = level
            local num2 = tonumber(v7.Slot)
            local slot = num2 or 0
            tbl22.slot = slot
            insert(tbl21, tbl22)
        end
    end

    table.sort(tbl21, function(arg2, arg3)
        local flag3 = arg2.slot < arg3.slot
        return flag3
    end)

    return tbl21
end

local valueOf = tbl.valueOf

local function fn40(arg, arg2)
    return tbl.findPath(arg, {"leaderstats", arg2})
end

local function fn41(arg, arg2)
    local v4 = valueOf(fn40(arg2, "Gold"))
    if v4 ~= nil then
        return tonumber(v4)
    end

    if arg then
        local ok, result = pcall(arg.get, arg, "Gold")
        if ok and type(result) == "number" then
            return result
        end
    end

    return nil
end

local function fn42(arg, arg2)
    if arg then
        local ok, result = pcall(arg.get, arg, "Profile")

        if ok and type(result) == "table" and result.HighestWave ~= nil then
            local num = tonumber(result.HighestWave)
            if num then
                return num
            end
        end
    end

    local v4 = valueOf(fn40(arg2, "Waves"))
    local num = v4 and tonumber(v4) or nil
    return num
end

local function fn43(arg)
    local ok, result = pcall(function()
        return arg.PlayerGui.MainUI.Frames.FactionQuest.Frame.Main.Quest.Currency.Gem.Amount
    end)

    if not ok or not result then
        return nil
    end
    local num = tonumber(valueOf(result))
    local v4 = num

    if not num then
        local v5 = tonumber
        local text = result.Text
        local match = text and result.Text:match("%-?[%d%.]+")
        v4 = v5(match)
    end

    return v4
end

local function fn44(arg)
    local v4 = fn35()

    return {
        raDataOk = true,
        raGold = fn41(v4, arg),
        raMaxWave = fn42(v4, arg),
        raGem = fn43(arg),
        raUpgrades = fn36(v4),
        raItems = fn37(v4),
        raOwnedUnits = fn38(v4),
        raEquippedUnits = fn39(v4),
    }
end

local tbl21 = {
    [4996049426] = true,
    [5552815761] = true,
    [6485508364] = true,
    [7785334488] = true,
    [11256921068] = true,
    [11886211138] = true,
    [14657358202] = true,
    [17411952648] = true,
}

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local function fn45()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local server = remotes and remotes:FindFirstChild("Server")
    if not server or not server:IsA("RemoteFunction") then
        return nil
    end

    local ok, result = pcall(function()
        return server:InvokeServer("Data", "EXP")
    end)

    if ok and result ~= nil then
        return tonumber(result)
    end
    return nil
end

local function fn46(arg, arg2)
    local playerGui = arg:FindFirstChildOfClass("PlayerGui")
    local hud = playerGui and playerGui:FindFirstChild("HUD")
    local bottomFrame = hud and hud:FindFirstChild("BottomFrame")
    local currencyList = bottomFrame and bottomFrame:FindFirstChild("CurrencyList")
    local v4 = currencyList and currencyList:FindFirstChild(arg2)
    local amount = v4 and v4:FindFirstChild("Amount")
    if not amount or not amount:IsA("TextLabel") and not amount:IsA("TextButton") then
        return 0
    end
    local num = tonumber(amount.Text:gsub(",", ""))
    local n = num or 0
    return n
end

local function fn47(arg)
    local money = arg:FindFirstChild("Money")
    if not money or not money:IsA("ValueBase") then
        return fn46(arg, "Coins")
    end
    local num = tonumber(money.Value)
    local n = num or 0
    return n
end

local function fn48(arg)
    local tbl22 = {astdDataOk = true}
    local v4 = fn45()
    local astdLevel = v4 or 0
    tbl22.astdLevel = astdLevel
    tbl22.astdGem = fn46(arg, "Gem")
    tbl22.astdGold = fn47(arg)
    tbl22.astdStardust = fn46(arg, "Stardust")
    return tbl22
end

local tbl22 = {[107778070777162] = true, [133470009013038] = true}
local findPath = tbl.findPath

local function fn49(arg)
    return tbl.requirePath(game:GetService("ReplicatedStorage"), arg)
end

local v4 = nil

local function fn50()
    local v5 = nil
    if v4 then
        return v4
    end
    local v6 = fn49({"Data", "Assets"})
    local directory = type(v6) == "table" and v6.Directory or nil
    local tbl23 = {}

    if type(v6) == "table" and type(v6.ByRarity) == "table" then
        local v7 = next
        local byRarity = v6.ByRarity

        while true do
            local v8, v9 = v7(byRarity, v5)
            if v8 == nil then
                break
            end
            v5 = v8

            if type(v9) == "table" then
                local v10 = next

                for k in v10, v9, nil do
                    tbl23[k] = v8
                end

                v5 = v8
            end
        end
    end

    local tbl24 = {
        SaveModule = fn49({"Shared", "Save"}),
        AssetEarnings = fn49({"Shared", "Util", "AssetEarnings"}),
        AssetItems = fn49({"Shared", "Util", "AssetItems"}),
        EggState = fn49({"Client", "EggState"}),
        EggRecords = fn49({"Shared", "Util", "EggRecords"}),
        BasesModule = fn49({"Data", "Bases"}),
        TreadmillsModule = fn49({"Data", "Treadmills"}),
        RemotesModule = fn49({"Shared", "Remotes"}),
        AssetsDirectory = directory,
        RarityByCategory = tbl23,
    }

    if tbl24.SaveModule and tbl24.AssetsDirectory and tbl24.AssetItems and tbl24.EggState and tbl24.EggRecords and tbl24.BasesModule then
        v4 = tbl24
    end

    return tbl24
end

local function fn51(arg, arg2)
    local v5 = arg and arg2 and arg[arg2]
    local displayName = v5 and type(v5.Egg) == "table" and v5.Egg.DisplayName
    if type(displayName) == "string" and displayName ~= "" then
        return displayName
    end
    return tostring(arg2)
end

local function fn52(arg, arg2)
    local n = arg and tonumber(arg.ModelWeight) or 0
    local max = math.max
    local num = tonumber(arg2)
    local n2 = num or 0
    return n * max(n2, 0) ^ 3
end

local function fn53(arg)
    local v5 = nil
    local tbl23 = {}
    if type(arg) ~= "table" then
        return tbl23
    end
    local v6 = next

    while true do
        local v7, v8 = v6(arg, v5)
        if v7 == nil then
            break
        end
        v5 = v7

        if type(v8) == "string" and v8 ~= "" and v8 ~= "None" then
            table.insert(tbl23, v8)
        end
    end

    return tbl23
end

local function fn54(arg, arg2)
    if not arg.AssetItems or type(arg.AssetItems.Decode) ~= "function" then
        return nil
    end
    local ok, result = pcall(arg.AssetItems.Decode, arg2)
    if ok and type(result) == "table" then
        return result
    end
    return nil
end

local function fn55(arg)
    if type(arg.AssetCategory) ~= "string" or type(arg.AssetScale) ~= "number" then
        return nil
    end
    local tbl23 = {Category = arg.AssetCategory, Scale = arg.AssetScale}
    local mutations = type(arg.Mutations) == "table" and arg.Mutations or {}
    tbl23.Mutations = mutations
    tbl23.BaseMutation = arg.BaseMutation
    tbl23.EyeColor = arg.AssetEyeColor
    tbl23.ColorSeed = arg.AssetColorSeed
    tbl23.ColorIndex = arg.AssetColorIndex
    tbl23.Gender = arg.AssetGender
    tbl23.Personality = arg.AssetPersonality
    tbl23.HasBeenFirstPlaced = true
    return tbl23
end

local function fn56(arg, arg2, arg3)
    if not arg2 or not arg.AssetEarnings or type(arg.AssetEarnings.LiveRatePerSecond) ~= "function" then
        return nil
    end
    local v5 = pcall
    local liveRatePerSecond = arg.AssetEarnings.LiveRatePerSecond
    local gamepasses = arg3 and arg3.Gamepasses or nil
    local products = arg3 and arg3.Products or nil
    local v6, v7 = v5(liveRatePerSecond, arg2, gamepasses, products)
    local flag3 = v6 and type(v7) == "number" and v7 or nil
    return flag3
end

local function fn57(arg, arg2, arg3, arg4)
    local v5 = fn52(arg4, arg2.AssetScale)
    local v6 = fn53(arg2.Mutations)
    local num = arg4 and tonumber(arg4.EarningRate) or nil
    local v7 = fn56(arg, fn55(arg2), arg3)
    local v8 = v7 or num
    return v8, v5, v6
end

local function fn58(arg, arg2)
    local v5 = nil
    if not arg.AssetItems or type(arg2) ~= "table" or type(arg2.Inventory) ~= "table" then
        return nil, nil
    end
    local tbl23 = {}
    local tbl24 = {}
    local tbl25 = {}
    local v6 = next
    local equippedAssets = arg2.EquippedAssets
    local tbl26 = equippedAssets or {}

    while true do
        local v7, v8 = v6(tbl26, v5)
        if v7 == nil then
            break
        end
        v5 = v7
        tbl25[v8] = true
    end

    local v7 = nil
    local v8 = next
    local inventory = arg2.Inventory

    while true do
        local v9, v10 = v8(inventory, v7)
        if v9 == nil then
            break
        end
        v7 = v9
        local v11 = fn54(arg, v10)

        if v11 then
            local category = v11.Category
            local assetsDirectory = arg.AssetsDirectory
            local v12 = assetsDirectory and arg.AssetsDirectory[category]
            local v13 = fn56(arg, v11, arg2)
            local tbl27 = {uid = tostring(v9)}
            local category2 = category and tostring(category) or nil
            tbl27.category = category2
            local displayName = v12 and v12.DisplayName ~= "" and v12.DisplayName or category
            tbl27.name = displayName
            tbl27.weight = fn52(v12, v11.Scale)
            local mutations = type(v11.Mutations) == "table" and v11.Mutations or {}
            tbl27.mutations = mutations
            local v14 = category and arg.RarityByCategory[category] or nil
            tbl27.rarity = v14
            tbl27.rate = v13

            if tbl25[v9] then
                table.insert(tbl23, tbl27)
            else
                table.insert(tbl24, tbl27)
            end
        end
    end

    return tbl23, tbl24
end

local function fn59(arg, arg2, arg3)
    local v5 = nil
    if not arg.EggState or type(arg.EggState.ReadOwnerEggs) ~= "function" or not arg.EggRecords then
        return nil, nil
    end
    local ok, result = pcall(arg.EggState.ReadOwnerEggs, arg2)
    if not ok or type(result) ~= "table" then
        return nil, nil
    end
    local tbl23 = {}
    local tbl24 = {}
    local playerByUserId = game:GetService("Players"):GetPlayerByUserId(arg2)
    local serverTimeNow = workspace:GetServerTimeNow()
    local v6 = next

    while true do
        local v7, v8 = v6(result, v5)
        if v7 == nil then
            break
        end
        v5 = v7
        local v9 = fn51(arg.AssetsDirectory, v8.AssetCategory)
        local assetCategory = v8.AssetCategory
        local str = assetCategory and tostring(v8.AssetCategory) or nil
        local assetsDirectory = arg.AssetsDirectory
        local assetCategory2 = assetsDirectory and v8.AssetCategory and arg.AssetsDirectory[v8.AssetCategory]
        local v10 = str and arg.RarityByCategory[str] or nil
        local v11, v12, v13 = fn57(arg, v8, arg3, assetCategory2)

        if v8.Placement == nil then
            table.insert(tbl24, {
                uid = tostring(v7),
                category = str,
                name = v9,
                rate = v11,
                rarity = v10,
                weight = v12,
                mutations = v13,
            })
        else
            local growthSpeedMultiplier = v8.GrowthSpeedMultiplier
            local ok2, result2 = pcall(arg.EggRecords.CurrentNightCredit, v8, serverTimeNow, growthSpeedMultiplier)
            local v14 = ok2 and result2 or nil
            local v15 = v14
            local ok3, result3 = pcall(arg.EggRecords.GrowthAlpha, v8, serverTimeNow, growthSpeedMultiplier, v15, playerByUserId)
            local flag3 = ok3 and result3 ~= nil and result3 >= 1
            local n = 0

            if not flag3 then
                local ok4, result4 = pcall(arg.EggRecords.GrowthSecondsRemaining, v8, serverTimeNow, growthSpeedMultiplier, v15, playerByUserId)
                local n2 = ok4 and type(result4) == "number" and result4 or 0
                n = n2
            end

            table.insert(tbl23, {
                uid = tostring(v7),
                category = str,
                name = v9,
                rate = v11,
                rarity = v10,
                weight = v12,
                mutations = v13,
                ready = flag3,
                remainingSeconds = math.floor(n),
            })
        end
    end

    return tbl23, tbl24
end

local function fn60(arg, arg2)
    local baseUpgradeLevel = arg2 and type(arg2.BaseUpgradeLevel) == "number" and arg2.BaseUpgradeLevel or 0
    if not arg.BasesModule then
        return baseUpgradeLevel, nil, nil, nil
    end
    local ok, result = pcall(arg.BasesModule.GetAssetEquipCapacity, baseUpgradeLevel)
    local bases = arg.BasesModule.BASES
    local v5 = bases and arg.BasesModule.BASES[baseUpgradeLevel + 1]
    local flag3 = ok and type(result) == "number" and result or nil
    local cost = v5 and type(v5.Cost) == "number" and v5.Cost or nil
    local maxAssets = v5 and type(v5.MaxAssets) == "number" and v5.MaxAssets or nil
    return baseUpgradeLevel, flag3, cost, maxAssets
end

local function fn61(arg, arg2)
    local treadmillUpgradeLevel = arg2 and type(arg2.TreadmillUpgradeLevel) == "number" and arg2.TreadmillUpgradeLevel or 0
    if not arg.TreadmillsModule or type(arg.TreadmillsModule.GetByUpgradeLevel) ~= "function" then
        return treadmillUpgradeLevel, nil
    end
    local v5 = arg.TreadmillsModule.GetByUpgradeLevel(treadmillUpgradeLevel + 1)
    local price = v5 and type(v5.Price) == "number" and v5.Price or nil
    return treadmillUpgradeLevel, price
end

local function fn62(arg)
    local v5 = tbl.valueOf(arg:FindFirstChild("Speed"))
    local flag3 = type(v5) == "number" and v5 or nil
    return flag3
end

local v5 = nil
local n = 0

local function fn63(arg)
    local v6 = findPath(game:GetService("ReplicatedStorage"), {"Packages", "Networking"})
    local rfScrambleRequest = v6 and v6:FindFirstChild("RF/Scramble/Request")
    if rfScrambleRequest and rfScrambleRequest:IsA("RemoteFunction") then
        return rfScrambleRequest
    end

    local ok, result = pcall(function()
        local remotesModule = arg.RemotesModule
        local request_ = remotesModule and arg.RemotesModule.Scramble and arg.RemotesModule.Scramble.Request or nil
        return request_
    end)

    local v7 = ok and result or nil
    return v7
end

local function fn64(arg)
    if v5 ~= nil and os.clock() - n < 20 then
        return v5
    end
    local v6 = fn63(arg)
    if v6 == nil then
        return v5
    end

    local ok, result = pcall(function()
        return v6:InvokeServer("Snapshot")
    end)

    if not ok or type(result) ~= "table" then
        return v5
    end
    local snapshot = type(result.Snapshot) == "table" and result.Snapshot or result
    local state = type(snapshot.State) == "table" and snapshot.State or snapshot
    local num = tonumber(state.Samples)

    if num then
        v5 = num
        n = os.clock()
    end

    local v7 = num or v5
    return v7
end

local function fn65(arg)
    local v6 = fn50()
    local flag3 = false
    local v7 = nil

    if v6.SaveModule then
        if type(v6.SaveModule.Await) == "function" then
            local ok, result = pcall(v6.SaveModule.Await, arg)
            flag3 = ok
            v7 = result
        elseif type(v6.SaveModule.Peek) == "function" then
            local ok, result = pcall(v6.SaveModule.Peek, arg)
            flag3 = ok
            v7 = result
        end
    end

    local leaderstats = arg:FindFirstChild("leaderstats")
    if not flag3 or type(v7) ~= "table" or not v6.AssetsDirectory or not leaderstats or arg.Parent == nil then
        return {stealDataOk = false}
    end
    local v8, v9 = fn58(v6, v7)
    local v10, v11 = fn59(v6, arg.UserId, v7)
    local v12, v13, v14, v15 = fn60(v6, v7)
    local v16, v17 = fn61(v6, v7)
    local tbl23 = {stealDataOk = true}
    local money = type(v7.Money) == "number" and v7.Money or 0
    tbl23.stealMoney = money
    local bossTokens = type(v7.BossTokens) == "number" and v7.BossTokens or 0
    tbl23.stealBossTokens = bossTokens
    tbl23.stealSamples = fn64(v6)
    tbl23.stealSpeed = fn62(leaderstats)
    tbl23.stealPenLevel = v12
    tbl23.stealPenMaxAssets = v13
    tbl23.stealPenNextCost = v14
    tbl23.stealPenNextMaxAssets = v15
    tbl23.stealTreadmillLevel = v16
    tbl23.stealTreadmillNextCost = v17
    tbl23.stealEquippedPets = v8
    tbl23.stealBagPets = v9
    tbl23.stealGrowingEggs = v10
    tbl23.stealBagEggs = v11
    return tbl23
end

local tbl23 = {
    [116173040971120] = true,
    [129932912185311] = true,
    [135941552414666] = true,
}

local findPath2 = tbl.findPath

local function fn66(arg)
    return tbl.requirePath(game:GetService("ReplicatedStorage"), arg)
end

local function fn67()
    local v6 = fn66({"Modules", "GlobalTables"})
    local playerData = v6 and v6.PlayerData
    if playerData and next(playerData) ~= nil then
        return playerData
    end
    local v7 = findPath2(game:GetService("ReplicatedStorage"), {"Remotes", "DataRemotes", "DataFunction"})
    if not v7 then
        return nil
    end

    local ok, result = pcall(function()
        return v7:InvokeServer("GetPlayerData")
    end)

    local v8 = ok and result or nil
    return v8
end

local function fn68(arg, arg2)
    local inventory = arg.Inventory
    local currency = inventory and arg.Inventory.Currency
    local flag3 = type(currency) == "table" and currency[arg2] or nil
    local flag4 = type(flag3) == "number" and flag3 or nil
    return flag4
end

local function fn69(arg, arg2, arg3)
    local v6 = nil
    local inventory = arg.Inventory
    local towers = inventory and arg.Inventory.Towers
    local tbl24 = {}
    if type(towers) ~= "table" then
        return tbl24
    end
    local tbl25 = {}

    if type(arg.EquippedTowers) == "table" then
        local v7 = next
        local equippedTowers = arg.EquippedTowers

        while true do
            local v8, v9 = v7(equippedTowers, v6)
            if v8 == nil then
                break
            end
            v6 = v8

            if type(v9) == "string" then
                tbl25[v9] = true
            end
        end

        v6 = nil
    end

    local v7 = next

    while true do
        local v8, v9 = v7(towers, v6)
        if v8 == nil then
            break
        end
        v6 = v8

        if type(v9) == "table" then
            local name = v9.Name
            local v10 = arg2 and name and arg2[name] or nil
            local rarity = v10 and v10.Rarity or nil
            local v11 = nil

            if arg3 and rarity then
                local v12 = pcall
                local getTowerLevelFromExp = arg3.GetTowerLevelFromExp
                local num = tonumber(v9.Exp)
                local n2 = num or 0
                local v13, v14 = v12(getTowerLevelFromExp, n2, rarity)

                if v13 and type(v14) == "number" then
                    v11 = v14
                end
            end

            local trait = v9.Trait
            local traitsInfo = arg3 and arg3.TraitsInfo and trait and arg3.TraitsInfo[trait] or nil
            local insert = table.insert
            local tbl26 = {uuid = tostring(v8)}
            local category = name and tostring(name) or nil
            tbl26.category = category
            local displayName = v10 and v10.DisplayName or name
            tbl26.name = displayName
            tbl26.rarity = rarity
            tbl26.level = v11
            local displayName2 = traitsInfo and traitsInfo.DisplayName or trait
            tbl26.trait = displayName2
            local rarity2 = traitsInfo and traitsInfo.Rarity or nil
            tbl26.traitRarity = rarity2
            local shiny = v9.Shiny == true
            tbl26.shiny = shiny
            local equipped = tbl25[v8] == true
            tbl26.equipped = equipped
            insert(tbl24, tbl26)
        end
    end

    return tbl24
end

local function fn70(arg)
    local v6 = fn67()
    if not v6 then
        return {aoDataOk = false}
    end
    local v7 = fn66({"Modules", "TowerInfo"})
    local v8 = fn66({"Modules", "CalculateStuff"})
    local num = tonumber(v6.Exp)
    local n2 = num or 0
    local v9 = nil

    if v8 then
        local ok, result = pcall(v8.GetPlayerLevelFromExp, n2)

        if ok and type(result) == "number" then
            v9 = result
        end
    end

    return {
        aoDataOk = true,
        aoLevel = v9,
        aoGems = fn68(v6, "Gems"),
        aoGold = fn68(v6, "Gold"),
        aoTraitReroll = fn68(v6, "TraitReroll"),
        aoUnits = fn69(v6, v7, v8),
    }
end

local tbl24 = {
    [77649408247578] = true,
    [85776757589518] = true,
    [115445507767090] = true,
}

local function fn71(arg, arg2)
    local leaderstats = arg:FindFirstChild("leaderstats")
    local v6 = leaderstats and leaderstats:FindFirstChild(arg2)
    local value = v6 and v6.Value or nil
    return value
end

local function fn72(arg)
    local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("remotes")
    local reloadInvy = remotes and remotes:FindFirstChild("reloadInvy")
    if not reloadInvy then
        return nil
    end

    local ok, result = pcall(function()
        return reloadInvy:InvokeServer()
    end)

    if not ok or type(result) ~= "table" or type(result.weapons) ~= "table" then
        return nil
    end
    local tbl25 = {}

    for k, weapon in pairs(result.weapons) do
        if type(weapon) == "table" then
            local insert = table.insert
            local tbl26 = {uuid = tostring(k)}
            local name = weapon.name
            local name2 = name and tostring(weapon.name) or nil
            tbl26.name = name2
            local rarity = weapon.rarity
            local rarity2 = rarity and tostring(weapon.rarity) or nil
            tbl26.rarity = rarity2
            local equipped = weapon.equipped == true
            tbl26.equipped = equipped
            insert(tbl25, tbl26)
        end
    end

    return tbl25
end

local function fn73(arg)
    local level = fn71(arg, "Level")
    if level == nil then
        return {dqrDataOk = false}
    end
    local tbl25 = {dqrDataOk = true, dqrLevel = level}
    local gold = fn71(arg, "Gold")
    local dqrGold = gold or 0
    tbl25.dqrGold = dqrGold
    local gems = fn71(arg, "Gems")
    local dqrGems = gems or 0
    tbl25.dqrGems = dqrGems
    local v6 = fn72(arg)
    local dqrWeapons = v6 or {}
    tbl25.dqrWeapons = dqrWeapons
    return tbl25
end

local tbl25 = {[113290951185459] = true}
local tbl26 = nil
local findPath3 = tbl.findPath
local safeRequire = tbl.safeRequire

local function fn74()
    if tbl26 then
        return tbl26
    end
    local v6 = findPath3(game:GetService("ReplicatedStorage"), {"Framework", "Features"})
    if not v6 then
        return nil
    end
    local v7 = safeRequire(findPath3(v6, {"Data", "DataController"}))
    if not v7 then
        return nil
    end

    tbl26 = {
        Data = v7,
        Registry = safeRequire(findPath3(v6, {"Inventory", "EntryRegistry"})),
        PlotConfig = safeRequire(findPath3(v6, {"Plot", "PlotConfig"})),
        GearConfig = safeRequire(findPath3(v6, {"Inventory", "Kinds", "Gear", "GearConfig"})),
    }

    return tbl26
end

local function fn75(arg)
    local kind = type(arg)
    if kind == "function" then
        return true
    end

    if kind ~= "table" and kind ~= "userdata" then
        return false
    end
    local v6 = getmetatable(arg)
    local flag3 = type(v6) == "table" and v6.__call ~= nil
    return flag3
end

local function fn76(arg)
    if fn75(arg) then
        local ok, result = pcall(arg)
        if ok and result ~= nil then
            return result
        end
    end

    return arg
end

local function fn77(arg, arg2)
    if arg == nil then
        return nil
    end

    local ok, result = pcall(function()
        return arg[arg2]
    end)

    if ok and result ~= nil then
        return fn76(result)
    end
    return nil
end

local function fn78(arg, arg2, ...)
    if not fn75(arg) then
        return arg2
    end
    local ok, result = pcall(arg, ...)
    if ok and result ~= nil then
        return result
    end
    return arg2
end

local function fn79(arg, arg2)
    local v6 = arg and fn76(arg[arg2]) or nil
    if type(v6) ~= "table" then
        return 0
    end
    local num = tonumber(v6.amount)
    local n2 = num or 0
    return n2
end

local function fn80(arg, arg2, arg3, arg4, arg5)
    if type(arg2) ~= "table" then
        return 0
    end
    local plotConfig = arg.PlotConfig
    local registry = arg.Registry
    local n2 = 0

    for i = 1, arg5 do
        local v6 = arg2[tostring(i)]
        local v7 = v6 or arg2[i]
        local v8 = fn76(v7)

        if type(v8) == "table" and v8.unitId then
            local getSlotRebirthRequirement = plotConfig and plotConfig.GetSlotRebirthRequirement
            local v9 = fn78(getSlotRebirthRequirement, 0, i)

            if type(v9) ~= "number" or v9 <= arg4 then
                local v10 = arg3 and fn76(arg3[v8.unitId]) or nil

                if type(v10) == "table" then
                    local num = tonumber(v10.amount)
                    local n3 = num or 0

                    if n3 > 0 then
                        local getEntryConfig = registry and registry.getEntryConfig
                        local v11 = fn78(getEntryConfig, nil, v10.name)

                        if type(v11) == "table" and fn75(v11.income) then
                            local v12 = tonumber
                            local income = v11.income
                            local attributes = v10.attributes
                            local tbl27 = attributes or {}
                            local v13 = v12(fn78(income, 0, tbl27))
                            local n4 = v13 or 0
                            n2 = n2 + n4
                        end
                    end
                end
            end
        end
    end

    return n2
end

local function fn81(arg, arg2)
    local tbl27 = {}
    local n2 = 0
    if type(arg) ~= "table" then
        return tbl27, 0
    end

    for i = 1, arg2 do
        local v6 = arg[tostring(i)]
        local v7 = v6 or arg[i]
        local v8 = fn76(v7)

        if type(v8) == "table" and v8.unitId then
            n2 = n2 + 1
            tbl27[v8.unitId] = i
        end
    end

    return tbl27, n2
end

local function fn82(arg)
    local v6 = nil
    if type(arg) ~= "table" then
        return nil
    end
    local tbl27 = {}
    local v7 = next

    while true do
        local v8, v9 = v7(arg, v6)
        if v8 == nil then
            break
        end
        v6 = v8

        if type(v9) == "table" and v9.amount ~= nil then
            local insert = table.insert
            local tbl28 = {name = v8}
            local bucket = type(v9.bucket) == "string" and v9.bucket or "base"
            tbl28.bucket = bucket
            local num = tonumber(v9.amount)
            local amount = num or 0
            tbl28.amount = amount
            insert(tbl27, tbl28)
        end
    end

    if #tbl27 == 0 then
        return nil
    end
    return tbl27
end

local tbl27 = {Boost = true, Spin = true}

local function fn83(arg, arg2, arg3)
    local v6 = nil
    local tbl28 = {}
    local tbl29 = {}
    local tbl30 = {}
    if type(arg2) ~= "table" then
        return tbl28, tbl29, tbl30
    end
    local registry = arg.Registry
    local v7 = next

    while true do
        local v8, v9 = v7(arg2, v6)
        if v8 == nil then
            break
        end
        v6 = v8
        local v10 = fn76(v9)

        if type(v10) == "table" and type(v10.name) == "string" then
            local num = tonumber(v10.amount)
            local n2 = num or 0

            if n2 > 0 then
                local getEntryConfig = registry and registry.getEntryConfig
                local v11 = fn78(getEntryConfig, nil, v10.name)

                if type(v11) == "table" then
                    if v11.kind == "Unit" then
                        local attributes = type(v10.attributes) == "table" and v10.attributes or {}
                        local insert = table.insert

                        local tbl31 = {
                            uid = tostring(v8),
                            name = v10.name,
                            rarity = fn78(v11.getRarity, nil, attributes),
                        }

                        local num2 = tonumber(attributes.level)
                        local level = num2 or 1
                        tbl31.level = level
                        local mutation = attributes.mutation
                        local mutation2 = mutation and tostring(attributes.mutation) or nil
                        tbl31.mutation = mutation2
                        local trait = attributes.trait
                        local trait2 = trait and tostring(attributes.trait) or nil
                        tbl31.trait = trait2
                        local grade = attributes.grade
                        local grade2 = grade and tostring(attributes.grade) or nil
                        tbl31.grade = grade2
                        local num3 = tonumber(fn78(v11.income, 0, attributes))
                        local income = num3 or 0
                        tbl31.income = income
                        tbl31.slot = arg3[v8]
                        insert(tbl28, tbl31)
                    elseif tbl27[v11.kind] then
                        local insert = table.insert
                        local tbl31 = {name = v10.name}
                        local rarity = type(v11.rarity) == "string" and v11.rarity or nil
                        tbl31.rarity = rarity
                        local num2 = tonumber(v10.amount)
                        local amount = num2 or 0
                        tbl31.amount = amount
                        insert(tbl29, tbl31)
                    elseif v11.kind == "Gear" then
                        local gearConfig = arg.GearConfig
                        local entries = gearConfig and arg.GearConfig.entries
                        local flag3 = type(entries) == "table" and entries[v10.name] or nil
                        local insert = table.insert
                        local tbl31 = {name = v10.name}
                        local rarity = type(v11.rarity) == "string" and v11.rarity or nil
                        tbl31.rarity = rarity
                        local num2 = tonumber(v10.amount)
                        local amount = num2 or 0
                        tbl31.amount = amount
                        local v12 = flag3 and fn82(flag3.buffs) or nil
                        tbl31.buffs = v12
                        insert(tbl30, tbl31)
                    end
                end
            end
        end
    end

    return tbl28, tbl29, tbl30
end

local function fn84(arg)
    local v6 = nil
    local gearConfig = arg.GearConfig
    if not gearConfig then
        return {}
    end
    local equippedGear = fn77(arg.Data, "EquippedGear")
    if type(equippedGear) ~= "table" then
        return {}
    end
    local entries = gearConfig.entries
    local tbl28 = entries or {}
    local tbl29 = {}
    local v7 = next
    local slots = gearConfig.slots
    local tbl30 = slots or {}

    while true do
        local v8, v9 = v7(tbl30, v6)
        if v8 == nil then
            break
        end
        v6 = v8
        local v10 = fn77(equippedGear, v9)

        if type(v10) == "string" and v10 ~= "" then
            local v11 = tbl28[v10]
            local insert = table.insert
            local tbl31 = {slot = v9, name = v10}
            local rarity = v11 and type(v11.rarity) == "string" and v11.rarity or nil
            tbl31.rarity = rarity
            local v12 = v11 and fn82(v11.buffs) or nil
            tbl31.buffs = v12
            insert(tbl29, tbl31)
        end
    end

    return tbl29
end

local function fn85()
    local v6 = fn74()
    if not v6 then
        return {adDataOk = false}
    end
    local data = v6.Data
    local num = tonumber(fn77(data, "Money"))
    if num == nil then
        return {adDataOk = false}
    end
    local num2 = tonumber(fn77(data, "Rebirth"))
    local n2 = num2 or 0
    local inventory = fn77(data, "Inventory")
    local slots = fn77(data, "Slots")
    local v7 = tonumber
    local plotConfig = v6.PlotConfig
    local getMaxSlots = plotConfig and v6.PlotConfig.GetMaxSlots
    local v8 = v7(fn78(getMaxSlots, 14))
    local adMaxSlots = v8 or 14
    local v9, v10 = fn81(slots, adMaxSlots)
    local v11, v12, v13 = fn83(v6, inventory, v9)

    local tbl28 = {
        adDataOk = true,
        adMoney = num,
        adIncome = fn80(v6, slots, inventory, n2, adMaxSlots),
        adRebirth = n2,
    }

    local num3 = tonumber(fn77(data, "Rolls"))
    local adRolls = num3 or 0
    tbl28.adRolls = adRolls
    tbl28.adTraitReroll = fn79(inventory, "Trait Reroll")
    tbl28.adGems = fn79(inventory, "Gems")
    tbl28.adTickets = fn79(inventory, "Tickets")
    tbl28.adBoosts = v12
    tbl28.adUnitsPlaced = v10
    tbl28.adMaxSlots = adMaxSlots
    tbl28.adUnits = v11
    tbl28.adGears = fn84(v6)
    tbl28.adGearInv = v13
    return tbl28
end

local tbl28 = {
    [124216119978534] = true,
    [77451396148528] = true,
    [73314521587550] = true,
}

local v6 = nil
local findPath4 = tbl.findPath
local findLoadedModule = tbl.findLoadedModule

local function fn86(arg)
    return tbl.safeRequire(arg, "table")
end

local function fn87(arg)
    if v6 then
        return v6
    end
    local v7 = fn86(findPath4(arg, {"PlayerScripts", "Game", "Pets", "PetRenderer"}))
    local v8 = v7 or fn86(findLoadedModule("PetRenderer"))
    if not v8 or type(v8.GetAll) ~= "function" then
        return nil
    end
    local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
    local v9 = fn86(findPath4(ReplicatedStorage2, {"GameServices", "PetAging"}))

    local tbl29 = {
        PetRenderer = v8,
        EggsData = fn86(findPath4(ReplicatedStorage2, {"GameData", "Eggs"})),
        PetsData = fn86(findPath4(ReplicatedStorage2, {"GameData", "Pets"})),
        MutationsData = fn86(findPath4(ReplicatedStorage2, {"GameData", "Mutations"})),
        HatchLuck = fn86(findPath4(ReplicatedStorage2, {"GameData", "HatchLuck"})),
    }

    local weightStandardKG = v9 and tonumber(v9.WeightStandardKG) or 10
    tbl29.WeightStandardKG = weightStandardKG
    v6 = tbl29
    return v6
end

local function fn88(arg, arg2)
    local max = math.max
    local floor = math.floor
    local num = tonumber(arg2)
    local n2 = num or 0
    local v7 = max(0, floor(n2))

    if arg and type(arg.GetMultiplier) == "function" then
        local ok, result = pcall(arg.GetMultiplier, v7)
        if ok and tonumber(result) then
            return tonumber(result)
        end
    end

    local n3 = arg and tonumber(arg.LuckPerUpgrade) or 1
    local n4 = arg and tonumber(arg.BonusEvery) or 5
    local n5 = arg and tonumber(arg.BonusLuck) or 5
    return 1 + v7 * n3 + math.floor(v7 / n4) * (n5 - n3)
end

local function fn89(arg, arg2, arg3)
    if not arg or type(arg.GetPrice) ~= "function" then
        return nil
    end
    local num = arg2

    if type(arg.GetPaidUpgrades) == "function" then
        local ok, result = pcall(arg.GetPaidUpgrades, arg2, arg3)

        if ok and tonumber(result) then
            num = tonumber(result)
        end
    end

    local ok, result = pcall(arg.GetPrice, num)
    local num2 = ok and tonumber(result) or nil
    return num2
end

local function fn90(arg, arg2)
    if not arg2 or not arg then
        return 1
    end
    local v7 = arg[arg2]
    if type(v7) ~= "table" then
        return 1
    end
    local num = tonumber(v7.StatMultiplier)
    local n2 = num or 0
    return 1 + n2 / 100
end

local function fn91(arg, arg2)
    local clamp = math.clamp
    local num = tonumber(arg2)
    local n2 = num or 1
    local v7 = clamp(n2, 1, 100)
    local floor = math.floor
    local num2 = tonumber(arg)
    local n3 = num2 or 0
    return floor(n3 * (1 + 0.01 * (v7 - 1)) * 100 + 0.5) / 100
end

local function fn92(arg, arg2)
    local petsData = arg.PetsData
    local v7 = petsData and arg2 and arg.PetsData[arg2]
    if type(v7) == "table" and v7.Rarity ~= nil then
        return tostring(v7.Rarity)
    end
    return nil
end

local function fn93(arg, arg2, arg3, arg4, arg5)
    local petsData = arg.PetsData
    local v7 = petsData and arg.PetsData[arg2]
    local n2 = v7 and tonumber(v7.Income) or 0
    if n2 <= 0 then
        return 0
    end
    local weightStandardKG = arg.WeightStandardKG
    local n3 = weightStandardKG

    if not weightStandardKG or weightStandardKG <= 0 then
        n3 = 10
    end

    local n4 = fn90(arg.MutationsData, arg4) * fn90(arg.MutationsData, arg5)
    local floor = math.floor
    local floor2 = math.floor
    local num = tonumber(arg3)
    local n5 = num or 0
    return floor(floor2(n2 * (n5 / n3)) * n4)
end

local valueOf2 = tbl.valueOf

local function fn94(arg, arg2)
    local v7 = nil
    local v8 = next

    while true do
        local v9, v10 = v8(arg2, v7)
        if v9 == nil then
            break
        end
        v7 = v9
        local attribute = arg:GetAttribute(v10)
        if attribute ~= nil then
            return attribute
        end
    end

    return nil
end

local function fn95(arg, arg2)
    local v7 = nil
    local tbl29 = {}
    local ok, result = pcall(arg.PetRenderer.GetAll)
    if not ok or type(result) ~= "table" then
        return tbl29
    end
    local v8 = next

    while true do
        local v9, v10 = v8(result, v7)
        if v9 == nil then
            break
        end
        v7 = v9

        if type(v10) == "table" and tonumber(v10.OwnerUserId) == arg2.UserId then
            local model = v10.Model
            local name = model

            if model then
                local attribute = model:GetAttribute("PetName")
                name = attribute or model.Name
            end

            if not name then
                name = "Unknown"
            end

            local num = tonumber(v10.CurrentAge)
            local n2 = num or 0
            local v11 = tonumber
            local attribute = model and model:GetAttribute("Weight")
            local v12 = v11(attribute)
            local v13 = v12

            if not v12 then
                local num2 = tonumber(v10.BaseWeight)
                local n3 = num2 or 0
                v13 = fn91(n3, n2)
            end

            local insert = table.insert

            local tbl30 = {
                uid = tostring(v10.PetKey),
                name = name,
                rarity = fn92(arg, name),
                weight = v13,
                age = n2,
            }

            local mutation = v10.Mutation
            local mutation2 = mutation and tostring(v10.Mutation) or nil
            tbl30.mutation = mutation2
            local spawnMutation = v10.SpawnMutation
            local spawnMutation2 = spawnMutation and tostring(v10.SpawnMutation) or nil
            tbl30.spawnMutation = spawnMutation2
            local num2 = tonumber(v10.DisplayIncome)
            local income = num2 or 0
            tbl30.income = income
            tbl30.placed = true
            insert(tbl29, tbl30)
        end
    end

    return tbl29
end

local function fn96(arg)
    local v7 = nil
    local tbl29 = {}
    local v8 = next
    local tbl30 = {arg:FindFirstChild("Backpack"), arg.Character}

    while true do
        local v9, v10 = v8(tbl30, v7)
        if v9 == nil then
            break
        end
        local v11 = next
        local children, v12 = v10:GetChildren()

        for k, v13 in v11, children, v12 do
            if v13:IsA("Tool") then
                table.insert(tbl29, v13)
            end
        end

        v7 = v9
    end

    return tbl29
end

local function fn97(arg, arg2)
    local tbl29 = {}
    local plots = workspace:FindFirstChild("Plots")
    if not plots then
        return tbl29
    end
    local serverTimeNow = workspace:GetServerTimeNow()
    local children, v7 = plots:GetChildren()
    local v8 = v7
    local v9 = next
    local v10 = children

    while true do
        local v11, v12 = v9(v10, v8)
        if v11 == nil then
            break
        end
        v8 = v11
        local eggs = v12:FindFirstChild("Eggs")

        if eggs then
            local v13 = next
            local children2, v14 = eggs:GetChildren()

            for k, v15 in v13, children2, v14 do
                if tonumber(v15:GetAttribute("OwnerUserId")) == arg2.UserId then
                    local eggData = v15:FindFirstChild("EggData")
                    local v16 = tonumber
                    local placeTime = eggData and eggData:FindFirstChild("PlaceTime")
                    local v17 = v16(valueOf2(placeTime))
                    local eggsData = arg.EggsData
                    local v18 = eggsData and arg.EggsData[v15.Name]
                    local num = v18 and tonumber(v18.GrowthTime) or nil
                    local remainingSeconds = nil

                    if v17 and num then
                        remainingSeconds = math.max(math.floor(num - (serverTimeNow - v17)), 0)
                    end

                    local insert = table.insert
                    local tbl30 = {}
                    local v19 = tostring
                    local attribute = v15:GetAttribute("EggKey")
                    local debugId = attribute or v15:GetDebugId()
                    tbl30.uid = v19(debugId)
                    tbl30.name = v15.Name
                    local rarity = v18 and v18.Rarity and tostring(v18.Rarity) or nil
                    tbl30.rarity = rarity
                    local v20 = tonumber
                    local weight = eggData and eggData:FindFirstChild("Weight")
                    local v21 = v20(valueOf2(weight))
                    local weight2 = v21 or 0
                    tbl30.weight = weight2
                    tbl30.placed = true
                    local ready = remainingSeconds ~= nil and remainingSeconds <= 0 or nil
                    tbl30.ready = ready
                    tbl30.remainingSeconds = remainingSeconds
                    insert(tbl29, tbl30)
                end
            end

            v8 = v11
        end
    end

    return tbl29
end

local function fn98(arg)
    local v7 = nil
    local v8 = fn87(arg)
    if not v8 then
        return {rapDataOk = false}
    end
    local savedData = arg:FindFirstChild("SavedData")
    local v9 = tonumber
    local cash = savedData and savedData:FindFirstChild("Cash")
    local v10 = v9(valueOf2(cash))
    if v10 == nil then
        return {rapDataOk = false}
    end
    local max = math.max
    local floor = math.floor
    local num = tonumber(valueOf2(savedData:FindFirstChild("HatchUpgrades")))
    local n2 = num or 0
    local v11 = max(0, floor(n2))
    local max2 = math.max
    local floor2 = math.floor
    local num2 = tonumber(valueOf2(savedData:FindFirstChild("UsedFreeHatchUpgrades")))
    local n3 = num2 or 0
    local v12 = max2(0, floor2(n3))
    local v13 = fn95(v8, arg)
    local v14 = fn97(v8, arg)
    local n4 = 0
    local v15 = next

    while true do
        local v16, v17 = v15(v13, v7)
        if v16 == nil then
            break
        end
        v7 = v16
        n4 = n4 + v17.income
    end

    local rapPetsPlaced = #v13
    local rapEggsPlaced = #v14
    local rapPetsCarried = 0
    local rapEggsCarried = 0
    local CollectionService = game:GetService("CollectionService")
    local v16 = next
    local v17, v18 = fn96(arg)

    for k, v19 in v16, v17, v18 do
        if CollectionService:HasTag(v19, "Pet") then
            rapPetsCarried = rapPetsCarried + 1
            local v20 = tostring
            local v21 = fn94(v19, {"PetName"})
            local name = v21 or v19.Name
            local v22 = v20(name)
            local num3 = tonumber(fn94(v19, {"Weight", "WeightKG", "Kg"}))
            local weight = num3 or 0
            local v23 = fn94(v19, {"Mutation", "MutationName"})
            local v24 = fn94(v19, {"SpawnMutation"})
            local insert = table.insert
            local tbl29 = {}
            local v25 = tostring
            local v26 = fn94(v19, {"PetKey"})
            local debugId = v26 or v19:GetDebugId()
            tbl29.uid = v25(debugId)
            tbl29.name = v22
            tbl29.rarity = fn92(v8, v22)
            tbl29.weight = weight
            local num4 = tonumber(fn94(v19, {"Age"}))
            local age = num4 or 0
            tbl29.age = age
            local mutation = v23 and tostring(v23) or nil
            tbl29.mutation = mutation
            local spawnMutation = v24 and tostring(v24) or nil
            tbl29.spawnMutation = spawnMutation
            tbl29.income = fn93(v8, v22, weight, v23, v24)
            tbl29.placed = false
            insert(v13, tbl29)
        elseif CollectionService:HasTag(v19, "Egg") then
            rapEggsCarried = rapEggsCarried + 1
            local eggsData = v8.EggsData
            local v20 = eggsData and v8.EggsData[v19.Name]
            local insert = table.insert
            local tbl29 = {}
            local v21 = tostring
            local v22 = fn94(v19, {"EggKey"})
            local debugId = v22 or v19:GetDebugId()
            tbl29.uid = v21(debugId)
            tbl29.name = v19.Name
            local rarity = v20 and v20.Rarity and tostring(v20.Rarity) or nil
            tbl29.rarity = rarity
            local num3 = tonumber(fn94(v19, {"Weight", "WeightKG", "Kg"}))
            local weight = num3 or 0
            tbl29.weight = weight
            tbl29.placed = false
            tbl29.ready = nil
            tbl29.remainingSeconds = nil
            insert(v14, tbl29)
        end
    end

    local tbl29 = {rapDataOk = true, rapCash = v10, rapIncome = n4}
    local num3 = tonumber(valueOf2(savedData:FindFirstChild("Rebirths")))
    local rapRebirths = num3 or 0
    tbl29.rapRebirths = rapRebirths
    tbl29.rapHatchUpgrades = v11
    tbl29.rapHatchLuck = fn88(v8.HatchLuck, v11)
    tbl29.rapHatchNextCost = fn89(v8.HatchLuck, v11, v12)
    local max3 = math.max
    local floor3 = math.floor
    local num4 = tonumber(valueOf2(arg:FindFirstChild("FreeHatchUpgrades")))
    local n5 = num4 or 0
    tbl29.rapFreeHatchUpgrades = max3(0, floor3(n5))
    tbl29.rapPetsPlaced = rapPetsPlaced
    tbl29.rapPetsCarried = rapPetsCarried
    tbl29.rapEggsPlaced = rapEggsPlaced
    tbl29.rapEggsCarried = rapEggsCarried
    tbl29.rapPets = v13
    tbl29.rapEggs = v14
    return tbl29
end

local tbl29 = {
    [16205713724] = true,
    [17047024836] = true,
    [75556147183481] = true,
    [109676363279588] = true,
    [136406881576517] = true,
}

local function fn99(arg, arg2)
    local valueOf3 = tbl.valueOf
    local v7 = arg and arg:FindFirstChild(arg2)
    return valueOf3(v7)
end

local function fn100(arg, arg2)
    local v7 = fn99(arg, arg2)
    if v7 == nil then
        return nil
    end
    local str = tostring(v7)
    if str ~= "" and str ~= "None" then
        return str
    end
    return nil
end

local tbl30 = {
    Shared = true,
    ClanSkills = true,
    ClanSkillIcons = true,
    Test = true,
}

local v7 = nil

local function fn101()
    if v7 then
        return v7
    end
    local cam = game:GetService("ReplicatedStorage"):FindFirstChild("CAM")
    local clans = cam and cam:FindFirstChild("Clans")
    if not clans then
        return {}
    end
    local tbl31 = {}
    local children, v8 = clans:GetChildren()
    local v9 = v8
    local v10 = next
    local v11 = children

    while true do
        local v12, v13 = v10(v11, v9)
        if v12 == nil then
            break
        end
        v9 = v12

        if v13:IsA("ModuleScript") and not tbl30[v13.Name] then
            local ok, result = pcall(require, v13)

            if ok and type(result) == "table" then
                local v14 = next

                for k, v15 in v14, result, nil do
                    if type(v15) == "table" and v15.rarity then
                        local v16 = tostring
                        local name = v15.name
                        local v17 = name or k
                        tbl31[v16(v17)] = v13.Name
                    end
                end

                v9 = v12
            end
        end
    end

    if next(tbl31) ~= nil then
        v7 = tbl31
    end

    return tbl31
end

local function fn102(arg)
    local ReplicatedStorage2 = game:GetService("ReplicatedStorage")
    local playerService = ReplicatedStorage2:FindFirstChild("Player_Service")
    local playerService2 = playerService or ReplicatedStorage2:WaitForChild("Player_Service", 10)
    local data = playerService2

    if playerService2 then
        local data2 = playerService2:FindFirstChild("Data")
        data = data2 or playerService2:WaitForChild("Data", 10)
    end

    local v8 = data

    if data then
        local v9 = data:FindFirstChild(arg.Name)
        v8 = v9 or data:WaitForChild(arg.Name, 10)
    end

    if not v8 then
        return nil
    end
    local slots = v8:FindFirstChild("slots")
    if not slots then
        return nil
    end
    local floor = math.floor
    local num = tonumber(fn99(v8, "slotEquipped"))
    local n2 = num or 0
    local v9 = slots:FindFirstChild("Slot" .. floor(n2))
    local slot1 = v9 or slots:FindFirstChild("Slot1")
    return slot1
end

local tbl31 = {}

local function fn103(arg, arg2)
    local v8 = tbl31[arg]
    if v8 then
        return v8
    end
    local v9 = tbl.requirePath(game:GetService("ReplicatedStorage"), arg2, "table")
    tbl31[arg] = v9
    return v9
end

local function fn104()
    return fn103("gameSettings", {"CAM", "Global", "gameSettings"})
end

local function fn105()
    return fn103("items", {"CAM", "Global", "Collectibles", "Items"})
end

local function fn106()
    return fn103("rarities", {"CAM", "Global", "Rarities"})
end

local tbl32 = {Combat = true}

local function fn107(arg)
    local tbl33 = {}
    local toolbar = arg:FindFirstChild("Toolbar")

    if toolbar then
        local v8 = next
        local children, v9 = toolbar:GetChildren()

        for k, v10 in v8, children, v9 do
            local num = tonumber(v10.Value)

            if num and num ~= 0 then
                tbl33[num] = true
            end
        end
    end

    local accessories = arg:FindFirstChild("Accessories")

    if accessories then
        local children, v8 = accessories:GetChildren()
        local v9 = v8
        local v10 = next
        local v11 = children

        while true do
            local v12, v13 = v10(v11, v9)
            if v12 == nil then
                break
            end
            local v14 = next
            local children2, v15 = v13:GetChildren()

            for k, v16 in v14, children2, v15 do
                local num = tonumber(v16.Value)

                if num and num ~= 0 then
                    tbl33[num] = true
                end
            end

            v9 = v12
        end
    end

    return tbl33
end

local function fn108(arg)
    local tbl33 = {}
    local v8 = fn105()
    local v9 = fn106()
    local inventory = arg:FindFirstChild("Inventory")
    local inventory2 = inventory and inventory:FindFirstChild("Inventory")
    if not v8 or not v9 or not inventory2 then
        return tbl33
    end
    local v10 = fn107(inventory)
    local v11 = next
    local children, v12 = inventory2:GetChildren()

    for k, v13 in v11, children, v12 do
        if not tbl32[v13.Name] then
            local v14 = v8[v13.Name]
            local rarity = v14 and v14.Rarity and v9.Order[v14.Rarity] or nil
            local amount = v13:FindFirstChild("Amount")
            local n2 = amount and tonumber(amount.Value) or 1
            local id = v13:FindFirstChild("Id")
            local num = id and tonumber(id.Value)
            local insert = table.insert
            local tbl34 = {name = v13.Name, amount = n2, rarity = rarity}
            local equipped = num ~= nil and v10[num] == true
            tbl34.equipped = equipped
            insert(tbl33, tbl34)
        end
    end

    return tbl33
end

local function fn109(arg)
    local v8 = fn102(arg)
    if not v8 then
        return {sl2DataOk = false}
    end
    local clan = fn100(v8, "Clan")
    local sl2Level = nil
    local exp = v8:FindFirstChild("Exp")
    local goal = exp and exp:FindFirstChild("Goal")
    local v9 = fn104()

    if goal and v9 and v9.expPerLevel then
        sl2Level = math.floor(goal.Value / v9.expPerLevel)
    end

    local tbl33 = {sl2DataOk = true, sl2Clan = clan}
    local v10 = clan and fn101()[clan] or nil
    tbl33.sl2ClanRarity = v10
    tbl33.sl2Race = fn100(v8, "Race")
    tbl33.sl2Level = sl2Level
    tbl33.sl2Wen = tonumber(fn99(v8, "Wen"))
    tbl33.sl2Items = fn108(v8)
    return tbl33
end

if tbl3[game.PlaceId] then
    tbl.run(game.PlaceId, fn2, "Blox Fruits")
elseif tbl6[game.PlaceId] then
    tbl.run(game.PlaceId, fn5, "Anime Expeditions")
elseif tbl4[game.PlaceId] then
    tbl.run(game.PlaceId, fn3, "Murder Mystery 2")
elseif tbl5[game.PlaceId] then
    tbl.run(game.PlaceId, fn4, "BlockSpin")
elseif tbl7[game.PlaceId] then
    tbl.run(game.PlaceId, fn6, "Manhwa Legends")
elseif tbl2[game.PlaceId] then
    tbl.run(game.PlaceId, fn, "Grow a Garden 2")
elseif tbl8[game.PlaceId] then
    tbl.run(game.PlaceId, fn7, "Driving Empire")
elseif tbl9[game.PlaceId] then
    tbl.run(game.PlaceId, fn8, "Anime Card Farm")
elseif tbl10[game.PlaceId] then
    tbl.run(game.PlaceId, fn9, "99 Nights in the Forest")
elseif tbl11[game.PlaceId] then
    tbl.run(game.PlaceId, fn10, "Haze Seas")
elseif tbl12[game.PlaceId] then
    tbl.run(game.PlaceId, fn26, "Attack on Titan Revolution")
elseif tbl17[game.PlaceId] then
    tbl.run(game.PlaceId, fn34, "Fisch")
elseif tbl19[game.PlaceId] then
    tbl.run(game.PlaceId, fn44, "Roll Anime to Fight!")
elseif tbl21[game.PlaceId] then
    tbl.run(game.PlaceId, fn48, "All Star Tower Defense")
elseif tbl22[game.PlaceId] then
    tbl.run(game.PlaceId, fn65, "Steal An Egg")
elseif tbl23[game.PlaceId] then
    tbl.run(game.PlaceId, fn70, "Anime Origins")
elseif tbl24[game.PlaceId] then
    tbl.run(game.PlaceId, fn73, "Dungeon Quest Reborn")
elseif tbl25[game.PlaceId] then
    tbl.run(game.PlaceId, fn85, "Anime Dice")
elseif tbl28[game.PlaceId] then
    tbl.run(game.PlaceId, fn98, "Ride A Pet")
elseif tbl29[game.PlaceId] then
    tbl.run(game.PlaceId, fn109, "Slayers 2")
else
    warn("[DUCKY.HOST] This game is not supported (PlaceId " .. tostring(game.PlaceId) .. ")")
end
