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

# extends MultiPlayerGameLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayer <: JObject
    debug::Bool
    showMoreCaptionStates::Bool
    inputProcessorArray::Any
    rtsLayer2LogHelper::Any
    waypointLogHelperP::Any
    waypoint2LogHelperP::Any
    waypointRunnableLogHelperP::Any
    rtsFormInput::Any
    verticleBuildAnimationInterface::Any
    rangeAnimation::Any
    initRangeAnimation::Any
    sensorRangeAnimation::Any
    initSensorRangeAnimation::Any
    baseAnimationInterface::Any
    buildFrameTimeHelper::Any
    buildAnimationInterface::Any
    animationInterface::Any
    initAnimationInterface::Any
    indexedButShouldBeRotationAnimationInterface::Any
    emptyAnimationInterface::Any
    destroyAnimationInterface::Any
    fireTimeHelper::Any
    rootName::Any
    hashtable::Any
    BUILD_VALUE::Int32
    geographicMapCellPositionAreaBase::Any
    healthInterface::Any
    level::Int32
    maxLevel::Int32
    hackVerticleBuild::Int32
    slightAngle::Int32
    percentCompleteP::Int32
    destroyed::Bool
    selected::Bool
    rtsLayerUtil::Any
    layerDistanceUtil::Any
    RTSLayer() = new()
end

const RTSLayer_idValue = Ref{Any}(nothing)
const RTSLayer_idSet = Ref(false)
function staticGet_id(::Type{RTSLayer})
    if !RTSLayer_idSet[]
        RTSLayer_idSet[] = true
        RTSLayer_idValue[] = Int32(0)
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
        RTSLayer_MAIN_INDEXValue[] = Int32(0)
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
        RTSLayer_SECONDARY_INDEXValue[] = Int32(1)
    end
    RTSLayer_SECONDARY_INDEXValue[]
end
function staticSet_SECONDARY_INDEX(::Type{RTSLayer}, value)
    RTSLayer_SECONDARY_INDEXSet[] = true
    RTSLayer_SECONDARY_INDEXValue[] = value
end

function initFieldsRTSLayer(this::RTSLayer)
    this.debug = false
    this.showMoreCaptionStates = false
    this.inputProcessorArray = nothing
    this.rtsLayer2LogHelper = nothing
    this.waypointLogHelperP = nothing
    this.waypoint2LogHelperP = nothing
    this.waypointRunnableLogHelperP = nothing
    this.rtsFormInput = nothing
    this.verticleBuildAnimationInterface = nothing
    this.rangeAnimation = nothing
    this.initRangeAnimation = nothing
    this.sensorRangeAnimation = nothing
    this.initSensorRangeAnimation = nothing
    this.baseAnimationInterface = nothing
    this.buildFrameTimeHelper = nothing
    this.buildAnimationInterface = nothing
    this.animationInterface = nothing
    this.initAnimationInterface = nothing
    this.indexedButShouldBeRotationAnimationInterface = nothing
    this.emptyAnimationInterface = nothing
    this.destroyAnimationInterface = nothing
    this.fireTimeHelper = nothing
    this.rootName = nothing
    this.hashtable = nothing
    this.BUILD_VALUE = Int32(0)
    this.geographicMapCellPositionAreaBase = nothing
    this.healthInterface = nothing
    this.level = Int32(0)
    this.maxLevel = Int32(0)
    this.hackVerticleBuild = Int32(0)
    this.slightAngle = Int32(0)
    this.percentCompleteP = Int32(0)
    this.destroyed = false
    this.selected = false
    this.rtsLayerUtil = nothing
    this.layerDistanceUtil = nothing
    this.debug = true
    this.showMoreCaptionStates = this.debug
    this.inputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    this.rtsLayer2LogHelper = AllBinary.getInstance(RTSLayer2LogHelper)
    this.waypointLogHelperP = AllBinary.getInstance(WaypointLogHelper)
    this.waypoint2LogHelperP = AllBinary.getInstance(Waypoint2LogHelper)
    this.waypointRunnableLogHelperP = AllBinary.getInstance(WaypointRunnableLogHelper)
    
    
    
    
    
    
    
    this.buildFrameTimeHelper = newTimeDelayHelper(Int32(50))
    
    
    
    
    
    
    this.fireTimeHelper = newTimeDelayHelper(Int32(700))
    
    this.hashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    this.BUILD_VALUE = Int32(63)
    
    this.healthInterface = staticGet_NULL_HEALTH(Health)
    this.level = Int32(1)
    this.maxLevel = Int32(1)
    this.hackVerticleBuild = this.BUILD_VALUE
    this.slightAngle = Int32(0)
    this.percentCompleteP = Int32(0)
    this.destroyed = false
    this.selected = false
    this.rtsLayerUtil = AllBinary.getInstance(RTSLayerUtil)
    this.layerDistanceUtil = AllBinary.getInstance(LayerDistanceUtil)
    nothing
