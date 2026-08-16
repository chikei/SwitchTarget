local packets = require('packets')

_addon.name = 'SwitchTarget'
_addon.author = 'Chikei'
_addon.commands = {'SwitchTarget'}
_addon.version = '1.0.0.0'

windower.register_event('addon command', function(id)
    local target = windower.ffxi.get_mob_by_target(id)

    if not target then
        return
    end

    local p = packets.new('outgoing', 0x01A, {
        ["Target"] = target.id,
        ["Target Index"] = target.index,
        ["Category"] = 0x0F -- Switch Target
    })

    packets.inject(p)
end)