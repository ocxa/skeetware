-- save.luau
-- Obsidian save/load manager.

SaveManager:SetLibrary(Library)

SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "Voidspam" })

-- Map out folder structure
SaveManager:SetFolder(".atmosphere/murder-mystery-2")

-- Builds our config menu on the right side of our tab
SaveManager:BuildConfigSection(Tabs["UI Settings"])
SaveManager:LoadAutoloadConfig()