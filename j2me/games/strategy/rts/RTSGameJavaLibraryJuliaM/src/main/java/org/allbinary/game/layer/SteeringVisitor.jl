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
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.logic.util.visitor.Visitor

# extends Visitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SteeringVisitor <: JObject
    list_pSteeringVisitor::Any
    SteeringVisitor() = new(nothing)
end


function initFieldsSteeringVisitor(this::SteeringVisitor)
    this.list_pSteeringVisitor = AllBinary.newBasicArrayListD()
    nothing
end

function initSteeringVisitor(this::SteeringVisitor)
    jInitBase(:Visitor, this)
    initFieldsSteeringVisitor(this)
end

function newSteeringVisitor()
    this = SteeringVisitor()
    initSteeringVisitor(this)
    this
end


function getList(this::SteeringVisitor)
        return this.list_pSteeringVisitor
end

