#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

# extends Visitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SteeringVisitor <: JObject
    list::Any
    SteeringVisitor() = new()
end


function initFieldsSteeringVisitor(this::SteeringVisitor)
    this.list = nothing
    this.list = newBasicArrayListD()
    nothing
end

function initSteeringVisitor(this::SteeringVisitor)
    initVisitor(this)
    initFieldsSteeringVisitor(this)
end

function newSteeringVisitor()
    this = SteeringVisitor()
    initSteeringVisitor(this)
    this
end


function getList(this::SteeringVisitor)
        return this.list
end

