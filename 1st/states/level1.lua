local level1     = {}
local player     = require("player")
local Background = require("background")
local Entity = require("entity")
local utils = require("utils")
local entities = {}
local sti = require("lib.sti.sti")
local map
local bg, camX, camY

function level1:load()
	player:load()
    -- bg = Background.new("pics/stone.png")
    -- local wallImage = love.graphics.newImage("pics/mudstone.png")
    -- wallWidth  = wallImage:getWidth()
    -- local wallCoords = { 100, 125 - wallWidth,
    -- 100, 125 - wallWidth * 2, 100 - wallWidth, 125 - wallWidth * 2,
    -- 100 - wallWidth * 2, 125 - wallWidth * 2,
    -- 100 - wallWidth * 3, 125 - wallWidth * 2,
    -- 100 - wallWidth * 3, 125 - wallWidth,
    -- 100 - wallWidth * 4, 125 - wallWidth,
    -- 100 - wallWidth * 5, 125 - wallWidth,
    -- 100 - wallWidth * 5, 125,
    -- 100 - wallWidth * 5, 125 + wallWidth,

	-- 100,125, 100 + wallWidth,125,
	-- 100 + wallWidth * 2,125, 100 + wallWidth * 3,125 }
	-- entities = Entity.buildFromCoords(wallCoords, true, "pics/mudstone.png")
	map = sti("level1map.lua")

	table.insert(entities, Entity.new("Goblin", 3, 300, 200, nil, nil, false, "/pics/sprite.png"))
end

function level1:update(dt)
	if map then
		map:update(dt)
	end
	local oldX, oldY = player.getX(), player.getY()
	player:update(dt)
	local sw, sh = love.graphics.getDimensions()
	camX = player.getX() - sw/2
	camY = player.getY() - sh/2

	for i = #entities, 1, -1 do
		local e = entities[i]
		e:update(dt)
		local tileLayer = map.layers["Walls"]
		local tileWidth = 32
		local tileHeight = 32

		for y = 1, tileLayer.height do
			for x = 1, tileLayer.width do
				local tile = tileLayer.data[y][x]
				if tile then
					local tileX = (x - 1) * tileWidth
					local tileY = (y - 1) * tileHeight
					if utils.checkCollision(
						player.getX(), player.getY(),
						player.getHitboxW(), player.getHitboxH(),
						tileX, tileY, tileWidth, tileHeight
						) then
						player.setPosition(oldX, oldY)
					end
				end
			end

			if player.isAttacking() and utils.checkCollision(player.getSwordX(),player.getSwordY(), player.getSwordWidth(), player.getSwordHeight(), e.x, e.y, e.hitboxW, e.hitboxH) then
					e.x = e.x + 125
					e.y = e.y + 10
					e.hp = e.hp -1
					player.setPosition(oldX - 20 , oldY - 10)
				end

				if e.dead then
					table.remove(entities, i)
				end
			end
		end

		function level1:draw()

			love.graphics.push()
			love.graphics.translate(-camX, -camY)

			if map then
				map:draw(-camX, -camY)
			end

			love.graphics.setColor(0.5,0.5,0.5,1)
			love.graphics.setColor(1,1,1,1)
			love.graphics.setColor(1,0,0)
			love.graphics.setColor(1, 1, 1, 1)
			player:draw()
			love.graphics.setColor(1,1,1)
			for _, e in ipairs(entities) do
				e:draw()
			end
			love.graphics.pop()
		end

		function level1:keypressed() end
	end
	return level1
