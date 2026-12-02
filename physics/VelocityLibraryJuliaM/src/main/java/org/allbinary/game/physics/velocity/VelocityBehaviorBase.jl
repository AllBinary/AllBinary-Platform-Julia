#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.physics.velocity

mutable struct VelocityBehaviorBase <: JObject
    VelocityBehaviorBase() = new()
end


function initFieldsVelocityBehaviorBase(this::VelocityBehaviorBase)
    nothing
end

function initVelocityBehaviorBase(this::VelocityBehaviorBase)
    initFieldsVelocityBehaviorBase(this)
end

function newVelocityBehaviorBase()
    this = VelocityBehaviorBase()
    initVelocityBehaviorBase(this)
    this
end


function reduce(this::VelocityBehaviorBase, velocityProperties::jOverloadType(:BasicVelocityProperties), nominator, denominator)
        nothing
        nothing
end


function reduceX(this::VelocityBehaviorBase, velocityProperties::jOverloadType(:BasicVelocityProperties), nominator, denominator)
        nothing
        nothing
end


function reduceY(this::VelocityBehaviorBase, velocityProperties::jOverloadType(:BasicVelocityProperties), nominator, denominator)
        nothing
        nothing
end

