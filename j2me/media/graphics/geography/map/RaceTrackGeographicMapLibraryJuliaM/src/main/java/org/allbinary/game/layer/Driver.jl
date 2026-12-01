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

mutable struct Driver <: JObject
    turnSpeed::Any
    trackPathSelectionSkill::Any
    aggression::Any
    Driver() = new()
end

const Driver_NULL_DRIVERValue = Ref{Any}(nothing)
const Driver_NULL_DRIVERSet = Ref(false)
function staticGet_NULL_DRIVER(::Type{Driver})
    if !Driver_NULL_DRIVERSet[]
        Driver_NULL_DRIVERSet[] = true
        Driver_NULL_DRIVERValue[] = newDriver(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(0)), AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(0)), newAggression(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(0)), AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(0)), AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(0))))
    end
    Driver_NULL_DRIVERValue[]
end
function staticSet_NULL_DRIVER(::Type{Driver}, value)
    Driver_NULL_DRIVERSet[] = true
    Driver_NULL_DRIVERValue[] = value
end

function initFieldsDriver(this::Driver)
    this.turnSpeed = nothing
    this.trackPathSelectionSkill = nothing
    this.aggression = nothing
    this.turnSpeed = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(0))
    this.trackPathSelectionSkill = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(0))
    
    nothing
end


function initDriver(this::Driver, turnSpeed, trackPathSelectionSkill, aggression)
        initFieldsDriver(this)
        AllBinary.setTurnSpeed(this, turnSpeed)
        AllBinary.setTrackPathSelectionSkill(this, trackPathSelectionSkill)
        this.aggression = aggression
        nothing
end

function newDriver(turnSpeed, trackPathSelectionSkill, aggression)
    this = Driver()
    initDriver(this, turnSpeed, trackPathSelectionSkill, aggression)
    this
end


function getTurnSpeed(this::Driver)
        return this.turnSpeed
end


function setTurnSpeed(this::Driver, turnSpeed)
        this.turnSpeed = turnSpeed
        nothing
end


function getTrackPathSelectionSkill(this::Driver)
        return this.trackPathSelectionSkill
end


function setTrackPathSelectionSkill(this::Driver, trackPathSelectionSkill)
        this.trackPathSelectionSkill = trackPathSelectionSkill
        nothing
end


function getAggression(this::Driver)
        return this.aggression
end


function setAggression(this::Driver, aggression)
        this.aggression = aggression
        nothing
end

