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
# package org.allbinary.game.layer.special
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory
# java-import org.allbinary.game.combat.damage.DamageableInterface
# java-import org.allbinary.game.combat.destroy.DestroyableInterface
# java-import org.allbinary.game.combat.destroy.event.DestroyedEvent
# java-import org.allbinary.game.identification.BasicGroupFactory
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.CollidableCompositeLayer
# java-import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
# java-import org.allbinary.game.layer.pickup.PickupBehavior
# java-import org.allbinary.game.layer.pickup.PickupCompositeInterface
# java-import org.allbinary.game.part.PartInterface
# java-import org.allbinary.game.part.PartInterfaceUtil
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.math.PositionStrings
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.view.ViewPositionBase
# java-interfaces CollidableDestroyableDamageableLayer DestroyableInterface DamageableInterface PickupCompositeInterface SpecialGameInputInterface

# extends CollidableCompositeLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableDestroyableDamageableLayer <: JObject
    groupInterface::Any
    readyForExplosion::Bool
    initWidth::Int32
    initHeight::Int32
    initX::Int32
    initY::Int32
    initZ::Int32
    partInterfaceArrayP::Any
    pickupBehavior::Any
    allBinaryGameLayerManagerP::Any
    isDraggable::Bool
    isDragged::Bool
    isDropped::Bool
    CollidableDestroyableDamageableLayer() = new(nothing, false, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, nothing, false, false, false)
end

const CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYERValue = Ref{Any}(nothing)
const CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYERSet = Ref(false)
function staticGet_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(::Type{CollidableDestroyableDamageableLayer})
    if !CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYERSet[]
        CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYERSet[] = true
        CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYERValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYERValue[]
end
function staticSet_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(::Type{CollidableDestroyableDamageableLayer}, value)
    CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYERSet[] = true
    CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYERValue[] = value
end
const CollidableDestroyableDamageableLayer_READYFOREXPLOSIONValue = Ref{Any}(nothing)
const CollidableDestroyableDamageableLayer_READYFOREXPLOSIONSet = Ref(false)
function staticGet_READYFOREXPLOSION(::Type{CollidableDestroyableDamageableLayer})
    if !CollidableDestroyableDamageableLayer_READYFOREXPLOSIONSet[]
        CollidableDestroyableDamageableLayer_READYFOREXPLOSIONSet[] = true
        CollidableDestroyableDamageableLayer_READYFOREXPLOSIONValue[] = "ReadyForExplosion: "
    end
    CollidableDestroyableDamageableLayer_READYFOREXPLOSIONValue[]
end
function staticSet_READYFOREXPLOSION(::Type{CollidableDestroyableDamageableLayer}, value)
    CollidableDestroyableDamageableLayer_READYFOREXPLOSIONSet[] = true
    CollidableDestroyableDamageableLayer_READYFOREXPLOSIONValue[] = value
end

function initFieldsCollidableDestroyableDamageableLayer(this::CollidableDestroyableDamageableLayer)
    
    
    
    
    
    
    
    this.partInterfaceArrayP = AllBinary.getZeroArray(PartInterfaceUtil)
    
    this.allBinaryGameLayerManagerP = AllBinary.getNullInstance(AllBinaryGameLayerManager)
    this.isDraggable = false
    this.isDragged = false
    this.isDropped = false
    nothing
end


function getNullInstance(::Type{CollidableDestroyableDamageableLayer})
        if staticGet_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(CollidableDestroyableDamageableLayer) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(CollidableDestroyableDamageableLayer, AllBinary.newCollidableDestroyableDamageableLayer(AllBinary.getInstance(BasicGroupFactory).NONE_ARRAY, AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SINGLETON(RectangleFactory), staticGet_NULL_VIEW_POSITION(ViewPositionBase)))
        end
        return (staticGet_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER(CollidableDestroyableDamageableLayer))
end


function initCollidableDestroyableDamageableLayer(this::CollidableDestroyableDamageableLayer, groupInterface, name, layerInfo::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase))
        jInitBase(:CollidableCompositeLayer, this, name, layerInfo, viewPosition, AllBinary.getInstance(CollidableNeverCollideBehaviorFactory))
        initFieldsCollidableDestroyableDamageableLayer(this)
        this.initWidth = AllBinary.getWidth(layerInfo)
        this.initHeight = AllBinary.getHeight(layerInfo)
        this.groupInterface = groupInterface
        this.pickupBehavior = AllBinary.getNullInstance(PickupBehavior)
        nothing
end

function newCollidableDestroyableDamageableLayer(groupInterface, name, layerInfo::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase))
    initializeJavaClass(CollidableDestroyableDamageableLayer)
    this = CollidableDestroyableDamageableLayer()
    initCollidableDestroyableDamageableLayer(this, groupInterface, name, layerInfo, viewPosition)
    this
end


function initPosition(this::CollidableDestroyableDamageableLayer)
        AllBinary.setPosition(this, this.initX, this.initY, this.initZ)
        nothing
end


function initPositionXYZ(this::CollidableDestroyableDamageableLayer, x, y, z)
        this.initX = x
        this.initY = y
        this.initZ = z
        nothing
end


function paint(this::CollidableDestroyableDamageableLayer, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paint, CollidableCompositeLayer, this, graphics)
        nothing
end


function damage(this::CollidableDestroyableDamageableLayer, damage, damageType)
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
        nothing
end


function getDamage(this::CollidableDestroyableDamageableLayer, damageType)
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
end


function isDestroyed(this::CollidableDestroyableDamageableLayer)
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
end


function getGroupInterface(this::CollidableDestroyableDamageableLayer)
        return this.groupInterface
end


function setGroupInterface(this::CollidableDestroyableDamageableLayer, teamInterface)
        this.groupInterface = teamInterface
        nothing
