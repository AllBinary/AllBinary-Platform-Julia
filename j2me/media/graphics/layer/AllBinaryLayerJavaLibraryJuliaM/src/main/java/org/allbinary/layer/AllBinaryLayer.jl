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
# package org.allbinary.layer
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.identification.BasicGroupFactory
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.graphics.opengles.OpenGLFeatureUtil
# java-import org.allbinary.TsUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.math.PositionStrings
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.view.ViewPositionBase
# java-import org.allbinary.view.event.ViewPositionEvent
# java-interfaces AllBinaryLayer LayerInterface

# extends Layer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AllBinaryLayer <: JObject
    viewPositionEvent::Any
    halfWidth::Int32
    halfHeight::Int32
    name::Any
    viewPosition::Any
    AllBinaryLayer() = new(nothing, Int32(0), Int32(0), nothing, nothing)
end

const AllBinaryLayer_NULL_ALLBINARY_LAYERValue = Ref{Any}(nothing)
const AllBinaryLayer_NULL_ALLBINARY_LAYERSet = Ref(false)
function staticGet_NULL_ALLBINARY_LAYER(::Type{AllBinaryLayer})
    if !AllBinaryLayer_NULL_ALLBINARY_LAYERSet[]
        AllBinaryLayer_NULL_ALLBINARY_LAYERSet[] = true
        AllBinaryLayer_NULL_ALLBINARY_LAYERValue[] = AllBinary.newAllBinaryLayer(AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SINGLETON(RectangleFactory), staticGet_NULL_VIEW_POSITION(ViewPositionBase))
    end
    AllBinaryLayer_NULL_ALLBINARY_LAYERValue[]
end
function staticSet_NULL_ALLBINARY_LAYER(::Type{AllBinaryLayer}, value)
    AllBinaryLayer_NULL_ALLBINARY_LAYERSet[] = true
    AllBinaryLayer_NULL_ALLBINARY_LAYERValue[] = value
end
const AllBinaryLayer_TYPEValue = Ref{Any}(nothing)
const AllBinaryLayer_TYPESet = Ref(false)
function staticGet_TYPE(::Type{AllBinaryLayer})
    if !AllBinaryLayer_TYPESet[]
        AllBinaryLayer_TYPESet[] = true
        AllBinaryLayer_TYPEValue[] = "Type: "
    end
    AllBinaryLayer_TYPEValue[]
end
function staticSet_TYPE(::Type{AllBinaryLayer}, value)
    AllBinaryLayer_TYPESet[] = true
    AllBinaryLayer_TYPEValue[] = value
end

function initFieldsAllBinaryLayer(this::AllBinaryLayer)
    this.viewPositionEvent = AllBinary.newViewPositionEvent(this)
    
    
    
    this.viewPosition = staticGet_NULL_VIEW_POSITION(ViewPositionBase)
    nothing
end


function initAllBinaryLayer(this::AllBinaryLayer, name, rectangle::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase))
        jInitBase(:Layer, this, AllBinary.getWidth(rectangle), AllBinary.getHeight(rectangle))
        initFieldsAllBinaryLayer(this)
        local localName = nothing
        localName = AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), name), AllBinary.getInstance(CommonSeps).COLON), AllBinary.toHexString(Integer, AllBinary.hashCode(AllBinary.getInstance(TsUtil), this))))
        this.name = localName
        local point = AllBinary.getPoint(rectangle)
        AllBinary.setPosition(this, AllBinary.getX(point), AllBinary.getY(point), AllBinary.getZ(point))
        AllBinary.setHalfWidth(this, (AllBinary.getWidth(this) >> (1 % Int32)))
        AllBinary.setHalfHeight(this, (AllBinary.getHeight(this) >> (1 % Int32)))
        this.viewPosition = viewPosition
        AllBinary.setAllbinaryLayer(this.viewPosition, this)
        nothing
end

function newAllBinaryLayer(name, rectangle::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase))
    initializeJavaClass(AllBinaryLayer)
    this = AllBinaryLayer()
    initAllBinaryLayer(this, name, rectangle, viewPosition)
    this
end


function setPosition(this::AllBinaryLayer, x, y, z)
        jSuperInvoke(AllBinary.setPosition, Layer, this, x, y, z)
        nothing
end


function moveDXYZ(this::AllBinaryLayer, dx, dy, dz)
        jSuperInvoke(AllBinary.moveDXYZ, Layer, this, dx, dy, dz)
        nothing
end


function getXP(this::AllBinaryLayer)
        return jSuperInvoke(AllBinary.getXP, Layer, this)
end


