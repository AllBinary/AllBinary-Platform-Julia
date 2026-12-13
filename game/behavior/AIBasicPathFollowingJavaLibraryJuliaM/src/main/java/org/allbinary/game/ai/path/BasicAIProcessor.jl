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
# package org.allbinary.game.ai.path
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.direction.Direction
# java-import org.allbinary.direction.DirectionFactory
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.math.AngleInfo
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil
# java-import org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo

mutable struct BasicAIProcessor <: JObject
    name_pBasicAIProcessor::Any
    geographicMapCellHistory_pBasicAIProcessor::Any
    geographicMapCellPositionBasicArrayList_pBasicAIProcessor::Any
    geographicMapCellPathHistoryInfo_pBasicAIProcessor::Any
    basicAI_pBasicAIProcessor::Any
    geographicMapDirectionUtil_pBasicAIProcessor::Any
    BasicAIProcessor() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsBasicAIProcessor(this::BasicAIProcessor)
    
    
    
    
    
    this.geographicMapDirectionUtil_pBasicAIProcessor = AllBinary.getInstance(GeographicMapDirectionUtil)
    nothing
end


function initBasicAIProcessor(this::BasicAIProcessor, name, geographicMapCellHistory::jOverloadType(:GeographicMapCellHistory), geographicMapCellPathHistoryInfo::jOverloadType(:GeographicMapCellPathHistoryInfo), chosenPathList::jOverloadType(:BasicArrayList), angleInfo::jOverloadType(:AngleInfo), seed)
        initFieldsBasicAIProcessor(this)
        this.name_pBasicAIProcessor = name
        this.geographicMapCellHistory_pBasicAIProcessor = geographicMapCellHistory
        this.geographicMapCellPositionBasicArrayList_pBasicAIProcessor = chosenPathList
        this.geographicMapCellPathHistoryInfo_pBasicAIProcessor = geographicMapCellPathHistoryInfo
        AllBinary.setName(this, name)
        AllBinary.setNewPath(this, geographicMapCellHistory, chosenPathList)
        this.basicAI_pBasicAIProcessor = AllBinary.newBasicDirectionAIHelper(AllBinary.getName(this), angleInfo)
        nothing
end

function newBasicAIProcessor(name, geographicMapCellHistory::jOverloadType(:GeographicMapCellHistory), geographicMapCellPathHistoryInfo::jOverloadType(:GeographicMapCellPathHistoryInfo), chosenPathList::jOverloadType(:BasicArrayList), angleInfo::jOverloadType(:AngleInfo), seed)
    initializeJavaClass(BasicAIProcessor)
    this = BasicAIProcessor()
    initBasicAIProcessor(this, name, geographicMapCellHistory, geographicMapCellPathHistoryInfo, chosenPathList, angleInfo, seed)
    this
end


function setNewPath(this::BasicAIProcessor, geographicMapCellHistory::jOverloadType(:GeographicMapCellHistory), chosenPathList::jOverloadType(:BasicArrayList))
        AllBinary.setGeographicMapCellHistory(this, geographicMapCellHistory)
        this.geographicMapCellPositionBasicArrayList_pBasicAIProcessor = chosenPathList
        AllBinary.init(this)
        nothing
end


function init(this::BasicAIProcessor)
        this.geographicMapCellPathHistoryInfo_pBasicAIProcessor = AllBinary.newGeographicMapCellPathHistoryInfo()
        AllBinary.setPreviousOnPathGeographicMapCellPosition(this.geographicMapCellPathHistoryInfo_pBasicAIProcessor, (AllBinary.get(this.geographicMapCellPositionBasicArrayList_pBasicAIProcessor, AllBinary.size(this.geographicMapCellPositionBasicArrayList_pBasicAIProcessor) - (1 % Int32))))
        AllBinary.setNextOnPathGeographicMapCellPosition(this.geographicMapCellPathHistoryInfo_pBasicAIProcessor, (AllBinary.get(this.geographicMapCellPositionBasicArrayList_pBasicAIProcessor, AllBinary.size(this.geographicMapCellPositionBasicArrayList_pBasicAIProcessor) - (1 % Int32))))
        AllBinary.update(this)
        nothing