end


function setAllBinaryGameLayerManager(this::CollidableDestroyableDamageableLayer, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager
        if this.allBinaryGameLayerManagerP === nothing
            throw(jNewException("RuntimeException", ""))
        end
        nothing
end


function isReadyForExplosion(this::CollidableDestroyableDamageableLayer)
        return this.readyForExplosion
end


function setReadyForExplosion(this::CollidableDestroyableDamageableLayer, isReadyForExplosion)
        this.readyForExplosion = isReadyForExplosion
        nothing
end


function getInitWidth(this::CollidableDestroyableDamageableLayer)
        return this.initWidth
end


function getInitHeight(this::CollidableDestroyableDamageableLayer)
        return this.initHeight
end


function getInitX(this::CollidableDestroyableDamageableLayer)
        return this.initX
end


function getInitY(this::CollidableDestroyableDamageableLayer)
        return this.initY
end


function up(this::CollidableDestroyableDamageableLayer)
        nothing
        nothing
end


function down(this::CollidableDestroyableDamageableLayer)
        nothing
        nothing
end


function right(this::CollidableDestroyableDamageableLayer)
        nothing
        nothing
end


function left(this::CollidableDestroyableDamageableLayer)
        nothing
        nothing
end


function strafeLeft(this::CollidableDestroyableDamageableLayer)
        nothing
        nothing
end


function strafeRight(this::CollidableDestroyableDamageableLayer)
        nothing
        nothing
end


function fire(this::CollidableDestroyableDamageableLayer, layerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function special1(this::CollidableDestroyableDamageableLayer, layerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function special2(this::CollidableDestroyableDamageableLayer, layerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function special3(this::CollidableDestroyableDamageableLayer, layerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function special4(this::CollidableDestroyableDamageableLayer, layerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function special5(this::CollidableDestroyableDamageableLayer, layerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end


function upAnalog(this::CollidableDestroyableDamageableLayer, yAnalogValue)
        nothing
        nothing
end


function downAnalog(this::CollidableDestroyableDamageableLayer, yAnalogValue)
        nothing
        nothing
end


function rightAnalog(this::CollidableDestroyableDamageableLayer, xAnalogValue)
        nothing
        nothing
end


function leftAnalog(this::CollidableDestroyableDamageableLayer, xAnalogValue)
        nothing
        nothing
end


function rightTrigger(this::CollidableDestroyableDamageableLayer, layerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent), xAnalogValue)
        nothing
        nothing
end


function leftTrigger(this::CollidableDestroyableDamageableLayer, layerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent), xAnalogValue)
        nothing
        nothing
end


function onDestroyed(this::CollidableDestroyableDamageableLayer, destroyedEvent::jOverloadType(:DestroyedEvent))
        nothing
        nothing
end


function getPickupBehavior(this::CollidableDestroyableDamageableLayer)
        return this.pickupBehavior
end


function setPickupBehavior(this::CollidableDestroyableDamageableLayer, pickupBehavior::jOverloadType(:PickupBehavior))
        this.pickupBehavior = pickupBehavior
        nothing
end


function addPart(this::CollidableDestroyableDamageableLayer, pickedUpLayerInterfaceFactoryInterface::jOverloadType(:PickedUpLayerInterfaceFactoryInterface))
        nothing
        nothing
end


function setPartInterfaceArray(this::CollidableDestroyableDamageableLayer, partInterfaceArray)
        this.partInterfaceArrayP = partInterfaceArray
        nothing
end


function getPartInterfaceArray(this::CollidableDestroyableDamageableLayer)
        return this.partInterfaceArrayP
end


function toStringAppend(this::CollidableDestroyableDamageableLayer, stringBuffer::jOverloadType(:StringMaker))
        local commonSeps = AllBinary.getInstance(CommonSeps)
        local positionStrings = AllBinary.getInstance(PositionStrings)
        jSuperInvoke(AllBinary.toStringAppend, CollidableCompositeLayer, this, stringBuffer)
        AllBinary.append(stringBuffer, commonSeps.NEW_LINE)
        local groupInterfaceArray = AllBinary.getGroupInterface(this)
        local size::Int32 = jArrayLength(groupInterfaceArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.append(stringBuffer, AllBinary.toString(groupInterfaceArray[index + 1]))
            AllBinary.append(stringBuffer, commonSeps.COMMA)
            finally
                index += Int32(1)
            end
            end
        end
        local pickupBehavior = AllBinary.getPickupBehavior(this)
        if pickupBehavior !== nothing
            AllBinary.append(stringBuffer, commonSeps.NEW_LINE)
            AllBinary.append(stringBuffer, AllBinary.toString(pickupBehavior))
        end
        AllBinary.append(stringBuffer, commonSeps.NEW_LINE)
        AllBinary.append(stringBuffer, staticGet_READYFOREXPLOSION(CollidableDestroyableDamageableLayer))
        AllBinary.appendboolean(stringBuffer, this.readyForExplosion)
        AllBinary.append(stringBuffer, commonSeps.NEW_LINE)
        AllBinary.append(stringBuffer, this.commonStrings.INIT)
        AllBinary.append(stringBuffer, commonSeps.SPACE)
        AllBinary.append(stringBuffer, positionStrings.X_LABEL)
        AllBinary.appendint(stringBuffer, this.initX)
        AllBinary.append(stringBuffer, positionStrings.Y_LABEL)
        AllBinary.appendint(stringBuffer, this.initX)
        AllBinary.append(stringBuffer, positionStrings.Z_LABEL)
        AllBinary.appendint(stringBuffer, this.initZ)
        nothing
end


function toString(this::CollidableDestroyableDamageableLayer)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.toStringAppend(this, stringBuffer)
        return AllBinary.toString(stringBuffer)
end

