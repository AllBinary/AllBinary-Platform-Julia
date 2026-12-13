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
# package org.allbinary.media.graphics.geography.map.racetrack.drop
# java-import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.game.layer.drop.DropLayerFactory
# java-import org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool
# java-import org.allbinary.game.layer.pickup.RaceTrackPickupLayer
# java-import org.allbinary.game.rand.MyRandomFactory
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition

# extends RaceTrackDropCellPositionGenerator: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackRandomDropCellPositionGenerator <: JObject
    myRandomFactory_pRaceTrackRandomDropCellPositionGenerator::Any
    cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator::Int32
    totalCells_pRaceTrackRandomDropCellPositionGenerator::Int32
    rowArray_pRaceTrackRandomDropCellPositionGenerator::Any
    columnArray_pRaceTrackRandomDropCellPositionGenerator::Any
    cellWidth_pRaceTrackRandomDropCellPositionGenerator::Int32
    cellHeight_pRaceTrackRandomDropCellPositionGenerator::Int32
    RaceTrackRandomDropCellPositionGenerator() = new(nothing, Int32(0), Int32(0), nothing, nothing, Int32(0), Int32(0))
end

const RaceTrackRandomDropCellPositionGenerator_SINGLETONValue = Ref{Any}(nothing)
const RaceTrackRandomDropCellPositionGenerator_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{RaceTrackRandomDropCellPositionGenerator})
    if !RaceTrackRandomDropCellPositionGenerator_SINGLETONSet[]
        RaceTrackRandomDropCellPositionGenerator_SINGLETONSet[] = true
        RaceTrackRandomDropCellPositionGenerator_SINGLETONValue[] = AllBinary.newRaceTrackRandomDropCellPositionGenerator()
    end
    RaceTrackRandomDropCellPositionGenerator_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{RaceTrackRandomDropCellPositionGenerator}, value)
    RaceTrackRandomDropCellPositionGenerator_SINGLETONSet[] = true
    RaceTrackRandomDropCellPositionGenerator_SINGLETONValue[] = value
end

function initFieldsRaceTrackRandomDropCellPositionGenerator(this::RaceTrackRandomDropCellPositionGenerator)
    this.myRandomFactory_pRaceTrackRandomDropCellPositionGenerator = AllBinary.getInstance(MyRandomFactory)
    this.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator = (3 % Int32)
    this.totalCells_pRaceTrackRandomDropCellPositionGenerator = this.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator * this.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator
    this.rowArray_pRaceTrackRandomDropCellPositionGenerator = Int32[(0 % Int32), (1 % Int32), (2 % Int32), (0 % Int32), (1 % Int32), (2 % Int32), (0 % Int32), (1 % Int32), (2 % Int32)]
    this.columnArray_pRaceTrackRandomDropCellPositionGenerator = Int32[(0 % Int32), (0 % Int32), (0 % Int32), (1 % Int32), (1 % Int32), (1 % Int32), (2 % Int32), (2 % Int32), (2 % Int32)]
    
    
    nothing
end


function getInstance(::Type{RaceTrackRandomDropCellPositionGenerator})
        return staticGet_SINGLETON(RaceTrackRandomDropCellPositionGenerator)
end


function initRaceTrackRandomDropCellPositionGenerator(this::RaceTrackRandomDropCellPositionGenerator)
        jInitBase(:RaceTrackDropCellPositionGenerator, this)
        initFieldsRaceTrackRandomDropCellPositionGenerator(this)
        nothing
        nothing
end

function newRaceTrackRandomDropCellPositionGenerator()
    initializeJavaClass(RaceTrackRandomDropCellPositionGenerator)
    this = RaceTrackRandomDropCellPositionGenerator()
    initRaceTrackRandomDropCellPositionGenerator(this)
    this
end


function update(this::RaceTrackRandomDropCellPositionGenerator, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager), geographicMapInterface::jOverloadType(:BasicGeographicMap))
        jSuperInvoke(AllBinary.update, RaceTrackDropCellPositionGenerator, this, allBinaryGameLayerManager, geographicMapInterface)
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        this.cellWidth_pRaceTrackRandomDropCellPositionGenerator = jDivide(AllBinary.getCellWidth(tiledLayer), this.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator)
        this.cellHeight_pRaceTrackRandomDropCellPositionGenerator = jDivide(AllBinary.getCellHeight(tiledLayer), this.cellsPerRowOrColumn_pRaceTrackRandomDropCellPositionGenerator)
        nothing
end


function drop(this::RaceTrackRandomDropCellPositionGenerator, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager), index)
        local geographicMapCellPosition = (AllBinary.get(this.list, index))
        local point = AllBinary.getPoint(geographicMapCellPosition)
        local randomCell::Int32 = AllBinary.getAbsoluteNextInt(this.myRandomFactory_pRaceTrackRandomDropCellPositionGenerator, this.totalCells_pRaceTrackRandomDropCellPositionGenerator)
        local row::Int32 = this.rowArray_pRaceTrackRandomDropCellPositionGenerator[randomCell + 1]
        local column::Int32 = this.columnArray_pRaceTrackRandomDropCellPositionGenerator[randomCell + 1]
        local x::Int32 = jAdd(AllBinary.getX(point), (row * this.cellWidth_pRaceTrackRandomDropCellPositionGenerator))
        local y::Int32 = jAdd(AllBinary.getY(point), (column * this.cellHeight_pRaceTrackRandomDropCellPositionGenerator))
        local pickedUpLayerInterfaceFactory = AllBinary.getRandomInstance(AllBinary.getInstance(DropLayerFactory))
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(this.raceTrackGeographicMap)
        local pickupLayer = (AllBinary.getInstanceXYZ(AllBinary.getInstance(PickupLayerCircularStaticPool), pickedUpLayerInterfaceFactory, x, y, jAdd(AllBinary.getZP(tiledLayer), (3 % Int32))))
        AllBinary.setTiledLayer(pickupLayer, tiledLayer)
        AllBinary.append(allBinaryLayerManager, pickupLayer)
        nothing
end

