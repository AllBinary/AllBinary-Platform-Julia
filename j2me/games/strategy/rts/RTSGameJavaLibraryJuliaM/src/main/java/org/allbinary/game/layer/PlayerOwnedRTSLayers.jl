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
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct PlayerOwnedRTSLayers <: JObject
    rtsLayerList::Any
    PlayerOwnedRTSLayers() = new(nothing)
end


function initFieldsPlayerOwnedRTSLayers(this::PlayerOwnedRTSLayers)
    this.rtsLayerList = AllBinary.newBasicArrayListD()
    nothing
end

function initPlayerOwnedRTSLayers(this::PlayerOwnedRTSLayers)
    initFieldsPlayerOwnedRTSLayers(this)
end

function newPlayerOwnedRTSLayers()
    this = PlayerOwnedRTSLayers()
    initPlayerOwnedRTSLayers(this)
    this
end


function toString(this::PlayerOwnedRTSLayers)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "All: ")
        AllBinary.appendint(stringBuffer, AllBinary.size(this.rtsLayerList))
        return AllBinary.toString(stringBuffer)
end