function getYP(this::AllBinaryLayer)
        return jSuperInvoke(AllBinary.getYP, Layer, this)
end


function getZP(this::AllBinaryLayer)
        return jSuperInvoke(AllBinary.getZP, Layer, this)
end


function getWidth(this::AllBinaryLayer)
        return jSuperInvoke(AllBinary.getWidth, Layer, this)
end


function getHeight(this::AllBinaryLayer)
        return jSuperInvoke(AllBinary.getHeight, Layer, this)
end


function setVisible(this::AllBinaryLayer, visible)
        jSuperInvoke(AllBinary.setVisible, Layer, this, visible)
        nothing
end


function isVisible(this::AllBinaryLayer)
        return jSuperInvoke(AllBinary.isVisible, Layer, this)
end


function paint(this::AllBinaryLayer, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paint, Layer, this, graphics)
        nothing
end


function onChangeEvent(this::AllBinaryLayer, layerManagerEvent::jOverloadType(:ViewPositionEvent))
        nothing
        nothing
end


function paintThreed(this::AllBinaryLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function getX2(this::AllBinaryLayer)
        return AllBinary.getXP(this) + AllBinary.getWidth(this)
end


function getY2(this::AllBinaryLayer)
        return AllBinary.getYP(this) + AllBinary.getHeight(this)
end


function getZ2(this::AllBinaryLayer)
        return jNarrow(Int32, (jAdd(AllBinary.getZP(this), AllBinary.getDepth(this))))
end


function getName(this::AllBinaryLayer)
        return this.name
end


function setHalfWidth(this::AllBinaryLayer, halfWidth)
        this.halfWidth = halfWidth
        nothing
end


function getHalfWidth(this::AllBinaryLayer)
        return this.halfWidth
end


function setHalfHeight(this::AllBinaryLayer, halfHeight)
        this.halfHeight = halfHeight
        nothing
end


function getHalfHeight(this::AllBinaryLayer)
        return this.halfHeight
end


function getHalfDepth(this::AllBinaryLayer)
        return jDivide(jNarrow(Int32, AllBinary.getDepth(this)), (2 % Int32))
end


function getViewPosition(this::AllBinaryLayer)
        return this.viewPosition
end


function setViewPosition(this::AllBinaryLayer, viewPosition::jOverloadType(:ViewPositionBase))
        this.viewPosition = viewPosition
        nothing
end


function getGroupInterface(this::AllBinaryLayer)
        return AllBinary.getInstance(BasicGroupFactory).NONE_ARRAY
end


function implmentsTickableInterface(this::AllBinaryLayer)
        return false
end


function implmentsGameInputInterface(this::AllBinaryLayer)
        return false
end


function implmentsArtificialIntelligenceCompositeInterface(this::AllBinaryLayer)
        return false
end


function implmentsCollidableInterface(this::AllBinaryLayer)
        return false
end


function implementsThreedInterface(this::AllBinaryLayer)
        return AllBinary.isAnyThreed(AllBinary.getInstance(OpenGLFeatureUtil))
end


function getType(this::AllBinaryLayer)
        return -(1 % Int32)
end


function getMultiPlayerType(this::AllBinaryLayer)
        return -(1 % Int32)
end


function toStringAppend(this::AllBinaryLayer, stringBuffer::jOverloadType(:StringMaker))
        local commonSeps = AllBinary.getInstance(CommonSeps)
        local positionStrings = AllBinary.getInstance(PositionStrings)
        local commonLabels = AllBinary.getInstance(CommonLabels)
        AllBinary.append(stringBuffer, AllBinary.getName(this))
        AllBinary.append(stringBuffer, commonSeps.COLON)
        AllBinary.append(stringBuffer, staticGet_TYPE(AllBinaryLayer))
        AllBinary.appendint(stringBuffer, AllBinary.getType(this))
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, positionStrings.X_LABEL)
        AllBinary.appendint(stringBuffer, AllBinary.getXP(this))
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, positionStrings.Y_LABEL)
        AllBinary.appendint(stringBuffer, AllBinary.getYP(this))
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, positionStrings.Z_LABEL)
        AllBinary.appendint(stringBuffer, AllBinary.getZP(this))
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, commonLabels.WIDTH_LABEL)
        AllBinary.appendint(stringBuffer, AllBinary.getWidth(this))
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, commonLabels.HEIGHT_LABEL)
        AllBinary.appendint(stringBuffer, AllBinary.getHeight(this))
        nothing
end


function toString(this::AllBinaryLayer)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.toStringAppend(this, stringBuffer)
        return AllBinary.toString(stringBuffer)
end

