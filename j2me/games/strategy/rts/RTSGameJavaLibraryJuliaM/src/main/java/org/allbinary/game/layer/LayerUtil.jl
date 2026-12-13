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
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.math.PositionStrings
# java-import org.allbinary.util.ABHashtable

mutable struct LayerUtil <: JObject
    LayerUtil() = new()
end

const LayerUtil_HASHTABLEValue = Ref{Any}(nothing)
const LayerUtil_HASHTABLESet = Ref(false)
function staticGet_HASHTABLE(::Type{LayerUtil})
    if !LayerUtil_HASHTABLESet[]
        LayerUtil_HASHTABLESet[] = true
        LayerUtil_HASHTABLEValue[] = "Hashtable: "
    end
    LayerUtil_HASHTABLEValue[]
end
function staticSet_HASHTABLE(::Type{LayerUtil}, value)
    LayerUtil_HASHTABLESet[] = true
    LayerUtil_HASHTABLEValue[] = value
end

function initFieldsLayerUtil(this::LayerUtil)
    nothing
end

function initLayerUtil(this::LayerUtil)
    initFieldsLayerUtil(this)
end

function newLayerUtil()
    this = LayerUtil()
    initLayerUtil(this)
    this
end


function toString(::Type{LayerUtil}, hashtable::jOverloadType(:ABHashtable), x, y, z)
        local commonSeps = AllBinary.getInstance(CommonSeps)
        local positionStrings = AllBinary.getInstance(PositionStrings)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, staticGet_HASHTABLE(LayerUtil))
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), hashtable))
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, positionStrings.X_LABEL)
        AllBinary.appendint(stringBuffer, x)
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, positionStrings.Y_LABEL)
        AllBinary.appendint(stringBuffer, y)
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, positionStrings.Z_LABEL)
        AllBinary.appendint(stringBuffer, z)
        return AllBinary.toString(stringBuffer)
end

