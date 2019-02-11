-----------------------------------------------------------------------------------------
--
-- main.lua
--
-----------------------------------------------------------------------------------------
--local gpgs = require("plugin.gpgs")
--yes.
local inMobi = require( "plugin.inMobi" )
local placementID = "1546730307878"

local function adListener(event)
    if(event.phase=="init") then 
        inMobi.load("banner", placementID)
    elseif (event.phase=="loaded") then
        print(event.type)
        print(event.placementID)
    elseif (event.phase == "failed") then
        print(event.type)
        print(event.placementID)
        print(event.isError)
        print(event.response)
    end
end
inMobi.init(adListener, {accountId="de64b205dc3444a8b568e07e7eb54d57", logLevel="release", hasUserConsent=false})
--inMobi.init(adListener, { accountId="de64b205dc3444a8b568e07e7eb54d57" })


--native.showAlert("Instructions","Click on the boxes to reveal what is held within. Avoid empty boxes. Double tap to restart.", {OK})
local youLost = display.newText("", display.contentCenterX, display.contentCenterY + 100, native.systemFont, 60)
local instructions = display.newText("Instructions", 50, 0, native.systemFont, 15)
instructions:addEventListener("tap", function() native.showAlert("Instructions","Click on the boxes to reveal what is held within. Avoid empty boxes. Double tap to restart.", {OK}) end)

streak = 0
local streakText = display.newText("Streak: "..streak, display.contentCenterX, display.contentHeight, native.systemFont, 15)

objCount = 9

local mainGroup = display.newGroup()

boxCount = 27
chances =  3

spr = {}
spr[0] = "square.png"
spr[1] = "square.png"
spr[2] = "square.png"

boxSize = (display.contentWidth/math.sqrt(boxCount))*0.60

local spacing = (display.contentWidth/math.sqrt(boxCount))*0.8
numObjTaps = objCount
local scoreText = display.newText("Objects left: "..numObjTaps, display.contentCenterX, display.contentHeight - 30, native.systemFont, 12)
livesText = display.newText("Chances left: "..chances, display.contentCenterX, display.contentHeight - 50, native.systemFont, 12)

local showBox = {}
function showBox:timer()
    print("listener called")
end

local function objectTap(event)
    numObjTaps = numObjTaps -1
    scoreText.text = "Objects left: "..numObjTaps
    chances = chances + 1
    livesText.text = "Chances left: "..chances
    print(numObjTaps)
    --event.target.alpha = 0
    if numObjTaps <= 0 then
        streak = streak + 1
        mainGroup:removeSelf()
        mainGroup = display.newGroup()
        boxCount = 27
        numObjTaps = objCount
        populateArray()
        --populateObj()
        for i=objCount,1,-1 do
            obj[i] = display.newImageRect(spr[math.random(0,2)], boxSize*0.9,boxSize*0.9)
            obj[i]:addEventListener("tap", objectTap)
            mainGroup:insert(obj[i])
            obj[i].x = (math.random(math.sqrt(boxCount)) * spacing) + add
            obj[i].y = (math.random(math.sqrt(boxCount)) * spacing) + add
        end
        --restart()
    end
end
lastBoxX = 0
lastBoxY = 0
function box_array(row)
    for i=math.sqrt(boxCount),1,-1 do
        local box = display.newImageRect("box.png", boxSize + 10, boxSize + 10)
        mainGroup:insert(box)
        box.x = i * spacing
        box.y = row * spacing
        box:addEventListener("tap", onTap)
    end
end
obj = {}
local function populateObj()
    for i=objCount,1,-1 do
        obj[i] = display.newImageRect(spr[math.random(0,2)], boxSize*0.9,boxSize*0.9)
        obj[i]:addEventListener("tap", objectTap)
        mainGroup:insert(obj[i])
        obj[i].x = (math.random(math.sqrt(boxCount)) * spacing) + add
        obj[i].y = (math.random(math.sqrt(boxCount)) * spacing) + add
    end
end

local function restart()
    youLost.text = ""
    mainGroup:removeSelf()
    mainGroup = display.newGroup()
    boxCount = 27
    numObjTaps = objCount
    chances = 3

    livesText.text = "Chances left: "..chances
    scoreText.text = "Objects left: "..numObjTaps
    populateArray()
    populateObj()
end

local function doubleTap(event)
    if (event.numTaps == 2) then
        restart()
    end
end



if boxCount % 2 == 0 then
    add = 0
else
    print()
    add = (boxSize/2)*0.5
end

function populateArray()
    for i=math.sqrt(boxCount),1,-1 do
        timer.performWithDelay(500,function() box_array(i) end)
    end
    print("populateArray")
end

function onTap(event)

    chances = chances - 1
    if chances <=0 then
        youLost.text = "YOU LOST"
        streak = 0
        streakText.text = "Streak: "..streak
        if ( inMobi.isLoaded( placementID ) ) then
        -- Show the ad
        inMobi.show( placementID, { yAlign="bottom" } )
end
    end

    event.target.alpha = not event.target.alpha
    event.target.isHitTestable = tru
    event.target.x = lastBoxX
    event.target.y = lastBoxY
    boxCount = boxCount - 1
    if boxCount <= 0 then
        Runtime:addEventListener("tap", doubleTap)
        print("boxCount below or 0")
    end
    print(boxCount)
    livesText.text = "Chances left: "..chances
    scoreText.text = "Objects left: "..numObjTaps
    streakText.text = "Streak: "..streak
end
Runtime:addEventListener("tap", doubleTap)
restart()
