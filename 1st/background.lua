local Background = {}
Background.__index = Background

function Background.new(tilePath)
    local img = love.graphics.newImage(tilePath)
    return setmetatable({
        img   = img,
        tileW = img:getWidth(),
        tileH = img:getHeight(),
        camX  = 0,
        camY  = 0,
    }, Background)
end

function Background:update(camX, camY)
    self.camX, self.camY = camX, camY
end

function Background:draw()
    local sw, sh = love.graphics.getDimensions()
    local cols   = math.ceil(sw  / self.tileW) + 1
    local rows   = math.ceil(sh / self.tileH) + 1
    local startC = math.floor(self.camX / self.tileW)
    local startR = math.floor(self.camY / self.tileH)
    for r = startR, startR + rows do
        for c = startC, startC + cols do
            love.graphics.draw(self.img, c * self.tileW, r * self.tileH, 0)
            print(self.tileW, self.tileH)

        end
    end

end

return Background
