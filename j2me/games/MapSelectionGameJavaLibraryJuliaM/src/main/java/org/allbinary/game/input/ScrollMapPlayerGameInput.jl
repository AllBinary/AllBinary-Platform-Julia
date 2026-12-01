#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.input

# extends PlayerGameInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ScrollMapPlayerGameInput <: JObject
    inputProcessorArray::Any
    border::Int32
    inputList::Any
    isSingleKeyProcessing::Bool
    geographicMapInterface::Any
    maxBottom::Int32
    maxRight::Int32
    scrollMapEvent::Any
    ScrollMapPlayerGameInput() = new()
end


function initFieldsScrollMapPlayerGameInput(this::ScrollMapPlayerGameInput)
    this.inputProcessorArray = nothing
    this.border = Int32(0)
    this.inputList = nothing
    this.isSingleKeyProcessing = false
    this.geographicMapInterface = nothing
    this.maxBottom = Int32(0)
    this.maxRight = Int32(0)
    this.scrollMapEvent = nothing
    this.inputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    this.border = Int32(150)
    
    this.isSingleKeyProcessing = AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_REPEAT_PRESS) || AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_PRESS)
    
    this.maxBottom = Int32(0)
    this.maxRight = Int32(0)
    this.scrollMapEvent = newScrollMapEvent(this)
    nothing
end


function initScrollMapPlayerGameInput(this::ScrollMapPlayerGameInput, geographicMapInterface, list, playerInputId)
        initPlayerGameInput(this, list, newBasicArrayListD(), playerInputId)
        initFieldsScrollMapPlayerGameInput(this)
        AllBinary.initInputProcessors(this)
        this.geographicMapInterface = geographicMapInterface
        this.inputList = list
        AllBinary.init(this)
        nothing
end

function newScrollMapPlayerGameInput(geographicMapInterface, list, playerInputId)
    this = ScrollMapPlayerGameInput()
    initScrollMapPlayerGameInput(this, geographicMapInterface, list, playerInputId)
    this
end


function move(this::ScrollMapPlayerGameInput, dx, dy)
        local terrainTiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)
        AllBinary.moveDXY(terrainTiledLayer, -dx, -dy)
        AllBinary.setDxDy(this.scrollMapEvent, -dx, -dy)
        AllBinary.fireEvent(AllBinary.getInstance(ScrollMapEventHandler), this.scrollMapEvent)
        nothing
end


function init(this::ScrollMapPlayerGameInput)
        this.maxBottom = AllBinary.getSpecialHeight(this)
        this.maxRight = AllBinary.getSpecialWidth(this)
        nothing
end


function scrollMiddleX(this::ScrollMapPlayerGameInput)
        local terrainTiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        AllBinary.move(this, -AllBinary.getXP(terrainTiledLayer), Int32(0))
        if AllBinary.getWidth(terrainTiledLayer) < AllBinary.getLastWidth(displayInfo)
            diffX = ((AllBinary.getLastWidth(displayInfo) - AllBinary.getWidth(terrainTiledLayer)) >> Int32(1))
            AllBinary.move(this, -diffX, Int32(0))
        else
            local diffX::Int32 = ((AllBinary.getWidth(terrainTiledLayer) - AllBinary.getLastWidth(displayInfo)) >> Int32(1))
            AllBinary.move(this, diffX, Int32(0))
        end
        nothing
end


function scrollY(this::ScrollMapPlayerGameInput, anchor)
        local terrainTiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        if anchor == staticGet_TOP(Graphics)
            AllBinary.putF(this.logUtil, "Top", this, "scrollY")
        elseif anchor == staticGet_BOTTOM(Graphics)
            AllBinary.putF(this.logUtil, "Bottom", this, "scrollY")
            diffY = (AllBinary.getHeight(terrainTiledLayer) - AllBinary.getLastHeight(displayInfo))
            AllBinary.move(this, Int32(0), diffY)
        elseif anchor == staticGet_VCENTER(Graphics)
            AllBinary.putF(this.logUtil, "Center", this, "scrollY")
            local diffY::Int32 = (AllBinary.getHeight(terrainTiledLayer) - AllBinary.getLastHeight(displayInfo)) ÷ Int32(2)
            AllBinary.move(this, Int32(0), diffY)
        else
            throw(jNewException("Exception", "No Such Anchor Supported"))
        end
        nothing
