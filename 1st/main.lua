local Menu = require("states.menu")
local player = require("player")
State = Menu

function love.load()
  State:load()
end

function love.update(dt)
  if State.update then
    State:update(dt)
 end
end

function love.draw()
  if State.draw then
    State:draw()
 end
end

function love.keypressed(key)
  if State.keypressed then
    State:keypressed(key)
 end
end

function love.mousepressed(x, y, button)
  if State.mousepressed then
    State:mousepressed(x, y, button)
 end
end