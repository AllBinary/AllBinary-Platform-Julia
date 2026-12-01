#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

mutable struct SensorAction <: JObject
    name::Any
    SensorAction() = new()
end


function initFieldsSensorAction(this::SensorAction)
    this.name = nothing
    
    nothing
end


function initSensorAction(this::SensorAction, name)
        initFieldsSensorAction(this)
        this.name = name
        nothing
end

function newSensorAction(name)
    this = SensorAction()
    initSensorAction(this, name)
    this
end