end


function goTowardNextChosenOnPathPosition(this::BasicAIProcessor, currentGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local keyDirection::Int32 = -(1 % Int32)
        local goToGeographicMapCellPosition = AllBinary.getNextChosenOnPathGeographicMapCellPosition(this.geographicMapCellPathHistoryInfo_pBasicAIProcessor)
        local geographicMapDirectionData = AllBinary.getDirectionFromCellPositionToAdjacentCellPosition(this.geographicMapDirectionUtil_pBasicAIProcessor, currentGeographicMapCellPosition, goToGeographicMapCellPosition)
        if geographicMapDirectionData === AllBinary.getInstance(DirectionFactory).NOT_BORDERED_WITH
            geographicMapDirectionData = AllBinary.getDirectionFromCellPositionToCellPosition(this.geographicMapDirectionUtil_pBasicAIProcessor, currentGeographicMapCellPosition, goToGeographicMapCellPosition)
        end
        keyDirection = AllBinary.getAIKeyPressedFromDirection(this.basicAI_pBasicAIProcessor, geographicMapDirectionData)
        return keyDirection
end


function update(this::BasicAIProcessor)
        AllBinary.setNextUnvisitedOnPathGeographicMapCellPosition(this.geographicMapCellPathHistoryInfo_pBasicAIProcessor, AllBinary.getFirstUnvisited(AllBinary.getGeographicMapCellHistory(this)))
        AllBinary.setNextChosenOnPathGeographicMapCellPosition(this.geographicMapCellPathHistoryInfo_pBasicAIProcessor, AllBinary.getNextUnvisitedOnPathGeographicMapCellPosition(this.geographicMapCellPathHistoryInfo_pBasicAIProcessor))
        nothing
end


function processAI(this::BasicAIProcessor, myManager::jOverloadType(:AllBinaryLayerManager), currentGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local keyDirection::Int32 = -(1 % Int32)
        if AllBinary.contains(this.geographicMapCellPositionBasicArrayList_pBasicAIProcessor, currentGeographicMapCellPosition)
            AllBinary.update(this)
            keyDirection = AllBinary.goTowardNextChosenOnPathPosition(this, currentGeographicMapCellPosition)
            AllBinary.setPreviousOnPathGeographicMapCellPosition(this.geographicMapCellPathHistoryInfo_pBasicAIProcessor, currentGeographicMapCellPosition)
        else
            keyDirection = AllBinary.goTowardNextChosenOnPathPosition(this, currentGeographicMapCellPosition)
        end
        return keyDirection
end


function getName(this::BasicAIProcessor)
        return this.name_pBasicAIProcessor
end


function setName(this::BasicAIProcessor, name)
        this.name_pBasicAIProcessor = name
        nothing
end


function getGeographicMapCellPathHistoryInfo(this::BasicAIProcessor)
        return this.geographicMapCellPathHistoryInfo_pBasicAIProcessor
end


function setGeographicMapCellPathHistoryInfo(this::BasicAIProcessor, geographicMapCellPathHistoryInfo::jOverloadType(:GeographicMapCellPathHistoryInfo))
        this.geographicMapCellPathHistoryInfo_pBasicAIProcessor = geographicMapCellPathHistoryInfo
        nothing
end


function getGeographicMapCellHistory(this::BasicAIProcessor)
        return this.geographicMapCellHistory_pBasicAIProcessor
end


function setGeographicMapCellHistory(this::BasicAIProcessor, geographicMapCellHistory::jOverloadType(:GeographicMapCellHistory))
        this.geographicMapCellHistory_pBasicAIProcessor = geographicMapCellHistory
        nothing
end

