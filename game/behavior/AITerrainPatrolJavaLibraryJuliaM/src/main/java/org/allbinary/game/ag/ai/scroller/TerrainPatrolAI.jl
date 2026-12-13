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
# package org.allbinary.game.ag.ai.scroller
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.game.terrain.BasicTerrainInfo
# java-import org.allbinary.game.terrain.TerrainEvent
# java-import org.allbinary.game.terrain.TerrainEventCircularStaticPool
# java-import org.allbinary.game.terrain.TerrainEventHandler
# java-import org.allbinary.game.terrain.TerrainEventListener
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.math.Angle
# java-import org.allbinary.math.AngleFactory
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList

# extends PacePatrolAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TerrainPatrolAI <: JObject
    terrainEventListener::Any
    DOWN::Any
    CLIFF::Any
    TerrainPatrolAI() = new(nothing, nothing, nothing)
end


function initFieldsTerrainPatrolAI(this::TerrainPatrolAI)
    this.terrainEventListener = AllBinary.newTerrainEventListener()
    this.DOWN = AllBinary.getInstance(AngleFactory).DOWN
    this.CLIFF = AllBinary.newBasicTerrainInfo(this.DOWN)
    nothing
end


function initTerrainPatrolAI(this::TerrainPatrolAI, hashtable::jOverloadType(:ABHashtable), ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:PacePatrolAI, this, hashtable, ownerLayerInterface, gameInput)
        initFieldsTerrainPatrolAI(this)
        AllBinary.addListener(AllBinary.getInstance(TerrainEventHandler, ownerLayerInterface), this.terrainEventListener)
        AllBinary.onTerrainEvent(this.terrainEventListener, AllBinary.getNext(AllBinary.getInstance(TerrainEventCircularStaticPool), this.CLIFF))
        nothing
end

function newTerrainPatrolAI(hashtable::jOverloadType(:ABHashtable), ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(TerrainPatrolAI)
    this = TerrainPatrolAI()
    initTerrainPatrolAI(this, hashtable, ownerLayerInterface, gameInput)
    this
end


function update(this::TerrainPatrolAI)
        jSuperInvoke(AllBinary.update, PacePatrolAI, this)
        AllBinary.changeDirectionIfCliffReached(this)
        nothing
end


function changeDirectionIfCliffReached(this::TerrainPatrolAI)
        local list = AllBinary.getList(this.terrainEventListener)
        local size::Int32 = AllBinary.size(list)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            local terrainEvent = (AllBinary.removeAt(list, index))
            local basicTerrainInfo = AllBinary.getBasicTerrainInfo(terrainEvent)
            local angle = AllBinary.getAngle(basicTerrainInfo)
            if angle === this.DOWN
                AllBinary.nextDirection(this)
                if !this.isFollowLimitedByTerrain
                    AllBinary.putF(this.logUtil, "Following Limited", this, "onTerrainEvent")
                    this.isFollowLimitedByTerrain = true
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

