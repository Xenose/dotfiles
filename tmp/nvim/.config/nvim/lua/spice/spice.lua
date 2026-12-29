
local spice = {}

--[[ {
    name = "None"
    enabled = enabled,
    platforms = platforms,
    url = url,
    deps = deps,
    installed = false,
    loaded = false,
} ]]--

function spice.os_blacklist(p)
    if "table" ~= type(p) then 
        return false 
    end

    for _, platform in ipairs(p) do
        if platform == _G.platform then 
            return true 
        end
    end

    return false
end

function spice.init()
    return {
        deps = {},
        plugins = {},
        pkgs = {},
    }
end

function spice.entry(this, name, url, deps, req, os_black_list, script)
    local active = true

    if nil == deps then
        deps = {}
    end

    if nil == os_black_list then
        os_black_list = {}
    end

    -- Do we have a file that can be required,
    -- default is yes and the user can override it.
    if nil == req then
        req = "plugins." .. name
    end

    return {
        name = name,
        active = active,

        url = url,
        req = req,
        deps = deps,
        os_black_list = os_black_list,
        script = script,
        
        -- internal data
        _installed  = false,
        _loaded     = false,
    }
end

function spice.add(this, is_plugin, entries)
    for k, e in pairs(entries) do
        if e.active then
            -- Check if this is a plugin or dependency
            if is_plugin then
                table.insert(this.plugins, e)
            else
                table.insert(this.deps, e)
            end
        end
    end

    return this
end

function spice.find(name, tb)
    for k, p in pairs(tb) do
        if p.name == name then
            return p
        end
    end

    return nil
end

function spice._install(this, k, p)
    if true == p._installed then
        goto exit
    end

    -- sub-plugin
    for sk, sp in ipairs(p.deps) do
        this = spice._install(this, nil, spice.find(sp, this.deps))
    end

    p._installed = true
    table.insert(this.pkgs, { src = p.url})

    ::exit::
    return this
end

function spice.install(this) 
    for k, p in pairs(this.plugins) do
        this = spice._install(this, k, p)
    end

    vim.pack.add(this.pkgs)
    return this
end


function spice._load(this, loaded, k, p)
    if true == p._loaded then
        goto exit
    end

    for sk, sp in ipairs(p.deps) do
        loaded, this = spice._load(this, loaded, nil, spice.find(sp, this.deps))
    end

    if p.active then
        local status, my_module = pcall(require, p.req)

        if status then
            loaded[p.name] = true
            p._loaded = true
        end
       
        -- Debug for errors
        -- vim.notify( "Failed to load: " .. p.name .. "\n" .. tostring(my_module), vim.log.levels.ERROR)
    end

    ::exit::
    return loaded, this
end

function spice.load(this)
    local loaded = {}

    for k, p in pairs(this.plugins) do
        loaded, this = spice._load(this, loaded, k, p)
    end

    return loaded, this
end

return spice
