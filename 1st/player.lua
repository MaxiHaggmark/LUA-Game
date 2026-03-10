local player = {}
player.isStopped = false
local name
local hp
local exp
local gold
local x = 400
local y = 300
local hitboxW = 40
local hitboxH = 70
local playerDirection = "down"
local isMoving = false
local animationTimer = 0
local animationFrame = 1
local animationSequence = {1, 3, 2, 3}
local animationIndex = 1
local isAttacking = false
local swordAngle = 0
local swordTimer = 0
local swordDuration = 0.5
local swordOffsetX = 0
local swordOffsetY = 0


local psFront
local psBack
local psSideL
local psSideR
local psSideWL = {}
local psSideWR = {}
local psFrontW = {}
local psBackW = {}

function player:load()
	psFront = love.graphics.newImage("/pics/psFront.png")
	psBack = love.graphics.newImage("/pics/psBack.png")
	psSideL = love.graphics.newImage("/pics/psSideL.png")
	psSideR = love.graphics.newImage("/pics/psSideR.png")
	psSideWL[1] = love.graphics.newImage("/pics/psSideWL.png")
	psSideWL[2] = love.graphics.newImage("/pics/psSideWL2.png")
	psSideWR[1] = love.graphics.newImage("/pics/psSideWR.png")
	psSideWR[2] = love.graphics.newImage("/pics/psSideWR2.png")
	psFrontW[1] = love.graphics.newImage("/pics/psFrontW1.png")
	psFrontW[2] = love.graphics.newImage("/pics/psFrontW2.png")
	psBackW[1] = love.graphics.newImage("/pics/psBackW1.png")
	psBackW[2] = love.graphics.newImage("/pics/psBackW2.png")
	sword = love.graphics.newImage("/pics/swordupright.png")
end

function player:update(dt)

	if player.isStopped == false then
		local speed = 200
		isMoving = false

		if love.keyboard.isDown("w")  then
			y = y - speed * dt
			playerDirection = "up"
			isMoving = true
		elseif love.keyboard.isDown("s")  then
			y = y + speed * dt
			playerDirection = "down"
			isMoving = true
		elseif love.keyboard.isDown("a")  then
			x = x - speed * dt
			playerDirection = "left"
			isMoving = true
		elseif love.keyboard.isDown("d")  then
			x = x + speed * dt
			playerDirection = "right"
			isMoving = true
		elseif love.keyboard.isDown("space") then
			isAttacking = true
		end

	end

	if isMoving then
		animationTimer = animationTimer + dt
		if animationTimer > 0.2 then
			animationIndex = animationIndex % #animationSequence + 1
			animationFrame = animationSequence[animationIndex]
			animationTimer = 0
		end
	else
		animationFrame = 1
		animationIndex = 1
	end
	if isAttacking then
		swordTimer = swordTimer + dt
		swordAngle = math.sin(swordTimer * math.pi / swordDuration) * math.rad(90)

		if swordTimer >= swordDuration then
			isAttacking = false
			swordTimer = 0
			swordAngle = 0
		end
	end
end

function player:draw()
	local px, py = player.getX(), player.getY()
	if isAttacking then
		local px, py = player.getX(), player.getY()
		local swordOriginX = sword:getWidth() / 2
		local swordOriginY = sword:getHeight()
		local offsetX = 0
		local offsetY = 0

		if playerDirection == "down" then
			offsetY = 50
			offsetX = 40
			swordAngle = swordAngle + 650
		elseif playerDirection == "up" then
			offsetY = 35
			offsetX = 40
			swordAngle = swordAngle + 5.3
		elseif playerDirection == "left" then
			offsetX = 0
			offsetY = 40
			swordAngle = swordAngle + 135.9
		elseif playerDirection == "right" then
			offsetX = 30
			offsetY = 40
			swordAngle = swordAngle + 132.5
		end
		swordOffsetX = offsetX
		swordOffsetY = offsetY

		love.graphics.draw(
			sword,
			px + offsetX,
			py + offsetY,
			swordAngle,
			2, 2,
			swordOriginX, swordOriginY
			)
	end
	if playerDirection == "down" then
		love.graphics.draw(isMoving and psFrontW[animationFrame] or psFront, px, py)
	elseif playerDirection == "up" then
		love.graphics.draw(isMoving and psBackW[animationFrame] or psBack, px, py)
	elseif playerDirection == "left" then
		love.graphics.draw(isMoving and psSideWL[animationFrame] or psSideL, px, py)
	elseif playerDirection == "right" then
		love.graphics.draw(isMoving and psSideWR[animationFrame] or psSideR, px, py)
	end

end

function player.getX()
	return x
end

function player.getY()
	return y
end

function player.setPosition(newX, newY)
	x, y = newX, newY
end

function player.getHitboxW()
	return hitboxW
end

function player.getHitboxH()
	return hitboxH
end
function player.getSwordX()
	return player.getX() + swordOffsetX
end

function player.getSwordY()
	return player.getY() + swordOffsetY
end

function player.getSwordWidth()
	return sword:getWidth()
end

function player.getSwordHeight()
	return sword:getHeight()
end

function player.isSwinging()
	return isAttacking
end

function player.isAttacking()
	return isAttacking
end


return player
