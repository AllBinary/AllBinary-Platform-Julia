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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.input.form.RTSFormInput
# java-import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.animation.NullIndexedAnimationFactory
# java-import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.RotationAnimation
# java-import org.allbinary.animation.caption.CaptionAnimationHelperBase
# java-import org.allbinary.game.combat.destroy.DestroyedLayerProcessor
# java-import org.allbinary.game.health.Health
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.identification.GroupFactory
# java-import org.allbinary.game.input.GameInputInterface
# java-import org.allbinary.game.input.GameInputProcessor
# java-import org.allbinary.game.input.GameInputProcessorUtil
# java-import org.allbinary.game.input.GameKeyEventSourceInterface
# java-import org.allbinary.game.input.InputFactory
# java-import org.allbinary.game.input.form.NullRTSFormInputFactory
# java-import org.allbinary.game.layer.waypoint.Waypoint2LogHelper
# java-import org.allbinary.game.layer.waypoint.WaypointLogHelper
# java-import org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper
# java-import org.allbinary.game.tick.TickableInterface
# java-import org.allbinary.game.tracking.TrackingEvent
# java-import org.allbinary.game.view.TileLayerPositionIntoViewPosition
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.graphics.form.ScrollSelectionForm
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.time.TimeDelayHelper
# java-import org.allbinary.view.event.ViewPositionEventHandler
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.math.LayerDistanceUtil
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.view.ViewPositionBase
# java-interfaces RTSLayer TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface

# extends MultiPlayerGameLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayer <: JObject
    debug::Bool
    showMoreCaptionStates::Bool
    inputProcessorArray::Any
    rtsLayer2LogHelper::Any
    waypointLogHelperP::Any
    waypoint2LogHelperP::Any
    waypointRunnableLogHelperP::Any
    rtsFormInput_pRTSLayer::Any
    verticleBuildAnimationInterface_pRTSLayer::Any
    rangeAnimation::Any
    initRangeAnimation::Any
    sensorRangeAnimation::Any
    initSensorRangeAnimation::Any
    baseAnimationInterface::Any
    buildFrameTimeHelper_pRTSLayer::Any
    buildAnimationInterface_pRTSLayer::Any
    animationInterface_pRTSLayer::Any
    initAnimationInterface::Any
    indexedButShouldBeRotationAnimationInterface::Any
    emptyAnimationInterface::Any
    destroyAnimationInterface::Any
    fireTimeHelper::Any
    rootName_pRTSLayer::Any
    hashtable::Any
    BUILD_VALUE_pRTSLayer::Int32
    geographicMapCellPositionAreaBase::Any
    healthInterface_pRTSLayer::Any
    level_pRTSLayer::Int32
    maxLevel_pRTSLayer::Int32
    hackVerticleBuild_pRTSLayer::Int32
    slightAngle::Int32
    percentCompleteP::Int32
    destroyed_pRTSLayer::Bool
    selected_pRTSLayer::Bool
    rtsLayerUtil_pRTSLayer::Any
    layerDistanceUtil_pRTSLayer::Any
    RTSLayer() = new(false, false, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), false, false, nothing, nothing)
end

const RTSLayer_idValue = Ref{Any}(nothing)
const RTSLayer_idSet = Ref(false)
function staticGet_id(::Type{RTSLayer})
    if !RTSLayer_idSet[]
        RTSLayer_idSet[] = true
        RTSLayer_idValue[] = (0 % Int32)
    end
    RTSLayer_idValue[]
end
function staticSet_id(::Type{RTSLayer}, value)
    RTSLayer_idSet[] = true
    RTSLayer_idValue[] = value
end
const RTSLayer_MAIN_INDEXValue = Ref{Any}(nothing)
const RTSLayer_MAIN_INDEXSet = Ref(false)
function staticGet_MAIN_INDEX(::Type{RTSLayer})
    if !RTSLayer_MAIN_INDEXSet[]
        RTSLayer_MAIN_INDEXSet[] = true
        RTSLayer_MAIN_INDEXValue[] = (0 % Int32)
    end
    RTSLayer_MAIN_INDEXValue[]
end
function staticSet_MAIN_INDEX(::Type{RTSLayer}, value)
    RTSLayer_MAIN_INDEXSet[] = true
    RTSLayer_MAIN_INDEXValue[] = value
end
const RTSLayer_SECONDARY_INDEXValue = Ref{Any}(nothing)
const RTSLayer_SECONDARY_INDEXSet = Ref(false)
function staticGet_SECONDARY_INDEX(::Type{RTSLayer})
    if !RTSLayer_SECONDARY_INDEXSet[]
        RTSLayer_SECONDARY_INDEXSet[] = true
        RTSLayer_SECONDARY_INDEXValue[] = (1 % Int32)
    end
    RTSLayer_SECONDARY_INDEXValue[]
