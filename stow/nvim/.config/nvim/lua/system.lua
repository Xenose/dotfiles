local system = {}


function system.name()
    if 1 == vim.fn.has("win32") then
        return "windows"
    elseif 1 == vim.fn.has("macunix") then
        return "macos"
    elseif 1 == vim.fn.has("linux") then
        if (vim.env.TERMUX_VERSION ~= nil) or (vim.fn.system("uname -o"):lower():match("android") ~= nil) then
            return "android"
        end

        return "linux"
    elseif 1 == vim.fn.has("bsd") then
        return "bsd"
    end

    return "unknown"
end


return system
