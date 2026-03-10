local Menu = {}

local background

local utils = require("utils")

function Menu:load()
    background = love.graphics.newImage("/pics/background.png")
    love.window.setMode(0, 0, {})
end

function Menu:draw()
    love.graphics.setColor(1, 1, 1, 1)
    local sx, sy = utils.doScalingMath(background:getHeight(), background:getWidth())
    love.graphics.draw(background, 0 ,0, 0, sx, sy)
    
    love.graphics.setColor(0, 0, 0)
    love.graphics.rectangle("fill", background:getWidth()/3.5-5, background:getHeight()/1.8-5, 310, 110, 10, 10)

    love.graphics.setColor(1, 0, 0)
    love.graphics.rectangle("fill", background:getWidth()/3.5, background:getHeight()/1.8, 300, 100, 2, 2)

    love.graphics.setColor(0,0,0)
    
    love.graphics.setFont(love.graphics.newFont("pics/Athelas-Bold.ttf",40))
    love.graphics.print("START GAME", background:getWidth()/3.5+25, background:getHeight()/1.8+30, r)


end

function Menu:update(dt)
    -- ex: animerad meny, musik, etc
end

function Menu:mousepressed(x, y, button)
    if button == 1
       and x >= background:getWidth()/3.5 and x <= background:getWidth()/3.5 + 300
       and y >= background:getHeight()/1.8 and y<= background:getHeight()/1.8 + 100 
       then utils.switch("states.level1")
       end
   end


   return Menu
