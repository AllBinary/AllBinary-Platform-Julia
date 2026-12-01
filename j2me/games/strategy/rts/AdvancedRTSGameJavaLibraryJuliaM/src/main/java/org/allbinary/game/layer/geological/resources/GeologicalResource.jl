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
# package org.allbinary.game.layer.geological.resources

mutable struct GeologicalResource <: JObject
    total::Int32
    initTotal::Int32
    GeologicalResource() = new()
end


function initFieldsGeologicalResource(this::GeologicalResource)
    this.total = Int32(0)
    this.initTotal = Int32(0)
    this.total = Int32(0)
    
    nothing
end


function initGeologicalResource(this::GeologicalResource, initTotal)
        initFieldsGeologicalResource(this)
        this.initTotal = initTotal
        AllBinary.init(this)
        nothing
end

function newGeologicalResource(initTotal)
    this = GeologicalResource()
    initGeologicalResource(this, initTotal)
    this
end


function init(this::GeologicalResource)
        AllBinary.setTotal(this, this.initTotal)
        nothing
end


function add(this::GeologicalResource, value)
        local max::Int32 = staticGet_MAX_VALUE(Integer)
        if AllBinary.getTotal(this) + value > max
            AllBinary.setTotal(this, max)
        else
            AllBinary.setTotal(this, AllBinary.getTotal(this) + value)
        end
        nothing
end


function remove(this::GeologicalResource, value)
        if AllBinary.getTotal(this) - value < Int32(0)
            AllBinary.setTotal(this, Int32(0))
        else
            AllBinary.setTotal(this, AllBinary.getTotal(this) - value)
        end
        nothing
end


function getTotal(this::GeologicalResource)
        return this.total
end


function setTotal(this::GeologicalResource, total)
        this.total = total
        nothing
end

