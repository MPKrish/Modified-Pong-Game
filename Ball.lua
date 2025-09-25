--[[
    GD50 2018
    Pong Remake

    -- Ball Class --

    Author: Colton Ogden
    cogden@cs50.harvard.edu

    Represents a ball which will bounce back and forth between paddles
    and walls until it passes a left or right boundary of the screen,
    scoring a point for the opponent.
]]

Ball = Class{}

function Ball:init(x, y, width, height)
    self.x = x
    self.y = y
    self.width = width
    self.height = height

    -- these variables are for keeping track of our velocity on both the
    -- X and Y axis, since the ball can move in two dimensions
    self.dy = 0
    self.dx = 0

    -- rotation angle for slow spinning (radians)
    self.rotation = 0

    -- try to load optional ball animation frames ball_1.png, ball_2.png, ...
    self.frames = {}
    local frameIndex = 1
    while frameIndex <= 12 do
        local path = string.format('image/ball_%d.png', frameIndex)
        local ok, img = pcall(love.graphics.newImage, path)
        if ok and img then
            table.insert(self.frames, img)
            frameIndex = frameIndex + 1
        else
            break
        end
    end
    -- if no numbered frames, fall back to single ball.png
    if #self.frames == 0 then
        local ok1, img1 = pcall(love.graphics.newImage, 'image/ball.png')
        if ok1 and img1 then
            self.frames = { img1 }
        end
    end

    -- animation state
    self.animFrame = 1
    self.animTimer = 0
    self.animFps = 10 -- frames per second

    -- collision flash timer
    self.flashTimer = 0
    
    -- size increase functionality
    self.baseWidth = width
    self.baseHeight = height
    self.sizeMultiplier = 1.0
    self.sizeChangeTimer = 0
    self.targetSizeMultiplier = 1.0
end

--[[
    Expects a paddle as an argument and returns true or false, depending
    on whether their rectangles overlap.
]]
function Ball:collides(paddle)
    -- first, check to see if the left edge of either is farther to the right
    -- than the right edge of the other
    if self.x > paddle.x + paddle.width or paddle.x > self.x + self.width then
        return false
    end

    -- then check to see if the bottom edge of either is higher than the top
    -- edge of the other
    if self.y > paddle.y + paddle.height or paddle.y > self.y + self.height then
        return false
    end 

    -- if the above aren't true, they're overlapping
    return true
end

--[[
    Places the ball in the middle of the screen, with no movement.
]]
function Ball:reset()
    self.x = VIRTUAL_WIDTH / 2 - self.width / 2
    self.y = VIRTUAL_HEIGHT / 2 - self.height / 2
	self.dx = 0
	self.dy = 0
	self.animFrame = 1
	self.animTimer = 0
	self.flashTimer = 0
	self.sizeMultiplier = 1.0
	self.targetSizeMultiplier = 1.0
	self.sizeChangeTimer = 0
end

function Ball:update(dt)
    self.x = self.x + self.dx * dt
    self.y = self.y + self.dy * dt

    -- slow continuous rotation for the ball image
    if self.image then
        self.rotation = self.rotation + dt * 0.8
        if self.rotation > math.pi * 2 then
            self.rotation = self.rotation - math.pi * 2
        end
    end

	-- advance animation if we have multiple frames
	if self.frames and #self.frames > 1 then
		self.animTimer = self.animTimer + dt
		local frameDuration = 1 / self.animFps
		while self.animTimer >= frameDuration do
			self.animTimer = self.animTimer - frameDuration
			self.animFrame = self.animFrame + 1
			if self.animFrame > #self.frames then
				self.animFrame = 1
			end
		end
	end

	-- decay flash
	if self.flashTimer > 0 then
		self.flashTimer = math.max(0, self.flashTimer - dt)
	end
	
	-- smooth size transition
	if self.sizeMultiplier ~= self.targetSizeMultiplier then
		self.sizeChangeTimer = self.sizeChangeTimer + dt
		local changeSpeed = 2.0 -- how fast size changes
		local diff = self.targetSizeMultiplier - self.sizeMultiplier
		self.sizeMultiplier = self.sizeMultiplier + diff * changeSpeed * dt
		
		-- update actual dimensions
		self.width = self.baseWidth * self.sizeMultiplier
		self.height = self.baseHeight * self.sizeMultiplier
	end
end

function Ball:render()
	local currentImage = nil
	if self.frames and #self.frames > 0 then
		currentImage = self.frames[self.animFrame]
	end

	if currentImage then
        -- draw the image scaled to the logical ball width/height with rotation
		local iw = currentImage:getWidth()
		local ih = currentImage:getHeight()
		local sx = self.width / iw
		local sy = self.height / ih
        local cx = self.x + self.width / 2
        local cy = self.y + self.height / 2
		-- optional hit flash (tint)
		if self.flashTimer > 0 then
			local a = 0.6 * (self.flashTimer / 0.15)
			love.graphics.setColor(1, 1, 0.5, 1)
		end
		love.graphics.draw(currentImage, cx, cy, self.rotation, sx, sy, iw / 2, ih / 2)
		if self.flashTimer > 0 then
			love.graphics.setColor(1, 1, 1, 1)
		end
	else
		love.graphics.rectangle('fill', self.x, self.y, self.width, self.height)
	end
end

-- call when the ball collides with something to trigger a brief flash
function Ball:hit()
	self.flashTimer = 0.15
end

-- increase ball size (called on paddle hits)
function Ball:increaseSize()
	self.targetSizeMultiplier = math.min(self.targetSizeMultiplier + 0.2, 2.0) -- max 2x size
end

-- decrease ball size (called on wall hits)
function Ball:decreaseSize()
	self.targetSizeMultiplier = math.max(self.targetSizeMultiplier - 0.1, 0.5) -- min 0.5x size
end