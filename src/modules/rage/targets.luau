-- rage/targeting.luau

Rage_Targets:AddDropdown("RageTargets", {
    Text = "Targets",
    Multi = true,
    AllowNull = true,
    SpecialType = "Player", -- handles adding/removing players
    ExcludeLocalPlayer = true,
    Values = {},
})