#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

mutable struct AdvancedRTSProperties <: JObject
    shakeListener::Any
    vibration::Any
    duration::Int32
    waypointBehaviorBase::Any
    AdvancedRTSProperties() = new()
end


function initFieldsAdvancedRTSProperties(this::AdvancedRTSProperties)
    this.shakeListener = nothing
    this.vibration = nothing
    this.duration = Int32(0)
    this.waypointBehaviorBase = nothing
    
    
    
    
    nothing
end


function createPropertiesSimulated(::Type{AdvancedRTSProperties})
        return newAdvancedRTSProperties(staticGet_NO_SHAKE_ANIMATION_LISTENER(NoShakeAnimationListener), staticGet_NO_VIBRATION(AllBinaryNoVibration), Int32(0), newWaypointBehaviorBase())
end


function createProperties(::Type{AdvancedRTSProperties})
        return newAdvancedRTSProperties(AllBinary.getInstance(ShakeAnimationListenerFactory), AllBinary.getInstance(AllBinaryVibration), AllBinary.intValue(AllBinary.getValue(AllBinary.getInstance(GameConfigurationCentral).VIBRATION)) * Int32(100), newWaypointBehaviorBase())
end


function initAdvancedRTSProperties(this::AdvancedRTSProperties, shakeListener, vibration, duration, waypointBehaviorBase)
        initFieldsAdvancedRTSProperties(this)
        this.shakeListener = shakeListener
        this.vibration = vibration
        this.duration = duration
        this.waypointBehaviorBase = waypointBehaviorBase
        nothing
end

function newAdvancedRTSProperties(shakeListener, vibration, duration, waypointBehaviorBase)
    this = AdvancedRTSProperties()
    initAdvancedRTSProperties(this, shakeListener, vibration, duration, waypointBehaviorBase)
    this
end

