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
# java-import org.allbinary.game.ai.BasicAI
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.rand.MyRandomFactory
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.media.audio.PlayerQueue
# java-import org.allbinary.media.audio.SecondaryPlayerQueueFactory
# java-import org.allbinary.media.audio.Sound
# java-import org.allbinary.time.TimeDelayHelper
# java-import org.allbinary.util.ABHashtable

# extends BasicAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HorizontalScreenPatrolAI <: JObject
    keyDirection::Int32
    displayInfoSingleton_pHorizontalScreenPatrolAI::Any
    firingX_pHorizontalScreenPatrolAI::Int32
    firedIndex_pHorizontalScreenPatrolAI::Int32
    MAX_FIRE_pHorizontalScreenPatrolAI::Int32
    timeDelayHelper_pHorizontalScreenPatrolAI::Any
    secondaryPlayerQueue_pHorizontalScreenPatrolAI::Any
    sound_pHorizontalScreenPatrolAI::Any
    HorizontalScreenPatrolAI() = new(Int32(0), nothing, Int32(0), Int32(0), Int32(0), nothing, nothing, nothing)
end

const HorizontalScreenPatrolAI_SOUNDValue = Ref{Any}(nothing)
const HorizontalScreenPatrolAI_SOUNDSet = Ref(false)
function staticGet_SOUND(::Type{HorizontalScreenPatrolAI})
    if !HorizontalScreenPatrolAI_SOUNDSet[]
        HorizontalScreenPatrolAI_SOUNDSet[] = true
        HorizontalScreenPatrolAI_SOUNDValue[] = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (433 % Int32))
    end
    HorizontalScreenPatrolAI_SOUNDValue[]
end
function staticSet_SOUND(::Type{HorizontalScreenPatrolAI}, value)
    HorizontalScreenPatrolAI_SOUNDSet[] = true
    HorizontalScreenPatrolAI_SOUNDValue[] = value
end

function initFieldsHorizontalScreenPatrolAI(this::HorizontalScreenPatrolAI)
    this.keyDirection = staticGet_LEFT(Canvas)
    this.displayInfoSingleton_pHorizontalScreenPatrolAI = AllBinary.getInstance(DisplayInfoSingleton)
    this.firingX_pHorizontalScreenPatrolAI = AllBinary.getLastHalfWidth(this.displayInfoSingleton_pHorizontalScreenPatrolAI)
    this.firedIndex_pHorizontalScreenPatrolAI = (0 % Int32)
    this.MAX_FIRE_pHorizontalScreenPatrolAI = (28 % Int32)
    this.timeDelayHelper_pHorizontalScreenPatrolAI = AllBinary.newTimeDelayHelper((240 % Int32))
    this.secondaryPlayerQueue_pHorizontalScreenPatrolAI = AllBinary.getInstance(SecondaryPlayerQueueFactory)
    
    nothing
end


function initHorizontalScreenPatrolAI(this::HorizontalScreenPatrolAI, hashtable::jOverloadType(:ABHashtable), ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:BasicAI, this, ownerLayerInterface, gameInput)
        initFieldsHorizontalScreenPatrolAI(this)
        this.sound_pHorizontalScreenPatrolAI = (AllBinary.get(hashtable, staticGet_SOUND(HorizontalScreenPatrolAI)))
        if this.sound_pHorizontalScreenPatrolAI === nothing
            throw(jNewException("Exception", "No Sound Provided!!"))
        end
        nothing
end

function newHorizontalScreenPatrolAI(hashtable::jOverloadType(:ABHashtable), ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(HorizontalScreenPatrolAI)
    this = HorizontalScreenPatrolAI()
    initHorizontalScreenPatrolAI(this, hashtable, ownerLayerInterface, gameInput)
    this
end


function processAI(this::HorizontalScreenPatrolAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        jSuperInvoke(AllBinary.processKeyAI, BasicAI, this, this.keyDirection)
        if AllBinary.isTimeTNT(this.timeDelayHelper_pHorizontalScreenPatrolAI)
            local layerInterface = AllBinary.getOwnerLayerInterface(this)
            local currentOwnerLayerX::Int32 = AllBinary.getXP(layerInterface)
            if currentOwnerLayerX < -AllBinary.getWidth(layerInterface)
                local y::Int32 = AllBinary.getAbsoluteNextIntAllowZero(AllBinary.getInstance(MyRandomFactory), (50 % Int32))
                AllBinary.setPosition(layerInterface, jAdd(jAdd(AllBinary.getLastWidth(this.displayInfoSingleton_pHorizontalScreenPatrolAI), AllBinary.getWidth(layerInterface)), (50 % Int32)), y, AllBinary.getZP(layerInterface))
                this.firedIndex_pHorizontalScreenPatrolAI = (0 % Int32)
                this.firingX_pHorizontalScreenPatrolAI = jAdd(AllBinary.getLastHalfWidth(this.displayInfoSingleton_pHorizontalScreenPatrolAI), AllBinary.getNextInt(AllBinary.getInstance(MyRandomFactory), AllBinary.getLastHalfWidth(this.displayInfoSingleton_pHorizontalScreenPatrolAI)))
                AllBinary.add(this.secondaryPlayerQueue_pHorizontalScreenPatrolAI, this.sound_pHorizontalScreenPatrolAI)
            end
            if currentOwnerLayerX < this.firingX_pHorizontalScreenPatrolAI && currentOwnerLayerX > -AllBinary.getWidth(layerInterface)
                jSuperInvoke(AllBinary.processKeyAI, BasicAI, this, staticGet_KEY_NUM1(Canvas))
                local gameLayerManager = (allBinaryLayerManager)
                local FIRE::Int32 = (jAdd(AllBinary.getCurrentLevel(AllBinary.getGameInfo(gameLayerManager)), (12 % Int32))) >> (2 % Int32)
                if FIRE > this.MAX_FIRE_pHorizontalScreenPatrolAI
                    FIRE = this.MAX_FIRE_pHorizontalScreenPatrolAI
                end
                if this.firedIndex_pHorizontalScreenPatrolAI > FIRE
                    this.firedIndex_pHorizontalScreenPatrolAI = (0 % Int32)
                    this.firingX_pHorizontalScreenPatrolAI = staticGet_MIN_VALUE(Integer)
                end
                this.firedIndex_pHorizontalScreenPatrolAI += Int32(1)
            end
        end
        nothing
end


function nextDirection(this::HorizontalScreenPatrolAI)
        nothing
        nothing
end

