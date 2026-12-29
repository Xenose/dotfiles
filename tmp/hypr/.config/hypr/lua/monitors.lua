local m = {}

function m.init()
    local success, hostname = pcall(require, "hostname")

    if success then
        hl.my_config.monitors = {
            outputs = require("lua." .. hostname)
        }
    else
        hl.my_config.monitors = {
            outputs = require("lua.default")
        }
    end

    local outputs = hl.my_config.monitors.outputs

    for k, v in pairs(outputs) do
        hl.monitor(v.conf)
    end
end

return m
