-- loader.luau 
-- Setup script loading menu.
local License = "Free"

local developerTable = {"hhookmetamethod", "UDPzCipher"}
if table.find(developerTable, LocalPlayer.Name) then
    License = "Developer"
end

local Loading = Library:CreateLoading({ Title = Constants.ScriptName, Icon = 95816097006870, TotalSteps = 3})

Loading:SetMessage("Initializing")
Loading:SetDescription("Detecting Experience...")

task.wait(.45)
Loading:SetCurrentStep(1)
Loading:SetDescription("Validating Authentication.")

task.wait(.65)
Loading:ShowSidebarPage(true)
Loading.Sidebar:AddLabel("Experience: Murder Mystery 2"); Loading.Sidebar:AddDivider()
Loading.Sidebar:AddLabel(`User: {LocalPlayer.Name}`)
Loading.Sidebar:AddLabel(`Version: {Constants.Version}`)
Loading.Sidebar:AddLabel(`License: {License}`)

task.wait(.5)
Loading:SetCurrentStep(2)
Loading:SetDescription("Preloading libraries...")

task.wait(.25)
Loading:SetCurrentStep(3) 

Loading:SetDescription("Executing...")

task.wait(.2)
Loading:Continue()