end


function createSimulatedInstance(::Type{RTSLayer}, remoteInfo)
        local nullAnimationInterfaceFactoryInterface = AllBinary.getFactoryInstance(NullAnimationFactory)
        local nullIndexedAnimationInterfaceFactoryInterface = AllBinary.getFactoryInstance(NullIndexedAnimationFactory)
        return newRTSLayer(staticGet_REMOTE_INFO(RemoteInfo), AllBinary.getInstance(GroupFactory).NULL_GROUP_ARRAY, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_NULL_HEALTH(Health), AllBinary.getInstance(NullRTSFormInputFactory), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, AllBinary.getFactoryInstance(NullIndexedAnimationFactory), staticGet_SINGLETON(RectangleFactory), Int32(0), Int32(0), newTileLayerPositionIntoViewPosition())
end


function initRTSLayer(this::RTSLayer, remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
        initMultiPlayerGameLayer(this, remoteInfo, groupInterface, name, rectangle, viewPosition)
        initFieldsRTSLayer(this)
        AllBinary.initInputProcessors(this)
        this.rootName = rootName
        this.healthInterface = healthInterface
        this.rtsFormInput = rtsFormInput
        AllBinary.setPosition(this, x, y, this.z)
        this.verticleBuildAnimationInterface = (AllBinary.getInstance(verticleBuildAnimationInterfaceFactoryInterface, Int32(0)))
        this.buildAnimationInterface = AllBinary.getInstance(buildAnimationInterfaceFactoryInterface, Int32(0))
        this.baseAnimationInterface = AllBinary.getInstance(baseAnimationInterfaceFactoryInterface, Int32(0))
        this.emptyAnimationInterface = (AllBinary.getInstance(emptyAnimationInterfaceFactoryInterface, Int32(0)))
        this.indexedButShouldBeRotationAnimationInterface = (AllBinary.getInstance(animationInterfaceFactoryInterface, Int32(0)))
        this.initAnimationInterface = this.indexedButShouldBeRotationAnimationInterface
        this.destroyAnimationInterface = (AllBinary.getInstanceAnimation(proceduralAnimationInterfaceFactoryInterface, this.indexedButShouldBeRotationAnimationInterface))
        local animation = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), Int32(0))
        this.rangeAnimation = animation
        this.initRangeAnimation = animation
        this.sensorRangeAnimation = animation
        this.initSensorRangeAnimation = animation
        this.animationInterface = this.initAnimationInterface
        this.geographicMapCellPositionAreaBase = newGeographicMapCellPositionArea(this)
        nothing
end

