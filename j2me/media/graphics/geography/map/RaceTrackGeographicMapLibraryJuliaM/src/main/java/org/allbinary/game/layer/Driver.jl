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
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory

mutable struct Driver <: JObject
    turnSpeed_pDriver::Any
    trackPathSelectionSkill_pDriver::Any
    aggression_pDriver::Any
    Driver() = new(nothing, nothing, nothing)
end

const Driver_NULL_DRIVERValue = Ref{Any}(nothing)
const Driver_NULL_DRIVERSet = Ref(false)
function staticGet_NULL_DRIVER(::Type{Driver})
    if !Driver_NULL_DRIVERSet[]
        Driver_NULL_DRIVERSet[] = true
        Driver_NULL_DRIVERValue[] = AllBinary.newDriver(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (0 % Int32)), AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (0 % Int32)), AllBinary.newAggression(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (0 % Int32)), AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (0 % Int32)), AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (0 % Int32))))
    end
    Driver_NULL_DRIVERValue[]
end
function staticSet_NULL_DRIVER(::Type{Driver}, value)
    Driver_NULL_DRIVERSet[] = true
    Driver_NULL_DRIVERValue[] = value
end

function initFieldsDriver(this::Driver)
    this.turnSpeed_pDriver = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (0 % Int32))
    this.trackPathSelectionSkill_pDriver = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (0 % Int32))
    
    nothing
end


function initDriver(this::Driver, turnSpeed::jOverloadType(:Integer), trackPathSelectionSkill::jOverloadType(:Integer), aggression::jOverloadType(:Aggression))
        initFieldsDriver(this)
        AllBinary.setTurnSpeed(this, turnSpeed)
        AllBinary.setTrackPathSelectionSkill(this, trackPathSelectionSkill)
        this.aggression_pDriver = aggression
        nothing
end

function newDriver(turnSpeed::jOverloadType(:Integer), trackPathSelectionSkill::jOverloadType(:Integer), aggression::jOverloadType(:Aggression))
    initializeJavaClass(Driver)
    this = Driver()
    initDriver(this, turnSpeed, trackPathSelectionSkill, aggression)
    this
end


function getTurnSpeed(this::Driver)
        return this.turnSpeed_pDriver
end


function setTurnSpeed(this::Driver, turnSpeed::jOverloadType(:Integer))
        this.turnSpeed_pDriver = turnSpeed
        nothing
end


function getTrackPathSelectionSkill(this::Driver)
        return this.trackPathSelectionSkill_pDriver
end


function setTrackPathSelectionSkill(this::Driver, trackPathSelectionSkill::jOverloadType(:Integer))
        this.trackPathSelectionSkill_pDriver = trackPathSelectionSkill
        nothing
end


function getAggression(this::Driver)
        return this.aggression_pDriver
end


function setAggression(this::Driver, aggression::jOverloadType(:Aggression))
        this.aggression_pDriver = aggression
        nothing
end

