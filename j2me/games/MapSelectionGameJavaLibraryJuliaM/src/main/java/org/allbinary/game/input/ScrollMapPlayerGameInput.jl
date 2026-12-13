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
# java-import javax.microedition.lcdui.Canvas
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.InputFeatureFactory
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.layer.event.ScrollMapEvent
# java-import org.allbinary.layer.event.ScrollMapEventHandler
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.util.BasicArrayListD

# extends PlayerGameInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ScrollMapPlayerGameInput <: JObject
    inputProcessorArray::Any
    border_pScrollMapPlayerGameInput::Int32
    inputList_pScrollMapPlayerGameInput::Any
    isSingleKeyProcessing::Bool
    geographicMapInterface_pScrollMapPlayerGameInput::Any
    maxBottom_pScrollMapPlayerGameInput::Int32
    maxRight_pScrollMapPlayerGameInput::Int32
    scrollMapEvent_pScrollMapPlayerGameInput::Any
    ScrollMapPlayerGameInput() = new(nothing, Int32(0), nothing, false, nothing, Int32(0), Int32(0), nothing)
end


function initFieldsScrollMapPlayerGameInput(this::ScrollMapPlayerGameInput)
    this.inputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    this.border_pScrollMapPlayerGameInput = (150 % Int32)
    
    this.isSingleKeyProcessing = AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_REPEAT_PRESS) || AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_PRESS)
    
    
    
    this.scrollMapEvent_pScrollMapPlayerGameInput = AllBinary.newScrollMapEvent(this)
    nothing
end


function initScrollMapPlayerGameInput(this::ScrollMapPlayerGameInput, geographicMapInterface::jOverloadType(:BasicGeographicMap), list::jOverloadType(:BasicArrayList), playerInputId)
        jInitBase(:PlayerGameInput, this, list, AllBinary.newBasicArrayListD(), playerInputId)
        initFieldsScrollMapPlayerGameInput(this)
        AllBinary.initInputProcessors(this)
        this.geographicMapInterface_pScrollMapPlayerGameInput = geographicMapInterface
        this.inputList_pScrollMapPlayerGameInput = list
        AllBinary.init(this)
        nothing
end

function newScrollMapPlayerGameInput(geographicMapInterface::jOverloadType(:BasicGeographicMap), list::jOverloadType(:BasicArrayList), playerInputId)
    initializeJavaClass(ScrollMapPlayerGameInput)
    this = ScrollMapPlayerGameInput()
    initScrollMapPlayerGameInput(this, geographicMapInterface, list, playerInputId)
    this
end


function move(this::ScrollMapPlayerGameInput, dx, dy)
        local terrainTiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput)
        AllBinary.moveDXY(terrainTiledLayer, -dx, -dy)
        AllBinary.setDxDy(this.scrollMapEvent_pScrollMapPlayerGameInput, -dx, -dy)
        AllBinary.fireEvent(AllBinary.getInstance(ScrollMapEventHandler), this.scrollMapEvent_pScrollMapPlayerGameInput)
        nothing
end


function init(this::ScrollMapPlayerGameInput)
        this.maxBottom_pScrollMapPlayerGameInput = AllBinary.getSpecialHeight(this)
        this.maxRight_pScrollMapPlayerGameInput = AllBinary.getSpecialWidth(this)
        nothing
end


function scrollMiddleX(this::ScrollMapPlayerGameInput)
        local terrainTiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        AllBinary.move(this, -AllBinary.getXP(terrainTiledLayer), (0 % Int32))
        if AllBinary.getWidth(terrainTiledLayer) < AllBinary.getLastWidth(displayInfo)
            diffX = ((AllBinary.getLastWidth(displayInfo) - AllBinary.getWidth(terrainTiledLayer)) >> (1 % Int32))
            AllBinary.move(this, -diffX, (0 % Int32))
        else
            local diffX::Int32 = ((AllBinary.getWidth(terrainTiledLayer) - AllBinary.getLastWidth(displayInfo)) >> (1 % Int32))
            AllBinary.move(this, diffX, (0 % Int32))
        end
        nothing
end


function scrollY(this::ScrollMapPlayerGameInput, anchor)
        local terrainTiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        if anchor == staticGet_TOP(Graphics)
            AllBinary.putF(this.logUtil, "Top", this, "scrollY")
        elseif anchor == staticGet_BOTTOM(Graphics)
            AllBinary.putF(this.logUtil, "Bottom", this, "scrollY")
            diffY = (AllBinary.getHeight(terrainTiledLayer) - AllBinary.getLastHeight(displayInfo))
            AllBinary.move(this, (0 % Int32), diffY)
        elseif anchor == staticGet_VCENTER(Graphics)
            AllBinary.putF(this.logUtil, "Center", this, "scrollY")
            local diffY::Int32 = jDivide((AllBinary.getHeight(terrainTiledLayer) - AllBinary.getLastHeight(displayInfo)), (2 % Int32))
            AllBinary.move(this, (0 % Int32), diffY)
        else
            throw(jNewException("Exception", "No Such Anchor Supported"))
        end
        nothing
