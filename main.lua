function love.load()
    anim8 = require("lib.anim8")
    sti = require "lib/sti"
    gameMap = sti("maps/grass-map.lua")
    love.graphics.setDefaultFilter("nearest", "nearest")

    player = {}
    player.x = 400
    player.y = 200
    player.speed = 3
    player.spriteSheet = love.graphics.newImage("sprites/walk.png")
    player.grid = anim8.newGrid(80, 80, player.spriteSheet:getWidth(), player.spriteSheet:getHeight())

    player.animations = {}
    player.animations.right = anim8.newAnimation(player.grid("1-8", 1), 0.2)
    player.animations.down = anim8.newAnimation(player.grid("1-8", 2), 0.2)
    player.animations.up = anim8.newAnimation(player.grid("1-8", 3), 0.2)

    player.anim = player.animations.right
    player.direction = 1

    background = love.graphics.newImage("sprites/bg.png")
end

function love.update(dt)
    local isMoving = false

    if love.keyboard.isDown("lshift") then
        player.speed = 4.5
    else
        player.speed = 3
    end

    if love.keyboard.isDown("d") or love.keyboard.isDown("right") then
        player.x = player.x + player.speed
        player.anim = player.animations.right
        player.direction = 1
        isMoving = true
    end

    if love.keyboard.isDown("a") or love.keyboard.isDown("left") then
        player.x = player.x - player.speed
        player.anim = player.animations.right
        player.direction = -1
        isMoving = true
    end

    if love.keyboard.isDown("s") or love.keyboard.isDown("down") then
        player.y = player.y + player.speed
        player.anim = player.animations.down
        isMoving = true
    end

    if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
        player.y = player.y - player.speed
        player.anim = player.animations.up
        isMoving = true
    end

    if isMoving == false then
        player.anim:gotoFrame(1)
    end

    player.anim:update(dt)
end

function love.draw()
    gameMap:draw(0, 0, 2.5)
    player.anim:draw(player.spriteSheet, player.x, player.y, nill, 3 * player.direction, 3, 40, 40)
end
