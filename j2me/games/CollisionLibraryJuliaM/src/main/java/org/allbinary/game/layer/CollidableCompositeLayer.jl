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
# package org.allbinary.game.layer
# java-import org.allbinary.ai.ArtificialIntelligence
# java-import org.allbinary.ai.ArtificialIntelligenceInterface
# java-import org.allbinary.game.collision.CollidableBaseBehavior
# java-import org.allbinary.game.collision.CollidableBaseBehaviorFactory
# java-import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
# java-import org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.view.ViewPositionBase
# java-import org.allbinary.logic.NullUtil
# java-interfaces CollidableCompositeLayer CollidableInterfaceCompositeInterface

# extends AllBinaryGameLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableCompositeLayer <: JObject
    collidableInferface::Any
    CollidableCompositeLayer() = new(nothing)
end

const CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYERValue = Ref{Any}(nothing)
const CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYERSet = Ref(false)
function staticGet_NULL_COLLIDABLE_COMPOSITE_LAYER(::Type{CollidableCompositeLayer})
    if !CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYERSet[]
        CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYERSet[] = true
        CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYERValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYERValue[]
end
function staticSet_NULL_COLLIDABLE_COMPOSITE_LAYER(::Type{CollidableCompositeLayer}, value)
    CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYERSet[] = true
    CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYERValue[] = value
end

function initFieldsCollidableCompositeLayer(this::CollidableCompositeLayer)
    this.collidableInferface = AllBinary.createBehavior(AllBinary.getInstance(CollidableNeverCollideBehaviorFactory))
    nothing
end


function getNullInstance(::Type{CollidableCompositeLayer})
        if staticGet_NULL_COLLIDABLE_COMPOSITE_LAYER(CollidableCompositeLayer) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_NULL_COLLIDABLE_COMPOSITE_LAYER(CollidableCompositeLayer, AllBinary.newCollidableCompositeLayer(AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SINGLETON(RectangleFactory), staticGet_NULL_VIEW_POSITION(ViewPositionBase), AllBinary.getInstance(CollidableNeverCollideBehaviorFactory)))
        end
        return (staticGet_NULL_COLLIDABLE_COMPOSITE_LAYER(CollidableCompositeLayer))
end


function initCollidableCompositeLayer(this::CollidableCompositeLayer, name, layerInfo::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase), collidableBaseBehaviorFactory::jOverloadType(:CollidableBaseBehaviorFactory))
        jInitBase(:AllBinaryGameLayer, this, name, layerInfo, viewPosition)
        initFieldsCollidableCompositeLayer(this)
        if collidableBaseBehaviorFactory !== AllBinary.getInstance(CollidableNeverCollideBehaviorFactory)
            AllBinary.setCollidableInferface(this, AllBinary.createBehavior(collidableBaseBehaviorFactory))
        end
        nothing
end

function newCollidableCompositeLayer(name, layerInfo::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase), collidableBaseBehaviorFactory::jOverloadType(:CollidableBaseBehaviorFactory))
    initializeJavaClass(CollidableCompositeLayer)
    this = CollidableCompositeLayer()
    initCollidableCompositeLayer(this, name, layerInfo, viewPosition, collidableBaseBehaviorFactory)
    this
end


function getArtificialIntelligenceInterface(this::CollidableCompositeLayer)
        AllBinary.log(ForcedLogUtil, this.commonStrings.NOT_IMPLEMENTED, this)
        return AllBinary.getInstance(ArtificialIntelligence)
end


function getCollidableInferface(this::CollidableCompositeLayer)
        return this.collidableInferface
end


function setCollidableInferface(this::CollidableCompositeLayer, collidableInferface::jOverloadType(:CollidableBaseBehavior))
        this.collidableInferface = collidableInferface
        nothing
end


function implmentsCollidableInterface(this::CollidableCompositeLayer)
        return true
end


function toStringAppend(this::CollidableCompositeLayer, stringBuffer::jOverloadType(:StringMaker))
        local commonSeps = AllBinary.getInstance(CommonSeps)
        jSuperInvoke(AllBinary.toStringAppend, AllBinaryGameLayer, this, stringBuffer)
        AllBinary.append(stringBuffer, commonSeps.NEW_LINE)
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getCollidableInferface(this)))
        nothing
end


function toString(this::CollidableCompositeLayer)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.toStringAppend(this, stringBuffer)
        return AllBinary.toString(stringBuffer)
end

