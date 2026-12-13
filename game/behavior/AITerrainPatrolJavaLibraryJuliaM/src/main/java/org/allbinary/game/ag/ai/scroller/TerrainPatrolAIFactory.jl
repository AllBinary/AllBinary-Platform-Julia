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
# java-import org.allbinary.ai.ArtificialIntelligenceInterface
# java-import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.util.ABHashtable
# java-interfaces TerrainPatrolAIFactory ArtificialIntelligenceInterfaceFactoryInterface

mutable struct TerrainPatrolAIFactory <: JObject
    TerrainPatrolAIFactory() = new()
end


function initFieldsTerrainPatrolAIFactory(this::TerrainPatrolAIFactory)
    nothing
end

function initTerrainPatrolAIFactory(this::TerrainPatrolAIFactory)
    initFieldsTerrainPatrolAIFactory(this)
end

function newTerrainPatrolAIFactory()
    this = TerrainPatrolAIFactory()
    initTerrainPatrolAIFactory(this)
    this
end


function getInstance(this::TerrainPatrolAIFactory, hashtable::jOverloadType(:ABHashtable), ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        AllBinary.put(hashtable, staticGet_MAX_DISTANCE(BasePatrolAI), AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (220 % Int32)))
        return AllBinary.newTerrainPatrolAI(hashtable, ownerLayerInterface, gameInput)
end

