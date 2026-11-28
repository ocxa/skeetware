-- build.luau
local order = {}
local location = "dev/src"
local out = "dev/main.luau"

local priority = {
    ["core"] = 1,
    ["lib"] = 2,
    ["modules"] = 3,
    ["addons"] = 4,
}

local st = os.clock()

local function index(folder)
    for _, path in ipairs(listfiles(folder)) do
        if isfolder(path) then
            index(path)
        elseif path:match("%.luau$") then
            order[#order + 1] = path
        end
    end
end

index(location)



local function getPriority(path)
    for folder, p in pairs(priority) do
        if path:find(folder, 1, true) then
            return p
        end
    end
    return 99
end

table.sort(order, function(a, b)
    local pa, pb = getPriority(a), getPriority(b)
    if pa ~= pb then return pa < pb end
    return a < b
end)

print("[Constructor]: Bundling source files...")

local parts = {}
parts[#parts+1] = "-- "
parts[#parts+1] = ""

for _, path in ipairs(order) do
    print("[Constructor]: Bundling " .. path .. ".")

    if not isfile(path) then
        warn("[Constructor]: Failed to locate module " .. path .. ".")
        return
    end

    local success, result = pcall(function()
        parts[#parts+1] = readfile(path)
    end)

    if success then
        print("[Constructor]: Successfully bundled " .. path .. ".")
    else
        warn("[Constructor]: Exception raised whilst bundling " .. path .. ": " .. tostring(result) .. ".")
    end

    task.wait(.02)
end

local bundled = table.concat(parts, "\n")
writefile(out, bundled)

print(`[Constructor]: {out} constructed in {(os.clock() - st)}s.`)
print(`[Constructor]: Executing {out}.`)
loadfile(out)()