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
# java-import org.allbinary.game.ag.ai.ArrayAI
# java-import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.util.ABHashtable
# java-interfaces RandomPatrolFlockingFiringAIFactory ArtificialIntelligenceInterfaceFactoryInterface

mutable struct RandomPatrolFlockingFiringAIFactory <: JObject
    RandomPatrolFlockingFiringAIFactory() = new()
end


function initFieldsRandomPatrolFlockingFiringAIFactory(this::RandomPatrolFlockingFiringAIFactory)
    nothing
end

function initRandomPatrolFlockingFiringAIFactory(this::RandomPatrolFlockingFiringAIFactory)
    initFieldsRandomPatrolFlockingFiringAIFactory(this)
end

function newRandomPatrolFlockingFiringAIFactory()
    this = RandomPatrolFlockingFiringAIFactory()
    initRandomPatrolFlockingFiringAIFactory(this)
    this
end


function getInstance(this::RandomPatrolFlockingFiringAIFactory, hashtable::jOverloadType(:ABHashtable), ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        local artificialIntelligenceInterface = jNewArray(Any, (2 % Int32), nothing)
        artificialIntelligenceInterface[(0 % Int32) + 1] = AllBinary.newRandomPatrolAI(hashtable, ownerLayerInterface, gameInput)
        artificialIntelligenceInterface[(1 % Int32) + 1] = AllBinary.newTimedFireAI((1800 % Int32), ownerLayerInterface, gameInput)
        return AllBinary.newArrayAI(artificialIntelligenceInterface, ownerLayerInterface, gameInput)
end

