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
# package org.allbinary.logic.math.vector
# java-import org.allbinary.logic.math.BasicDecimal
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.math.PositionStrings
# java-import org.allbinary.string.CommonSeps

mutable struct Vertex <: JObject
    x::Any
    y::Any
    z::Any
    Vertex() = new(nothing, nothing, nothing)
end


function initFieldsVertex(this::Vertex)
    this.x = AllBinary.newBasicDecimal((0 % Int32))
    this.y = AllBinary.newBasicDecimal((0 % Int32))
    this.z = AllBinary.newBasicDecimal((0 % Int32))
    nothing
end


function initVertex(this::Vertex)
        initFieldsVertex(this)
        nothing
        nothing
end

function newVertex()
    initializeJavaClass(Vertex)
    this = Vertex()
    initVertex(this)
    this
end


function toString(this::Vertex)
        local stringBuffer = AllBinary.newStringMaker()
        local positionStrings = AllBinary.getInstance(PositionStrings)
        AllBinary.append(stringBuffer, positionStrings.X_LABEL)
        AllBinary.append(stringBuffer, AllBinary.toString(this.x))
        AllBinary.append(stringBuffer, AllBinary.getInstance(CommonSeps).SPACE)
        AllBinary.append(stringBuffer, positionStrings.Y_LABEL)
        AllBinary.append(stringBuffer, AllBinary.toString(this.y))
        AllBinary.append(stringBuffer, AllBinary.getInstance(CommonSeps).SPACE)
        AllBinary.append(stringBuffer, positionStrings.Z_LABEL)
        AllBinary.append(stringBuffer, AllBinary.toString(this.z))
        return AllBinary.toString(stringBuffer)
end

