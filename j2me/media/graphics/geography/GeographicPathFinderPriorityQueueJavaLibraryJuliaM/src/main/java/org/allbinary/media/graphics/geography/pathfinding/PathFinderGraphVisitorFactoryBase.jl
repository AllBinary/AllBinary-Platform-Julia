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
# package org.allbinary.media.graphics.geography.pathfinding

mutable struct PathFinderGraphVisitorFactoryBase <: JObject
    PathFinderGraphVisitorFactoryBase() = new()
end


function initFieldsPathFinderGraphVisitorFactoryBase(this::PathFinderGraphVisitorFactoryBase)
    nothing
end

function initPathFinderGraphVisitorFactoryBase(this::PathFinderGraphVisitorFactoryBase)
    initFieldsPathFinderGraphVisitorFactoryBase(this)
end

function newPathFinderGraphVisitorFactoryBase()
    this = PathFinderGraphVisitorFactoryBase()
    initPathFinderGraphVisitorFactoryBase(this)
    this
end


function getInstance(this::PathFinderGraphVisitorFactoryBase, geographicMapInterface)
        throw(jNewException("RuntimeException", ""))
end

