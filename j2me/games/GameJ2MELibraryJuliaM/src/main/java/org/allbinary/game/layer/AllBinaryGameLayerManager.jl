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
# package org.allbinary.game.layer
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.game.input.NullPlayerGameInputComposite
# java-import org.allbinary.game.input.PlayerGameInputCompositeInterface
# java-import org.allbinary.graphics.ItemColorFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.layer.LayerProcessor
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.util.BasicArrayList

# extends AllBinaryLayerManager: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AllBinaryGameLayerManager <: JObject
    backgroundBasicColor::Any
    foregroundBasicColor::Any
    gameInfo::Any
    playerGameInputCompositeInterface::Any
    AllBinaryGameLayerManager() = new(nothing, nothing, nothing, nothing)
end

const AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGERValue = Ref{Any}(nothing)
const AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGERSet = Ref(false)
function staticGet_NULL_ALLBINARY_LAYER_MANAGER(::Type{AllBinaryGameLayerManager})
    if !AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGERSet[]
        AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGERSet[] = true
        AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGERValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGERValue[]
end
function staticSet_NULL_ALLBINARY_LAYER_MANAGER(::Type{AllBinaryGameLayerManager}, value)
    AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGERSet[] = true
    AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGERValue[] = value
end
const AllBinaryGameLayerManager_IDValue = Ref{Any}(nothing)
const AllBinaryGameLayerManager_IDSet = Ref(false)
function staticGet_ID(::Type{AllBinaryGameLayerManager})
    if !AllBinaryGameLayerManager_IDSet[]
        AllBinaryGameLayerManager_IDSet[] = true
        AllBinaryGameLayerManager_IDValue[] = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (22 % Int32))
    end
    AllBinaryGameLayerManager_IDValue[]
end
function staticSet_ID(::Type{AllBinaryGameLayerManager}, value)
    AllBinaryGameLayerManager_IDSet[] = true
    AllBinaryGameLayerManager_IDValue[] = value
end

function initFieldsAllBinaryGameLayerManager(this::AllBinaryGameLayerManager)
    
    
    
    this.playerGameInputCompositeInterface = staticGet_NULL_PLAYER_GAME_INPUT_COMPOSITE(NullPlayerGameInputComposite)
    nothing
end


function getNullInstance(::Type{AllBinaryGameLayerManager})
        if staticGet_NULL_ALLBINARY_LAYER_MANAGER(AllBinaryGameLayerManager) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_NULL_ALLBINARY_LAYER_MANAGER(AllBinaryGameLayerManager, AllBinary.newAllBinaryGameLayerManager(AllBinary.getInstance(BasicColorFactory).BLACK, AllBinary.getInstance(BasicColorFactory).WHITE, staticGet_NONE(GameInfo)))
        end
        return (staticGet_NULL_ALLBINARY_LAYER_MANAGER(AllBinaryGameLayerManager))
end


function initAllBinaryGameLayerManager(this::AllBinaryGameLayerManager, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor), gameInfo::jOverloadType(:GameInfo))
        jInitBase(:AllBinaryLayerManager, this)
        initFieldsAllBinaryGameLayerManager(this)
        this.backgroundBasicColor = backgroundBasicColor
        this.foregroundBasicColor = foregroundBasicColor
        local itemColorFactory = AllBinary.getInstance(ItemColorFactory)
        itemColorFactory.INVERT_PAINT = AllBinary.intValue(this.backgroundBasicColor)
        itemColorFactory.PAINT = AllBinary.intValue(this.foregroundBasicColor)
        this.gameInfo = gameInfo
        nothing
end

function newAllBinaryGameLayerManager(backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor), gameInfo::jOverloadType(:GameInfo))
    initializeJavaClass(AllBinaryGameLayerManager)
    this = AllBinaryGameLayerManager()
    initAllBinaryGameLayerManager(this, backgroundBasicColor, foregroundBasicColor, gameInfo)
    this
end


function getLayerManager(this::AllBinaryGameLayerManager)
        return this
end


function init(this::AllBinaryGameLayerManager)
        nothing
        nothing
end


function getBackgroundBasicColor(this::AllBinaryGameLayerManager)
        return this.backgroundBasicColor
end


function setBackgroundBasicColor(this::AllBinaryGameLayerManager, backgroundBasicColor::jOverloadType(:BasicColor))
        this.backgroundBasicColor = backgroundBasicColor
        AllBinary.getInstance(ItemColorFactory).INVERT_PAINT = AllBinary.intValue(this.backgroundBasicColor)
        nothing
end


function getForegroundBasicColor(this::AllBinaryGameLayerManager)
        return this.foregroundBasicColor
end


function setForegroundBasicColor(this::AllBinaryGameLayerManager, foregroundBasicColor::jOverloadType(:BasicColor))
        this.foregroundBasicColor = foregroundBasicColor
        AllBinary.getInstance(ItemColorFactory).PAINT = AllBinary.intValue(this.foregroundBasicColor)
        nothing
end


function getGameInfo(this::AllBinaryGameLayerManager)
        return this.gameInfo
end


function setGameInfo(this::AllBinaryGameLayerManager, gameInfo::jOverloadType(:GameInfo))
        this.gameInfo = gameInfo
        nothing
end


function setLayerProcessorList(this::AllBinaryGameLayerManager, list::jOverloadType(:BasicArrayList))
        local layerProcessorInterfaceArray = jNewArray(Any, AllBinary.size(list), nothing)
        local size::Int32 = jArrayLength(layerProcessorInterfaceArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            layerProcessorInterfaceArray[index + 1] = (list.objectArray[index + 1])
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.setLayerProcessorArray(this, layerProcessorInterfaceArray)
        nothing
end


function setPlayerGameInputCompositeInterface(this::AllBinaryGameLayerManager, playerGameInputCompositeInterface::jOverloadType(:PlayerGameInputCompositeInterface))
        this.playerGameInputCompositeInterface = playerGameInputCompositeInterface
        nothing
end


function getPlayerGameInputCompositeInterface(this::AllBinaryGameLayerManager)
        return this.playerGameInputCompositeInterface
end

