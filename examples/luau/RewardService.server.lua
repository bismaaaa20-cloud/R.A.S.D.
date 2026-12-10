--!strict
-- Instructional example: server-authoritative purchase validation.
-- Not a complete economy, inventory, or DataStore implementation.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local purchaseRequest = ReplicatedStorage:WaitForChild("PurchaseRequest") :: RemoteEvent

local PRODUCT_PRICES: {[string]: number} = {
    TrailBlue = 50,
    Lantern = 120,
}

local REQUEST_COOLDOWN = 0.35
local lastRequestAt: {[Player]: number} = {}

local function getOwnedFolder(player: Player): Folder
    local existing = player:FindFirstChild("OwnedProducts")
    if existing and existing:IsA("Folder") then
        return existing
    end

    local folder = Instance.new("Folder")
    folder.Name = "OwnedProducts"
    folder.Parent = player
    return folder
end

local function ownsProduct(player: Player, productId: string): boolean
    local folder = player:FindFirstChild("OwnedProducts")
    return folder ~= nil and folder:FindFirstChild(productId) ~= nil
end

local function grantProduct(player: Player, productId: string)
    local ownedFolder = getOwnedFolder(player)

    local marker = Instance.new("BoolValue")
    marker.Name = productId
    marker.Value = true
    marker.Parent = ownedFolder
end

purchaseRequest.OnServerEvent:Connect(function(player: Player, productId: unknown)
    -- 1. Enforce a server-side rate limit.
    local now = os.clock()
    local last = lastRequestAt[player] or 0

    if now - last < REQUEST_COOLDOWN then
        return
    end
    lastRequestAt[player] = now

    -- 2. Validate type and payload size.
    if typeof(productId) ~= "string" or #productId > 32 then
        return
    end

    -- 3. Look up the price from server-owned configuration.
    local price = PRODUCT_PRICES[productId]
    if price == nil then
        return
    end

    -- 4. Read currency from server-owned state.
    local balance = player:GetAttribute("Coins")
    if typeof(balance) ~= "number" or balance ~= balance or balance < price then
        return
    end

    -- 5. Reject duplicate ownership.
    if ownsProduct(player, productId) then
        return
    end

    -- 6. Commit the result on the server.
    player:SetAttribute("Coins", balance - price)
    grantProduct(player, productId)
end)

Players.PlayerRemoving:Connect(function(player: Player)
    lastRequestAt[player] = nil
end)
