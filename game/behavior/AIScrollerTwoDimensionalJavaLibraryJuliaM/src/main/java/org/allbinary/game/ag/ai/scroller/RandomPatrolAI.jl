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
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.game.rand.MyRandomFactory
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.util.ABHashtable

# extends BasePatrolAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RandomPatrolAI <: JObject
    changedDirection_pRandomPatrolAI::Bool
    RandomPatrolAI() = new(false)
end


function initFieldsRandomPatrolAI(this::RandomPatrolAI)
    this.changedDirection_pRandomPatrolAI = true
    nothing
end


function initRandomPatrolAI(this::RandomPatrolAI, hashtable::jOverloadType(:ABHashtable), ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:BasePatrolAI, this, hashtable, ownerLayerInterface, gameInput)
        initFieldsRandomPatrolAI(this)
        AllBinary.updateRandomDistance(this)
        nothing
end

function newRandomPatrolAI(hashtable::jOverloadType(:ABHashtable), ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(RandomPatrolAI)
    this = RandomPatrolAI()
    initRandomPatrolAI(this, hashtable, ownerLayerInterface, gameInput)
    this
end


function updateRandomDistance(this::RandomPatrolAI)
        this.currentDistance = AllBinary.getAbsoluteNextInt(AllBinary.getInstance(MyRandomFactory), AllBinary.intValue(this.maxDistance))
        nothing
end


function processAI(this::RandomPatrolAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        jSuperInvoke(AllBinary.update, BasePatrolAI, this)
        jSuperInvoke(AllBinary.processKeyAI, BasePatrolAI, this, this.keyDirection)
        if this.changedDirection_pRandomPatrolAI
            jSuperInvoke(AllBinary.processKeyAI, BasePatrolAI, this, staticGet_KEY_NUM1(Canvas))
            AllBinary.updateRandomDistance(this)
            this.changedDirection_pRandomPatrolAI = false
        end
        nothing
end


function nextDirection(this::RandomPatrolAI)
        jSuperInvoke(AllBinary.nextDirection, BasePatrolAI, this)
        this.changedDirection_pRandomPatrolAI = true
        nothing
end

