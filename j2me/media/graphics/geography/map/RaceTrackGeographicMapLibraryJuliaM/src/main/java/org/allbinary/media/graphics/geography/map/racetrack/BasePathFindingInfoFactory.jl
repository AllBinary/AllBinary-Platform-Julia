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
# package org.allbinary.media.graphics.geography.map.racetrack

mutable struct BasePathFindingInfoFactory <: JObject
    logUtil::Any
    BasePathFindingInfoFactory() = new()
end


function initFieldsBasePathFindingInfoFactory(this::BasePathFindingInfoFactory)
    this.logUtil = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initBasePathFindingInfoFactory(this::BasePathFindingInfoFactory)
    initFieldsBasePathFindingInfoFactory(this)
end

function newBasePathFindingInfoFactory()
    this = BasePathFindingInfoFactory()
    initBasePathFindingInfoFactory(this)
    this
end


function init(this::BasePathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray)
        #= Java local class: move it to the top level
mutable struct RaceTrackGeographicMapCellPositionFactoryInitVisitor <: JObject
    startLineId::Int32
    finishLineId::Int32
    pathFindingInfoFactory::Any
    geographicMapInterface::Any
    pathFindingInfo::Any
    mapArray::Any
    RaceTrackGeographicMapCellPositionFactoryInitVisitor() = new()
end


function initFieldsRaceTrackGeographicMapCellPositionFactoryInitVisitor(this::RaceTrackGeographicMapCellPositionFactoryInitVisitor)
    this.startLineId = Int32(0)
    this.finishLineId = Int32(0)
    this.pathFindingInfoFactory = nothing
    this.geographicMapInterface = nothing
    this.pathFindingInfo = nothing
    this.mapArray = nothing
            
            
            
            
            
            
    nothing
end
        

function initRaceTrackGeographicMapCellPositionFactoryInitVisitor(this::RaceTrackGeographicMapCellPositionFactoryInitVisitor, pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray)
        initFieldsRaceTrackGeographicMapCellPositionFactoryInitVisitor(this)
                this.pathFindingInfoFactory = pathFindingInfoFactory
                this.geographicMapInterface = geographicMapInterface
                this.pathFindingInfo = pathFindingInfo
                this.mapArray = mapArray
                local raceTrackGeographicMapCellTypeFactory = AllBinary.getGeographicMapCellTypeFactory(geographicMapInterface)
                this.startLineId = AllBinary.getStartType(raceTrackGeographicMapCellTypeFactory)
                this.finishLineId = AllBinary.getEndType(raceTrackGeographicMapCellTypeFactory)
        nothing
end

function newRaceTrackGeographicMapCellPositionFactoryInitVisitor(pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray)
    this = RaceTrackGeographicMapCellPositionFactoryInitVisitor()
    initRaceTrackGeographicMapCellPositionFactoryInitVisitor(this, pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray)
    this
end
        

function visit(this::RaceTrackGeographicMapCellPositionFactoryInitVisitor, tiledLayer, cellPosition)
                local row::Int32 = AllBinary.getRow(cellPosition)
                local column::Int32 = AllBinary.getColumn(cellPosition)
                try
                    local cellTypeId::Int32 = this.mapArray[row + 1][column + 1]
                    local geographicCellType::Int32 = AllBinary.getCellTypeFromMapCellTypeInt(this.geographicMapInterface, cellTypeId)
                    if geographicCellType == this.startLineId
                        AllBinary.addStartPathFindingNode(this.pathFindingInfoFactory, this.pathFindingInfo, cellPosition)
                    end
                    if geographicCellType == this.finishLineId
                        if geographicCellType == this.startLineId
                            AllBinary.addEndPathFindingNode(this.pathFindingInfoFactory, this.pathFindingInfo, AllBinary.getInstance(AllBinary.getGeographicMapCellPositionFactoryInterface(this.geographicMapInterface), this.geographicMapInterface, AllBinary.getColumn(cellPosition), AllBinary.getRow(cellPosition), AllBinary.getColumns(tiledLayer), AllBinary.getRows(tiledLayer), AllBinary.getCellWidth(tiledLayer), AllBinary.getCellHeight(tiledLayer)))
                        else
                            AllBinary.addEndPathFindingNode(this.pathFindingInfoFactory, this.pathFindingInfo, cellPosition)
                        end
                    end
                    local raceTrackGeographicMapCellTypeFactory = AllBinary.getGeographicMapCellTypeFactory(this.geographicMapInterface)
                    local geographicMapCellTypeFactory = AllBinary.getInstance(GeographicMapCellTypeFactory)
                    if AllBinary.isPath(raceTrackGeographicMapCellTypeFactory, AllBinary.get(geographicMapCellTypeFactory, geographicCellType))
                        AllBinary.track(AllBinary.getInstance(RaceTrackRoadsGeographicMapCellHistoryFactory), cellPosition)
                    else
                        nothing
                    end
                catch e
                    local commonSeps = AllBinary.getInstance(CommonSeps)
                    AllBinary.put(this.pathFindingInfoFactory.logUtil, AllBinary.toString(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(newStringMaker(), commonSeps.BRACKET_OPEN), row), commonSeps.BRACKET_CLOSE), commonSeps.BRACKET_OPEN), column), "] in ["), jArrayLength(this.mapArray)), commonSeps.BRACKET_CLOSE), commonSeps.BRACKET_OPEN), jArrayLength(this.mapArray[Int32(0) + 1])), commonSeps.BRACKET_CLOSE)), this, "visit", e)
                    throw(e)
                end
        nothing
end
=#
        AllBinary.visit(AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface), newRaceTrackGeographicMapCellPositionFactoryInitVisitor(this, geographicMapInterface, pathFindingInfo, mapArray))
        nothing
end


function addStartPathFindingNode(this::BasePathFindingInfoFactory, pathFindingInfo, startGeographicMapCellPosition)
        AllBinary.addStartPathFindingNode(pathFindingInfo, newPathFindingNode(AllBinary.getInstance(NullUtil).NULL_OBJECT, startGeographicMapCellPosition))
        nothing
end


function addEndPathFindingNode(this::BasePathFindingInfoFactory, pathFindingInfo, endGeographicMapCellPosition)
        AllBinary.addEndPathFindingNode(pathFindingInfo, newPathFindingNode(AllBinary.getInstance(NullUtil).NULL_OBJECT, endGeographicMapCellPosition))
        nothing
end


function getInstancePathFindingInfo(this::BasePathFindingInfoFactory, geographicMapInterface, graphArray)
        throw(jNewException("RuntimeException", ""))
end

