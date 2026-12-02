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
# package org.allbinary.layer.relationship
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.RelativeRelationship
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.util.BasicArrayList

# extends RelativeRelationship: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RelativeLayerRelationship <: JObject
    layer::Any
    RelativeLayerRelationship() = new(nothing)
end


function initFieldsRelativeLayerRelationship(this::RelativeLayerRelationship)
    this.layer = staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
    nothing
end


function initRelativeLayerRelationship(this::RelativeLayerRelationship, layer::jOverloadType(:AllBinaryLayer), point::jOverloadType(:GPoint), typesAllowedList::jOverloadType(:BasicArrayList))
        jInitBase(:RelativeRelationship, this, point, typesAllowedList)
        initFieldsRelativeLayerRelationship(this)
        this.layer = layer
        nothing
end

function newRelativeLayerRelationship(layer::jOverloadType(:AllBinaryLayer), point::jOverloadType(:GPoint), typesAllowedList::jOverloadType(:BasicArrayList))
    initializeJavaClass(RelativeLayerRelationship)
    this = RelativeLayerRelationship()
    initRelativeLayerRelationship(this, layer, point, typesAllowedList)
    this
end


function getX(this::RelativeLayerRelationship)
        return jAdd(AllBinary.getXP(this.layer), jSuperInvoke(AllBinary.getX, RelativeRelationship, this))
end


function getY(this::RelativeLayerRelationship)
        return jAdd(AllBinary.getYP(this.layer), jSuperInvoke(AllBinary.getY, RelativeRelationship, this))
end


function getZ(this::RelativeLayerRelationship)
        return jAdd(AllBinary.getZP(this.layer), jSuperInvoke(AllBinary.getZ, RelativeRelationship, this))
end