end


function up(this::ScrollMapPlayerGameInput)
        local y::Int32 = AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput)) - (10 % Int32)
        if AllBinary.keepOnMapMinY(this, y)
            AllBinary.move(this, (0 % Int32), -(10 % Int32))
        end
        nothing
end


function down(this::ScrollMapPlayerGameInput)
        local y::Int32 = jAdd(-AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput)), (10 % Int32))
        if AllBinary.keepOnMapMaxY(this, y)
            AllBinary.move(this, (0 % Int32), (10 % Int32))
        end
        nothing
end


function right(this::ScrollMapPlayerGameInput)
        local x::Int32 = jAdd(AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput)), (10 % Int32))
        if AllBinary.keepOnMapMinX(this, x)
            AllBinary.move(this, (10 % Int32), (0 % Int32))
        end
        nothing
end


function left(this::ScrollMapPlayerGameInput)
        local x::Int32 = -AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput)) - (10 % Int32)
        if AllBinary.keepOnMapMaxX(this, x)
            AllBinary.move(this, -(10 % Int32), (0 % Int32))
        end
        nothing
end


function initInputProcessors(this::ScrollMapPlayerGameInput)
        this.inputProcessorArray[staticGet_UP(Canvas) + 1] = AllBinary.newScrollMapUpGameInputProcessor(this)
        this.inputProcessorArray[staticGet_DOWN(Canvas) + 1] = AllBinary.newScrollMapDownGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_NUM9(Canvas) + 1] = AllBinary.newScrollMapRightGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_NUM7(Canvas) + 1] = AllBinary.newScrollMapLeftGameInputProcessor(this)
        AllBinary.init(GameInputProcessorUtil, this.inputProcessorArray)
        nothing
end


function processInputKey(this::ScrollMapPlayerGameInput, key)
        AllBinary.processEvent(this.inputProcessorArray[key + 1], AllBinary.getNullInstance(AllBinaryGameLayerManager), staticGet_NONE(GameKeyEvent))
        nothing
end


function processInput(this::ScrollMapPlayerGameInput, layerManager::jOverloadType(:AllBinaryLayerManager))
        try
            local size::Int32 = AllBinary.size(this.inputList_pScrollMapPlayerGameInput)
            local key::Int32 = (0 % Int32)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                local gameKeyEvent = (AllBinary.get(this.inputList_pScrollMapPlayerGameInput, index))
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
        local terrainTiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        if AllBinary.getHeight(terrainTiledLayer) > AllBinary.getLastHeight(displayInfo)
            return AllBinary.getHeight(terrainTiledLayer) - AllBinary.getLastHeight(displayInfo)
        else
            return jAdd(AllBinary.getLastHeight(displayInfo) - AllBinary.getHeight(terrainTiledLayer), AllBinary.getCellHeight(terrainTiledLayer))
        end
end


function getSpecialWidth(this::ScrollMapPlayerGameInput)
        local terrainTiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        if AllBinary.getWidth(terrainTiledLayer) > AllBinary.getLastWidth(displayInfo)
            return AllBinary.getWidth(terrainTiledLayer) - AllBinary.getLastWidth(displayInfo)
        else
            return jAdd(AllBinary.getLastWidth(displayInfo) - AllBinary.getWidth(terrainTiledLayer), AllBinary.getCellWidth(terrainTiledLayer))
        end
end


function keepOnMapMaxY(this::ScrollMapPlayerGameInput, newY)
        local y::Int32 = AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput))
        if y > this.maxBottom_pScrollMapPlayerGameInput + this.border_pScrollMapPlayerGameInput
            return false
        else
            return true
        end
end


function keepOnMapMinY(this::ScrollMapPlayerGameInput, newY)
        local y::Int32 = AllBinary.getYP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput))
        if y < -this.border_pScrollMapPlayerGameInput
            return false
        else
            return true
        end
end


function keepOnMapMaxX(this::ScrollMapPlayerGameInput, newX)
        local x::Int32 = AllBinary.getXP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput))
        if x < -this.maxRight_pScrollMapPlayerGameInput - this.border_pScrollMapPlayerGameInput
            return false
        else
            return true
        end
end


function keepOnMapMinX(this::ScrollMapPlayerGameInput, newX)
        local x::Int32 = AllBinary.getXP(AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface_pScrollMapPlayerGameInput))
        if x > this.border_pScrollMapPlayerGameInput
            return false
        else
            return true
        end
end