end


function up(this::ScrollMapPlayerGameInput)
        local y::Int32 = AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)) - Int32(10)
        if AllBinary.keepOnMapMinY(this, y)
            AllBinary.move(this, Int32(0), -Int32(10))
        end
        nothing
end


function down(this::ScrollMapPlayerGameInput)
        local y::Int32 = -AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)) + Int32(10)
        if AllBinary.keepOnMapMaxY(this, y)
            AllBinary.move(this, Int32(0), Int32(10))
        end
        nothing
end


function right(this::ScrollMapPlayerGameInput)
        local x::Int32 = AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)) + Int32(10)
        if AllBinary.keepOnMapMinX(this, x)
            AllBinary.move(this, Int32(10), Int32(0))
        end
        nothing
end


function left(this::ScrollMapPlayerGameInput)
        local x::Int32 = -AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)) - Int32(10)
        if AllBinary.keepOnMapMaxX(this, x)
            AllBinary.move(this, -Int32(10), Int32(0))
        end
        nothing
end


function initInputProcessors(this::ScrollMapPlayerGameInput)
        this.inputProcessorArray[staticGet_UP(Canvas) + 1] = newScrollMapUpGameInputProcessor(this)
        this.inputProcessorArray[staticGet_DOWN(Canvas) + 1] = newScrollMapDownGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_NUM9(Canvas) + 1] = newScrollMapRightGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_NUM7(Canvas) + 1] = newScrollMapLeftGameInputProcessor(this)
        AllBinary.init(GameInputProcessorUtil, this.inputProcessorArray)
        nothing
end


function processInputKey(this::ScrollMapPlayerGameInput, key)
        AllBinary.processEvent(this.inputProcessorArray[key + 1], AllBinary.getNullInstance(AllBinaryGameLayerManager), staticGet_NONE(GameKeyEvent))
        nothing
end


function processInput(this::ScrollMapPlayerGameInput, layerManager)
        try
            local size::Int32 = AllBinary.size(this.inputList)
            local key::Int32 = Int32(0)
            let
                local index::Int32 = Int32(0)
                while index < size
                try
                local gameKeyEvent = (AllBinary.get(this.inputList, index))
                key = AllBinary.getKey(gameKeyEvent)
                AllBinary.processInputKey(this, key)
                finally
                    index += Int32(1)
                end
                end
            end
            if this.isSingleKeyProcessing
                AllBinary.clear(this)
            else
                AllBinary.update(this)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e)
        end
        nothing
end


function getSpecialHeight(this::ScrollMapPlayerGameInput)
        local terrainTiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        if AllBinary.getHeight(terrainTiledLayer) > AllBinary.getLastHeight(displayInfo)
            return AllBinary.getHeight(terrainTiledLayer) - AllBinary.getLastHeight(displayInfo)
        else
            return AllBinary.getLastHeight(displayInfo) - AllBinary.getHeight(terrainTiledLayer) + AllBinary.getCellHeight(terrainTiledLayer)
        end
end


function getSpecialWidth(this::ScrollMapPlayerGameInput)
        local terrainTiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        if AllBinary.getWidth(terrainTiledLayer) > AllBinary.getLastWidth(displayInfo)
            return AllBinary.getWidth(terrainTiledLayer) - AllBinary.getLastWidth(displayInfo)
        else
            return AllBinary.getLastWidth(displayInfo) - AllBinary.getWidth(terrainTiledLayer) + AllBinary.getCellWidth(terrainTiledLayer)
        end
end


function keepOnMapMaxY(this::ScrollMapPlayerGameInput, newY)
        local y::Int32 = AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface))
        if y > this.maxBottom + this.border
            return false
        else
            return true
        end
end


function keepOnMapMinY(this::ScrollMapPlayerGameInput, newY)
        local y::Int32 = AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface))
        if y < -this.border
            return false
        else
            return true
        end
end


function keepOnMapMaxX(this::ScrollMapPlayerGameInput, newX)
        local x::Int32 = AllBinary.getXP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface))
        if x < -this.maxRight - this.border
            return false
        else
            return true
        end
end


function keepOnMapMinX(this::ScrollMapPlayerGameInput, newX)
        local x::Int32 = AllBinary.getXP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface))
        if x > this.border
            return false
        else
            return true
        end
end

