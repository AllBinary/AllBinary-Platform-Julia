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
# package org.allbinary.physics.movement
# java-import org.allbinary.game.layer.AllBinaryGameLayer
# java-import org.allbinary.logic.math.BasicDecimal
# java-interfaces Movement MovementInterface

mutable struct Movement <: JObject
    Movement() = new()
end


function initFieldsMovement(this::Movement)
    nothing
end


function initMovement(this::Movement)
        initFieldsMovement(this)
        nothing
        nothing
end

function newMovement()
    initializeJavaClass(Movement)
    this = Movement()
    initMovement(this)
    this
end


function init(this::Movement, speedBasicDecimal::jOverloadType(:BasicDecimal), angle, otherAngle)
        nothing
        nothing
end


function process(this::Movement, layer::jOverloadType(:AllBinaryGameLayer))
        nothing
        nothing
end


function stop(this::Movement)
        nothing
        nothing
end