end
function staticSet_SECONDARY_INDEX(::Type{RTSLayer}, value)
    RTSLayer_SECONDARY_INDEXSet[] = true
    RTSLayer_SECONDARY_INDEXValue[] = value
end

function initFieldsRTSLayer(this::RTSLayer)
    this.debug = true
    this.showMoreCaptionStates = this.debug
    this.inputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    this.rtsLayer2LogHelper = AllBinary.getInstance(RTSLayer2LogHelper)
    this.waypointLogHelperP = AllBinary.getInstance(WaypointLogHelper)
    this.waypoint2LogHelperP = AllBinary.getInstance(Waypoint2LogHelper)
    this.waypointRunnableLogHelperP = AllBinary.getInstance(WaypointRunnableLogHelper)
    
    
    
    
    
    
    
    this.buildFrameTimeHelper_pRTSLayer = AllBinary.newTimeDelayHelper((50 % Int32))
    
    
    
    
    
    
    this.fireTimeHelper = AllBinary.newTimeDelayHelper((700 % Int32))
    
    this.hashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    this.BUILD_VALUE_pRTSLayer = (63 % Int32)
    
    this.healthInterface_pRTSLayer = staticGet_NULL_HEALTH(Health)
    this.level_pRTSLayer = (1 % Int32)
    this.maxLevel_pRTSLayer = (1 % Int32)
    this.hackVerticleBuild_pRTSLayer = this.BUILD_VALUE_pRTSLayer
    this.slightAngle = (0 % Int32)
    
    this.destroyed_pRTSLayer = false
    this.selected_pRTSLayer = false
    this.rtsLayerUtil_pRTSLayer = AllBinary.getInstance(RTSLayerUtil)
    this.layerDistanceUtil_pRTSLayer = AllBinary.getInstance(LayerDistanceUtil)
    nothing
end


function createSimulatedInstance(::Type{RTSLayer}, remoteInfo::jOverloadType(:RemoteInfo))
        local nullAnimationInterfaceFactoryInterface = AllBinary.getFactoryInstance(NullAnimationFactory)
        local nullIndexedAnimationInterfaceFactoryInterface = AllBinary.getFactoryInstance(NullIndexedAnimationFactory)
        return AllBinary.newRTSLayer(staticGet_REMOTE_INFO(RemoteInfo), AllBinary.getInstance(GroupFactory).NULL_GROUP_ARRAY, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_NULL_HEALTH(Health), AllBinary.getInstance(NullRTSFormInputFactory), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, AllBinary.getFactoryInstance(NullIndexedAnimationFactory), staticGet_SINGLETON(RectangleFactory), (0 % Int32), (0 % Int32), AllBinary.newTileLayerPositionIntoViewPosition())
end


function initRTSLayer(this::RTSLayer, remoteInfo::jOverloadType(:RemoteInfo), groupInterface, rootName, name, healthInterface::jOverloadType(:Health), rtsFormInput::jOverloadType(:RTSFormInput), animationInterfaceFactoryInterface::jOverloadType(:AnimationInterfaceFactoryInterface), emptyAnimationInterfaceFactoryInterface::jOverloadType(:AnimationInterfaceFactoryInterface), baseAnimationInterfaceFactoryInterface::jOverloadType(:AnimationInterfaceFactoryInterface), buildAnimationInterfaceFactoryInterface::jOverloadType(:AnimationInterfaceFactoryInterface), verticleBuildAnimationInterfaceFactoryInterface::jOverloadType(:AnimationInterfaceFactoryInterface), proceduralAnimationInterfaceFactoryInterface::jOverloadType(:ProceduralAnimationInterfaceFactoryInterface), rectangle::jOverloadType(:Rectangle), x, y, viewPosition::jOverloadType(:ViewPositionBase))
        jInitBase(:MultiPlayerGameLayer, this, remoteInfo, groupInterface, name, rectangle, viewPosition)
        initFieldsRTSLayer(this)
        AllBinary.initInputProcessors(this)
        this.rootName_pRTSLayer = rootName
        this.healthInterface_pRTSLayer = healthInterface
        this.rtsFormInput_pRTSLayer = rtsFormInput
        AllBinary.setPosition(this, x, y, this.z)
        this.verticleBuildAnimationInterface_pRTSLayer = (AllBinary.getInstance(verticleBuildAnimationInterfaceFactoryInterface, (0 % Int32)))
        this.buildAnimationInterface_pRTSLayer = AllBinary.getInstance(buildAnimationInterfaceFactoryInterface, (0 % Int32))
        this.baseAnimationInterface = AllBinary.getInstance(baseAnimationInterfaceFactoryInterface, (0 % Int32))
        this.emptyAnimationInterface = (AllBinary.getInstance(emptyAnimationInterfaceFactoryInterface, (0 % Int32)))
        this.indexedButShouldBeRotationAnimationInterface = (AllBinary.getInstance(animationInterfaceFactoryInterface, (0 % Int32)))
        this.initAnimationInterface = this.indexedButShouldBeRotationAnimationInterface
        this.destroyAnimationInterface = (AllBinary.getInstanceAnimation(proceduralAnimationInterfaceFactoryInterface, this.indexedButShouldBeRotationAnimationInterface))
        local animation = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
        this.rangeAnimation = animation
        this.initRangeAnimation = animation
        this.sensorRangeAnimation = animation
        this.initSensorRangeAnimation = animation
        this.animationInterface_pRTSLayer = this.initAnimationInterface
        this.geographicMapCellPositionAreaBase = AllBinary.newGeographicMapCellPositionArea(this)
        nothing
