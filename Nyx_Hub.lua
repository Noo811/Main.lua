-- Nyx Hub Script Improved Version

local NyxHub = {}

-- Error handling utility function
local function safeCall(func, ...)
    local success, err = pcall(func, ...)
    if not success then
        print("Error: " .. err)
    end
end

-- Safety checks 
local function validateInput(input)
    if type(input) ~= "table" then
        error("Input must be a table")
    end
end

-- Example function with safety checks and organized error handling
function NyxHub.performAction(action, params)
    validateInput(params)
    if action == "example" then
        safeCall(function()
            print("Performing example action with parameters:")
            for key, value in pairs(params) do
                print(key .. ": " .. tostring(value))
            end
        end)
    else
        print("Unknown action: " .. action)
    end
end

return NyxHub