function newRTSLayer(remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
    this = RTSLayer()
    initRTSLayer(this, remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
    this
end


function setAllBinaryGameLayerManager(this::RTSLayer, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local viewPosition2 = (AllBinary.getViewPosition(this))
        AllBinary.setTiledLayer(viewPosition2, tiledLayer)
        AllBinary.updateWaypointBehavior(this, geographicMapInterface)
        nothing
end


function updateWaypointBehavior(this::RTSLayer, geographicMapInterface)
        AllBinary.update(this.geographicMapCellPositionAreaBase, geographicMapInterface)
        nothing
end


function construct(this::RTSLayer, rtsPlayerLayerInterface)
        AllBinary.addListener(AllBinary.getInstance(ViewPositionEventHandler), (this))
        this.animationInterface = this.buildAnimationInterface
        this.hackVerticleBuild = Int32(0)
        nothing
end


function select(this::RTSLayer)
        this.rangeAnimation = this.initRangeAnimation
        this.sensorRangeAnimation = this.initSensorRangeAnimation
        AllBinary.setSelected(this, true)
        nothing
end


function deselect(this::RTSLayer)
        local animation = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), Int32(0))
        this.rangeAnimation = animation
        this.sensorRangeAnimation = animation
        AllBinary.setSelected(this, false)
        nothing
end


function setSelected(this::RTSLayer, selected)
        this.selected = selected
        nothing
end


function isSelected(this::RTSLayer)
        return this.selected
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


function processBuiltTick(this::RTSLayer, allBinaryLayerManager)
        this.animationInterface = this.indexedButShouldBeRotationAnimationInterface
        nothing
end


function processTick(this::RTSLayer, allBinaryLayerManager)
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


function processInput(this::RTSLayer, layerManager)
        nothing
        nothing
end


function reload(this::RTSLayer)
        nothing
        nothing
end


function onMovement(this::RTSLayer, trackingEvent)
        nothing
        nothing
end


function onMovementFound(this::RTSLayer, trackingEvent)
        nothing
        nothing
end


function paint(this::RTSLayer, graphics)
        AllBinary.paintFirst(this, graphics)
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
        AllBinary.downgrade(this.rtsLayerUtil, this)
        nothing
end


function upgrade(this::RTSLayer)
        AllBinary.upgrade(this.rtsLayerUtil, this)
        nothing
end


function isCompleted(this::RTSLayer)
        if this.hackVerticleBuild < this.BUILD_VALUE
            return false
        else
            return true
        end
end


function build(this::RTSLayer)
        if AllBinary.isTimeTNT(this.buildFrameTimeHelper)
            this.animationInterface = this.buildAnimationInterface
            AllBinary.nextFrame(this.verticleBuildAnimationInterface)
            this.hackVerticleBuild += Int32(1)
        end
        this.percentCompleteP = Int32(100) * this.hackVerticleBuild ÷ this.BUILD_VALUE
        AllBinary.updateInfo(AllBinary.getHudPaintable(this))
        nothing
end


function isSelfUpgradeable(this::RTSLayer)
        return true
end


function getCost(this::RTSLayer)
        return AllBinary.getCost(this.rtsLayerUtil, this)
end


function getDowngradeCost(this::RTSLayer)
        return AllBinary.getDowngradeCost(this.rtsLayerUtil, this)
end


function getUpgradeCost(this::RTSLayer)
        return AllBinary.getUpgradeCost(this.rtsLayerUtil, this)
end


function isUpgradeable(this::RTSLayer)
        if AllBinary.getLevel(this) < AllBinary.getMaxLevel(this)
            return true
        else
            return false
        end
end


function isDowngradeable(this::RTSLayer)
        if AllBinary.getLevel(this) > Int32(1)
            return true
        else
            return false
        end
end


function getLevel(this::RTSLayer)
        return this.level
end


function setLevel(this::RTSLayer, level)
        this.level = level
        nothing
end


function getVerticleBuildAnimationInterface(this::RTSLayer)
        return this.verticleBuildAnimationInterface
end


function getAnimationInterface(this::RTSLayer)
        return this.animationInterface
end


function setAnimationInterface(this::RTSLayer, animationInterface)
        this.animationInterface = animationInterface
        nothing
end


function setTarget(this::RTSLayer, targetGameLayer)
        local anotherTargetDistance::Int32 = AllBinary.getDistance(this.layerDistanceUtil, (this), (targetGameLayer))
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
        return this.maxLevel
end


function setMaxLevel(this::RTSLayer, maxLevel)
        this.maxLevel = maxLevel
        nothing
end


function getHealthInterface(this::RTSLayer)
        return this.healthInterface
end


function setHealthInterface(this::RTSLayer, healthInterface)
        this.healthInterface = healthInterface
        nothing
end


function getRTSFormInput(this::RTSLayer)
        return this.rtsFormInput
end


function isDestroyed(this::RTSLayer)
        return this.destroyed
end


function setDestroyed(this::RTSLayer, destroyed)
        this.destroyed = destroyed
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


function handleCost(this::RTSLayer, ownerLayer)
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


function init(this::RTSLayer, geographicMapCellHistory, geographicMapCellPositionBasicArrayList)
        nothing
        nothing
end


function getCurrentGeographicMapCellPosition(this::RTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function getTopLeftGeographicMapCellPosition(this::RTSLayer)
        throw(jNewException("RuntimeException", ""))
end


function getMoveOutOfBuildAreaPath(this::RTSLayer, geographicMapCellPosition)
        throw(jNewException("RuntimeException", ""))
end


function setClosestGeographicMapCellHistory(this::RTSLayer, pathsList)
        nothing
        nothing
end


function teleportTo(this::RTSLayer, geographicMapCellPosition)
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


function buildingChase(this::RTSLayer, allbinaryLayer, cellPosition)
        return false
end


function allStop(this::RTSLayer)
        nothing
        nothing
end


function getMinStaticType(::Type{RTSLayer})
        return Int32(1)
end


function getMaxStaticType(::Type{RTSLayer})
        return Int32(4)
end


function isRTSLayer(::Type{RTSLayer}, layerInterface)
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
        return this.rootName
end


function getRotationAnimationInterface(this::RTSLayer)
        return (this.indexedButShouldBeRotationAnimationInterface)
end


function setFrame(this::RTSLayer, index)
        AllBinary.setFrame(AllBinary.getRotationAnimationInterface(this), index)
        nothing
end


function setRotationAnimationInterface(this::RTSLayer, rotationAnimationInterface)
        this.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface
        nothing
end