end

function newRTSLayer(remoteInfo::jOverloadType(:RemoteInfo), groupInterface, rootName, name, healthInterface::jOverloadType(:Health), rtsFormInput::jOverloadType(:RTSFormInput), animationInterfaceFactoryInterface::jOverloadType(:AnimationInterfaceFactoryInterface), emptyAnimationInterfaceFactoryInterface::jOverloadType(:AnimationInterfaceFactoryInterface), baseAnimationInterfaceFactoryInterface::jOverloadType(:AnimationInterfaceFactoryInterface), buildAnimationInterfaceFactoryInterface::jOverloadType(:AnimationInterfaceFactoryInterface), verticleBuildAnimationInterfaceFactoryInterface::jOverloadType(:AnimationInterfaceFactoryInterface), proceduralAnimationInterfaceFactoryInterface::jOverloadType(:ProceduralAnimationInterfaceFactoryInterface), rectangle::jOverloadType(:Rectangle), x, y, viewPosition::jOverloadType(:ViewPositionBase))
    initializeJavaClass(RTSLayer)
    this = RTSLayer()
    initRTSLayer(this, remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
    this
end


function setAllBinaryGameLayerManager(this::RTSLayer, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        jSuperInvoke(AllBinary.setAllBinaryGameLayerManager, MultiPlayerGameLayer, this, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local viewPosition2 = (AllBinary.getViewPosition(this))
        AllBinary.setTiledLayer(viewPosition2, tiledLayer)
        AllBinary.updateWaypointBehavior(this, geographicMapInterface)
        nothing
end


function updateWaypointBehavior(this::RTSLayer, geographicMapInterface::jOverloadType(:BasicGeographicMap))
        AllBinary.update(this.geographicMapCellPositionAreaBase, geographicMapInterface)
        nothing
end


function construct(this::RTSLayer, rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface))
        AllBinary.addListener(AllBinary.getInstance(ViewPositionEventHandler), (this))
        this.animationInterface_pRTSLayer = this.buildAnimationInterface_pRTSLayer
        this.hackVerticleBuild_pRTSLayer = (0 % Int32)
        nothing
end


function select(this::RTSLayer)
        this.rangeAnimation = this.initRangeAnimation
        this.sensorRangeAnimation = this.initSensorRangeAnimation
        AllBinary.setSelected(this, true)
        nothing
end


function deselect(this::RTSLayer)
        local animation = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
        this.rangeAnimation = animation
        this.sensorRangeAnimation = animation
        AllBinary.setSelected(this, false)
        nothing
end


function setSelected(this::RTSLayer, selected)
        this.selected_pRTSLayer = selected
        nothing
end


function isSelected(this::RTSLayer)
        return this.selected_pRTSLayer
end


function getPercentComplete(this::RTSLayer)
        return this.percentCompleteP
end


function getScrollSelectionForm(this::RTSLayer)
        return AllBinary.getNullScrollSelectionForm(ScrollSelectionForm)
end


function initInputProcessors(this::RTSLayer)
        AllBinary.init(GameInputProcessorUtil, this.inputProcessorArray)
        nothing
end


function processBuiltTick(this::RTSLayer, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        this.animationInterface_pRTSLayer = this.indexedButShouldBeRotationAnimationInterface
        nothing
end


function processTick(this::RTSLayer, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        try
            if AllBinary.isCompleted(this)
                AllBinary.processBuiltTick(this, allBinaryLayerManager)
            else
                AllBinary.build(this)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "processTick", e)
        end
        nothing
end


function processInput(this::RTSLayer, layerManager::jOverloadType(:AllBinaryLayerManager))
        nothing
        nothing
end


function reload(this::RTSLayer)
        nothing
        nothing
end


function onMovement(this::RTSLayer, trackingEvent::jOverloadType(:TrackingEvent))
        nothing
        nothing
end


function onMovementFound(this::RTSLayer, trackingEvent::jOverloadType(:TrackingEvent))
        nothing
        nothing
end


function paint(this::RTSLayer, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paintFirst, MultiPlayerGameLayer, this, graphics)
        local viewPosition = AllBinary.getViewPosition(this)
        local viewX::Int32 = AllBinary.getX(viewPosition)
        local viewY::Int32 = AllBinary.getY(viewPosition)
        AllBinary.paintXY(AllBinary.getAnimationInterface(this), graphics, viewX, viewY)
        nothing
end


function damage(this::RTSLayer, damage, damageType)
        nothing
        nothing
end


function getSourceId(this::RTSLayer)
        return staticGet_id(RTSLayer)
end


function downgrade(this::RTSLayer)
        AllBinary.downgrade(this.rtsLayerUtil_pRTSLayer, this)
        nothing
end


function upgrade(this::RTSLayer)
        AllBinary.upgrade(this.rtsLayerUtil_pRTSLayer, this)
        nothing
end


function isCompleted(this::RTSLayer)
        if this.hackVerticleBuild_pRTSLayer < this.BUILD_VALUE_pRTSLayer
            return false
        else
            return true
        end
end


function build(this::RTSLayer)
        if AllBinary.isTimeTNT(this.buildFrameTimeHelper_pRTSLayer)
            this.animationInterface_pRTSLayer = this.buildAnimationInterface_pRTSLayer
            AllBinary.nextFrame(this.verticleBuildAnimationInterface_pRTSLayer)
            this.hackVerticleBuild_pRTSLayer += Int32(1)
        end
        this.percentCompleteP = jDivide((100 % Int32) * this.hackVerticleBuild_pRTSLayer, this.BUILD_VALUE_pRTSLayer)
        AllBinary.updateInfo(AllBinary.getHudPaintable(this))
        nothing
end


function isSelfUpgradeable(this::RTSLayer)
        return true
end


function getCost(this::RTSLayer)
        return AllBinary.getCost(this.rtsLayerUtil_pRTSLayer, this)
end


function getDowngradeCost(this::RTSLayer)
        return AllBinary.getDowngradeCost(this.rtsLayerUtil_pRTSLayer, this)
end


function getUpgradeCost(this::RTSLayer)
        return AllBinary.getUpgradeCost(this.rtsLayerUtil_pRTSLayer, this)
end


function isUpgradeable(this::RTSLayer)
        if AllBinary.getLevel(this) < AllBinary.getMaxLevel(this)
            return true
        else
            return false
        end
end


function isDowngradeable(this::RTSLayer)
        if AllBinary.getLevel(this) > (1 % Int32)
            return true
        else
            return false
        end
end


function getLevel(this::RTSLayer)
        return this.level_pRTSLayer
end


function setLevel(this::RTSLayer, level)
        this.level_pRTSLayer = level
        nothing
end


function getVerticleBuildAnimationInterface(this::RTSLayer)
        return this.verticleBuildAnimationInterface_pRTSLayer
end


function getAnimationInterface(this::RTSLayer)
        return this.animationInterface_pRTSLayer
end


function setAnimationInterface(this::RTSLayer, animationInterface::jOverloadType(:Animation))
        this.animationInterface_pRTSLayer = animationInterface
        nothing
end


function setTarget(this::RTSLayer, targetGameLayer::jOverloadType(:PathFindingLayerInterface))
        local anotherTargetDistance::Int32 = AllBinary.getDistance(this.layerDistanceUtil_pRTSLayer, (this), (targetGameLayer))
        local waypointBehaviorBase = AllBinary.getWaypointBehavior(this)
        AllBinary.setTargetWithDistance(waypointBehaviorBase, (targetGameLayer), anotherTargetDistance)
        nothing
end


function createHudPaintable(this::RTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function getHudPaintable(this::RTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function getMaxLevel(this::RTSLayer)
        return this.maxLevel_pRTSLayer
end


function setMaxLevel(this::RTSLayer, maxLevel)
        this.maxLevel_pRTSLayer = maxLevel
        nothing
end


function getHealthInterface(this::RTSLayer)
        return this.healthInterface_pRTSLayer
end


function setHealthInterface(this::RTSLayer, healthInterface::jOverloadType(:Health))
        this.healthInterface_pRTSLayer = healthInterface
        nothing
end


function getRTSFormInput(this::RTSLayer)
        return this.rtsFormInput_pRTSLayer
end


function isDestroyed(this::RTSLayer)
        return this.destroyed_pRTSLayer
end


function setDestroyed(this::RTSLayer, destroyed)
        this.destroyed_pRTSLayer = destroyed
        if AllBinary.isDestroyed(this)
            AllBinary.add(AllBinary.getInstance(DestroyedLayerProcessor), this)
            AllBinary.removeListener(AllBinary.getInstance(ViewPositionEventHandler), this)
        end
        nothing
end


function getEndGeographicMapCellPositionList(this::RTSLayer)
        return AllBinary.getOccupyingGeographicMapCellPositionList(this.geographicMapCellPositionAreaBase)
end


function getGeographicMapCellPositionArea(this::RTSLayer)
        return this.geographicMapCellPositionAreaBase
end


function shouldHandleStartSameAsEnd(this::RTSLayer)
        return true
end


function handleCost(this::RTSLayer, ownerLayer::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function getWaypointBehavior(this::RTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function getParentLayer(this::RTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function getRTSLayer2LogHelper(this::RTSLayer)
        return this.rtsLayer2LogHelper
end


function getWaypointLogHelper(this::RTSLayer)
        return this.waypointLogHelperP
end


function getWaypoint2LogHelper(this::RTSLayer)
        return this.waypoint2LogHelperP
end


function getWaypointRunnableLogHelper(this::RTSLayer)
        return this.waypointRunnableLogHelperP
end


function shouldAddWaypointFromBuilding(this::RTSLayer)
        return false
end


function getCaptionAnimationHelper(this::RTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function isShowMoreCaptionStates(this::RTSLayer)
        return this.showMoreCaptionStates
end


function init(this::RTSLayer, geographicMapCellHistory::jOverloadType(:GeographicMapCellHistory), geographicMapCellPositionBasicArrayList::jOverloadType(:BasicArrayList))
        nothing
        nothing
end


function getCurrentGeographicMapCellPosition(this::RTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function getTopLeftGeographicMapCellPosition(this::RTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function getMoveOutOfBuildAreaPath(this::RTSLayer, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        throw(jNewException("RuntimeException", ""))
end


function setClosestGeographicMapCellHistory(this::RTSLayer, pathsList::jOverloadType(:BasicArrayList))
        nothing
        nothing
end


function teleportTo(this::RTSLayer, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        nothing
        nothing
end


function setLoad(this::RTSLayer, resource)
        nothing
        nothing
end


function getSurroundingGeographicMapCellPositionList(this::RTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function trackTo(this::RTSLayer, reason)
        nothing
        nothing
end


function trackToDXY(this::RTSLayer, dx, dy)
        nothing
        nothing
end


function isWaypointListEmptyOrOnlyTargets(this::RTSLayer)
        return false
end


function getTrackingEvent(this::RTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function buildingChase(this::RTSLayer, allbinaryLayer::jOverloadType(:AllBinaryLayer), cellPosition::jOverloadType(:GeographicMapCellPosition))
        return false
end


function allStop(this::RTSLayer)
        nothing
        nothing
end


function getMinStaticType(::Type{RTSLayer})
        return (1 % Int32)
end


function getMaxStaticType(::Type{RTSLayer})
        return (4 % Int32)
end


function isRTSLayer(::Type{RTSLayer}, layerInterface::jOverloadType(:AllBinaryLayer))
        if AllBinary.getType(layerInterface) >= AllBinary.getMinStaticType(RTSLayer) && AllBinary.getType(layerInterface) <= AllBinary.getMaxStaticType(RTSLayer)
            return true
        end
        return false
end


function implmentsTickableInterface(this::RTSLayer)
        return true
end


function implmentsGameInputInterface(this::RTSLayer)
        return true
end


function getRootName(this::RTSLayer)
        return this.rootName_pRTSLayer
end


function getRotationAnimationInterface(this::RTSLayer)
        return (this.indexedButShouldBeRotationAnimationInterface)
end


function setFrame(this::RTSLayer, index)
        AllBinary.setFrame(AllBinary.getRotationAnimationInterface(this), index)
        nothing
end


function setRotationAnimationInterface(this::RTSLayer, rotationAnimationInterface::jOverloadType(:RotationAnimation))
        this.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface
        nothing
end

