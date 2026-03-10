local Entity = {}
Entity.__index = Entity

function Entity.new(name, hp, x, y, w, h, isWall, imgPath)
    local image = imgPath and love.graphics.newImage(imgPath) or nil
    local imgW  = image and image:getWidth()  or nil
    local imgH  = image and image:getHeight() or nil

    local hitboxW = w or imgW or 32
    local hitboxH = h or imgH or 32

    local self = setmetatable({
        name     = name    or "unnamed",
        hp       = hp      or 1,
        x        = x       or 0,
        y        = y       or 0,
        hitboxW  = hitboxW,
        hitboxH  = hitboxH,
        isWall   = isWall  or false,
        image    = image,
        dead     = false,
    }, Entity)
    
    return self
end

function Entity:update(dt)
    if self.hp <= 0 then
        self.dead = true
    end
end

function Entity.buildFromCoords(coordList, isWall, imgPath)
    local list = {}
    for i = 1, #coordList, 2 do
        local x = coordList[i]
        local y = coordList[i+1]
        table.insert(list, Entity.new(
          "Wall",
          99,
          x, y,
          nil, nil,
          isWall,
          imgPath
          ))
    end
    return list
end


function Entity:draw()
    if self.image then
        love.graphics.draw(self.image, self.x, self.y)
    else
        love.graphics.setColor(0,1,0)
        love.graphics.rectangle("fill", self.x, self.y, self.hitboxW, self.hitboxH)
        love.graphics.setColor(1,1,1)
    end
    if self.isWall == false then
        love.graphics.print(self.name, self.x - self.hitboxW/0.75, self.y - self.hitboxH*2)
    end


end

return Entity
