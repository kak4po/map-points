-- Places every player sees on the map. Save to update the map while playing.

Config = {}

Config.Points = {
    { id = 'airport', label = 'Vice City Airport', category = 'travel', x = -2181.0, y = -791.0, z = 4.5 },
    -- { id = 'club', label = 'Club', category = 'fun', x = 0.0, y = 0.0, z = 0.0, radius = 60 },
}

-- Close to a point its name shows in the world. 0 switches that off.
Config.LabelDistance = 40.0