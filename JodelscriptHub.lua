-- Load OrionLib (UI library)
local OrionLib = loadstring(game:HttpGet("https://github.com/JodelscriptHubPh/Dark_Spawner.git"))()

-- Create GUI window
local Window = OrionLib:MakeWindow({
    Name = "DarkSpawner",
        HidePremium = false,
            SaveConfig = true,
                ConfigFolder = "DarkSpawnerConfig"
                })

                -- Global toggle and counter
                _G.DarkSpawner = false
                local MaxSpawns = 10
                local SpawnCount = 0

                -- Dupe function
                function DarkSpawner()
                    SpawnCount = 0
                        while _G.DarkSpawner and SpawnCount < MaxSpawns do
                                game:GetService("ReplicatedStorage").Events.RequestSpawner:FireServer("Dark")
                                        SpawnCount = SpawnCount + 1
                                                wait(math.random(1, 3) / 10)
                                                    end

                                                        if SpawnCount >= MaxSpawns then
                                                                OrionLib:MakeNotification({
                                                                            Name = "Dupe Limit Reached",
                                                                                        Content = "Na-duplicate na ang maximum (" .. MaxSpawns .. "). Toggle OFF/ON ulit para mag-reset.",
                                                                                                    Image = "rbxassetid://4483345998",
                                                                                                                Time = 6
                                                                                                                        })
                                                                                                                            end
                                                                                                                            end

                                                                                                                            -- Create tab
                                                                                                                            local Tab = Window:MakeTab({
                                                                                                                                Name = "Main",
                                                                                                                                    Icon = "rbxassetid://4483345998",
                                                                                                                                        PremiumOnly = false
                                                                                                                                        })

                                                                                                                                        -- Toggle UI
                                                                                                                                        Tab:AddToggle({
                                                                                                                                            Name = "Auto Duplicate Dark Pet",
                                                                                                                                                Default = false,
                                                                                                                                                    Callback = function(Value)
                                                                                                                                                            _G.DarkSpawner = Value
                                                                                                                                                                    if Value then
                                                                                                                                                                                DarkSpawner()
                                                                                                                                                                                        end
                                                                                                                                                                                            end
                                                                                                                                                                                            })

                                                                                                                                                                                            -- Notification on load
                                                                                                                                                                                            OrionLib:MakeNotification({
                                                                                                                                                                                                Name = "Dark Spawner",
                                                                                                                                                                                                    Content = "Improved dupe script loaded. Made by JodelscriptHub.",
                                                                                                                                                                                                        Image = "rbxassetid://4483345998",
                                                                                                                                                                                                            Time = 5
                                                                                                                                                                                                            })
