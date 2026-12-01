#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

# extends AdvancedRTSGameLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UnitLayer <: JObject
    basicColorFactory::Any
    groupCommonFactory::Any
    layerPartialCellPositionsUtil::Any
    layerDistanceUtil::Any
    angleFactory::Any
    cellPositionFactory::Any
    maxResourceLoad::Int16
    vehicleProperties::Any
    accelerationBasicDecimal::Any
    decelerationBasicDecimal::Any
    trackingEvent::Any
    damageFloaters::Any
    damageFloatersPaintableInterface::Any
    healthBar::Any
    moveSoundInterface::Any
    initResourceAnimation::Any
    resourceAnimation::Any
    initPathAnimation::Any
    pathAnimation::Any
    captionAnimationHelper::Any
    decalAnimation::Any
    waypointLayerInterfaceFactoryInterface::Any
    resourceLoad::Int32
    weaponRange::Int32
    rtsLogHelper::Any
    rotationAnimationInterfaceP::Any
    movementAngle::Any
    steeringInsideGeographicMapCellPosition::Any
    sensorGeographicMapCellPositionList::Any
    CAPITAL_EVENT::Any
    UnitLayer() = new()
end

const UnitLayer_partialPositionListValue = Ref{Any}(nothing)
const UnitLayer_partialPositionListSet = Ref(false)
function staticGet_partialPositionList(::Type{UnitLayer})
    if !UnitLayer_partialPositionListSet[]
        UnitLayer_partialPositionListSet[] = true
        UnitLayer_partialPositionListValue[] = newBasicArrayListS(Int32(4))
    end
    UnitLayer_partialPositionListValue[]
end
function staticSet_partialPositionList(::Type{UnitLayer}, value)
    UnitLayer_partialPositionListSet[] = true
    UnitLayer_partialPositionListValue[] = value
end
const UnitLayer_SENSOR_RANGE_MULTIPLIERValue = Ref{Any}(nothing)
const UnitLayer_SENSOR_RANGE_MULTIPLIERSet = Ref(false)
function staticGet_SENSOR_RANGE_MULTIPLIER(::Type{UnitLayer})
    if !UnitLayer_SENSOR_RANGE_MULTIPLIERSet[]
        UnitLayer_SENSOR_RANGE_MULTIPLIERSet[] = true
        UnitLayer_SENSOR_RANGE_MULTIPLIERValue[] = Int32(6)
    end
    UnitLayer_SENSOR_RANGE_MULTIPLIERValue[]
end
function staticSet_SENSOR_RANGE_MULTIPLIER(::Type{UnitLayer}, value)
    UnitLayer_SENSOR_RANGE_MULTIPLIERSet[] = true
    UnitLayer_SENSOR_RANGE_MULTIPLIERValue[] = value
end
const UnitLayer_MOVEValue = Ref{Any}(nothing)
const UnitLayer_MOVESet = Ref(false)
function staticGet_MOVE(::Type{UnitLayer})
    if !UnitLayer_MOVESet[]
        UnitLayer_MOVESet[] = true
        UnitLayer_MOVEValue[] = "Moving"
    end
    UnitLayer_MOVEValue[]
end
function staticSet_MOVE(::Type{UnitLayer}, value)
    UnitLayer_MOVESet[] = true
    UnitLayer_MOVEValue[] = value
end

function initFieldsUnitLayer(this::UnitLayer)
    this.basicColorFactory = nothing
    this.groupCommonFactory = nothing
    this.layerPartialCellPositionsUtil = nothing
    this.layerDistanceUtil = nothing
    this.angleFactory = nothing
    this.cellPositionFactory = nothing
    this.maxResourceLoad = Int16(0)
    this.vehicleProperties = nothing
    this.accelerationBasicDecimal = nothing
    this.decelerationBasicDecimal = nothing
    this.trackingEvent = nothing
    this.damageFloaters = nothing
    this.damageFloatersPaintableInterface = nothing
    this.healthBar = nothing
    this.moveSoundInterface = nothing
    this.initResourceAnimation = nothing
    this.resourceAnimation = nothing
    this.initPathAnimation = nothing
    this.pathAnimation = nothing
    this.captionAnimationHelper = nothing
    this.decalAnimation = nothing
    this.waypointLayerInterfaceFactoryInterface = nothing
    this.resourceLoad = Int32(0)
    this.weaponRange = Int32(0)
    this.rtsLogHelper = nothing
    this.rotationAnimationInterfaceP = nothing
    this.movementAngle = nothing
    this.steeringInsideGeographicMapCellPosition = nothing
    this.sensorGeographicMapCellPositionList = nothing
    this.CAPITAL_EVENT = nothing
    this.basicColorFactory = AllBinary.getInstance(BasicColorFactory)
    this.groupCommonFactory = AllBinary.getInstance(GroupCommonFactory)
    this.layerPartialCellPositionsUtil = AllBinary.getInstance(LayerPartialCellPositionsUtil)
    this.layerDistanceUtil = AllBinary.getInstance(LayerDistanceUtil)
    this.angleFactory = AllBinary.getInstance(AngleFactory)
    this.cellPositionFactory = AllBinary.getInstance(CellPositionFactory)
    
    
    this.accelerationBasicDecimal = newBasicDecimal(Int32(1600))
    this.decelerationBasicDecimal = newBasicDecimal(-Int32(1000))
    
    this.damageFloaters = nothing
    this.damageFloatersPaintableInterface = nothing
    this.healthBar = nothing
    
    
    this.resourceAnimation = (AllBinary.getInstance(AllBinary.getFactoryInstance(NullIndexedAnimationFactory), Int32(0)))
    
    this.pathAnimation = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), Int32(0))
    this.captionAnimationHelper = newCaptionAnimationHelper(AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.getInstance(LayerCaptionResources).RESOURCE), Int32(0)), -Int32(23), -Int32(25), Int32(6), Int32(0))
    
    
    this.resourceLoad = Int32(0)
    this.weaponRange = Int32(0)
    this.rtsLogHelper = AllBinary.getInstance(RTSLayerLogHelper)
    
    this.movementAngle = this.angleFactory.NOT_ANGLE
    this.steeringInsideGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.sensorGeographicMapCellPositionList = newBasicArrayListD()
    this.CAPITAL_EVENT = newCapitalEvent(this)
    nothing
end


function initUnitLayer(this::UnitLayer, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, vehicleProperties, healthInterface, maxResourceLoad, moveSoundInterface, waypointLayerInterfaceFactoryInterface, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, direction, x, y, z, viewPosition)
        initAdvancedRTSGameLayer(this, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, newWaypointRTSFormInput(groupInterface, true), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
        initFieldsUnitLayer(this)
        AllBinary.setCollidableInferface(this, newCollidableUnitBehavior(true))
        this.waypointLayerInterfaceFactoryInterface = waypointLayerInterfaceFactoryInterface
        this.maxResourceLoad = AllBinary.shortValue(maxResourceLoad)
        this.moveSoundInterface = moveSoundInterface
        if AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(GameFeatureFactory).DAMAGE_FLOATERS)
            this.damageFloaters = newPtsDamageFloaters(this)
            this.damageFloatersPaintableInterface = this.damageFloaters
        else
            this.damageFloatersPaintableInterface = AllBinary.getInstance(NullPaintable)
            this.damageFloaters = newDamageFloaters()
        end
        if AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(GameFeatureFactory).HEALTH_BARS)
            this.healthBar = newHealthBar(this, AllBinary.getHealthInterface(this), newHealthBarTwodAnimation((this), AllBinary.getInstance(BasicHudFactory).BOTTOMLEFT), -Int32(1))
        else
            this.healthBar = AllBinary.getInstance(NullPaintable)
        end
        this.decalAnimation = (AllBinary.getInstance(decalAnimationInterfaceFactoryInterface, Int32(0)))
        this.initResourceAnimation = (AllBinary.getInstance(resourceAnimationInterfaceFactoryInterface, Int32(0)))
        AllBinary.setFrameByDirection(this.initResourceAnimation, direction)
        AllBinary.setFrameByDirection(this.decalAnimation, direction)
        this.rotationAnimationInterfaceP = (this.indexedButShouldBeRotationAnimationInterface)
        AllBinary.setFrameByDirection(this.rotationAnimationInterfaceP, direction)
        AllBinary.setMaxLevel(this, Int32(12))
        this.vehicleProperties = vehicleProperties
        this.trackingEvent = newTrackingEvent(this)
        this.initPathAnimation = newPathAnimation(this, AllBinary.getInstance(LinePathRelativeAnimation))
        nothing
end

function newUnitLayer(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, vehicleProperties, healthInterface, maxResourceLoad, moveSoundInterface, waypointLayerInterfaceFactoryInterface, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, direction, x, y, z, viewPosition)
    this = UnitLayer()
    initUnitLayer(this, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, vehicleProperties, healthInterface, maxResourceLoad, moveSoundInterface, waypointLayerInterfaceFactoryInterface, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, direction, x, y, z, viewPosition)
    this
end


function setAllBinaryGameLayerManager(this::UnitLayer, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this.initPathAnimation, allBinaryGameLayerManager)
        nothing
end


function updateWaypointBehavior(this::UnitLayer, geographicMapInterface)
        local hashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
        AllBinary.put(hashtable, this.groupCommonFactory.ID, AllBinary.getGroupInterface(this))
        AllBinary.put(hashtable, staticGet_ID(Layer), this)
        AllBinary.put(hashtable, staticGet_ID(AllBinaryGameLayerManager), this.allBinaryGameLayerManagerP)
        AllBinary.setWaypointBehavior(this, newUnitWaypointBehavior2(this, (AllBinary.getNextInstance(this.waypointLayerInterfaceFactoryInterface, hashtable, this.x, this.y, this.z))))
        local features = AllBinary.getInstance(Features)
        local waypoint = (AllBinary.isHTML(J2MEUtil) ? newMultipassNoCacheWaypoint(this, AllBinary.getInstance(AttackSound)) : newNoCacheWaypoint(this, AllBinary.getInstance(AttackSound)))
        AllBinary.setWaypoint(AllBinary.getWaypointBehavior(this), waypoint)
        AllBinary.updateWaypointBehavior(this, geographicMapInterface)
        AllBinary.initRangeHack(this)
        nothing
end


function construct(this::UnitLayer, rtsPlayerLayerInterface)
        AllBinary.construct(this, rtsPlayerLayerInterface)
        AllBinary.addListenerInterface(AllBinary.getInstance(TrackingEventHandler), this)
        AllBinary.addListenerInterface(AllBinary.getInstance(WaypointEventHandlerFactory, AllBinary.getGroupInterface(this)[Int32(0) + 1]), AllBinary.getUnitWaypointBehavior(this))
        AllBinary.addListenerInterface(AllBinary.getInstance(BuildingEventHandler), this)
        AllBinary.setCurrentPathGeographicMapCellPosition(AllBinary.getUnitWaypointBehavior(this), AllBinary.getCurrentGeographicMapCellPosition(this))
        AllBinary.updateSensorGeographicMapCellPositionList(this)
        AllBinary.setLastPathGeographicMapCellPosition(AllBinary.getUnitWaypointBehavior(this), AllBinary.getCurrentPathGeographicMapCellPosition(AllBinary.getUnitWaypointBehavior(this)))
        nothing
end


function updateSensorGeographicMapCellPositionList(this::UnitLayer)
        if AllBinary.shouldProcess(AllBinary.getInstance(VisibleCellPositionsSingleton))
            local currentGeographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(this)
            AllBinary.clear(this.sensorGeographicMapCellPositionList)
            AllBinary.add(this.sensorGeographicMapCellPositionList, currentGeographicMapCellPosition)
            local sensorRange::Int32 = this.weaponRange * staticGet_SENSOR_RANGE_MULTIPLIER(UnitLayer)
            local geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP)
            local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
            local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
            local totalCells::Int32 = (sensorRange ÷ AllBinary.getCellHeight(tiledLayer)) ÷ Int32(2)
            local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
            local column::Int32 = AllBinary.getColumn(currentGeographicMapCellPosition)
            local row::Int32 = AllBinary.getRow(currentGeographicMapCellPosition)
            local lastColumn::Int32 = column + totalCells
            local lastRow::Int32 = row + totalCells
            if lastColumn > AllBinary.getColumns(tiledLayer)
                lastColumn = AllBinary.getColumns(tiledLayer)
            end
            if lastRow > AllBinary.getRows(tiledLayer)
                lastRow = AllBinary.getRows(tiledLayer)
            end
            local firstColumn::Int32 = column - totalCells
            local firstRow::Int32 = row - totalCells
            if firstColumn < Int32(0)
                firstColumn = Int32(0)
            end
            if firstRow < Int32(0)
                firstRow = Int32(0)
            end
            let
                local index::Int32 = lastColumn - Int32(1)
                while index >= firstColumn
                try
                let
                    local index2::Int32 = lastRow - Int32(1)
                    while index2 >= firstRow
                    try
                    local geographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, index, index2)
                    if !AllBinary.contains(this.sensorGeographicMapCellPositionList, geographicMapCellPosition)
                        AllBinary.add(this.sensorGeographicMapCellPositionList, geographicMapCellPosition)
                    end
                    finally
                        index2 -= Int32(1)
                    end
                    end
                end
                finally
                    index -= Int32(1)
                end
                end
            end
        end
        nothing
end


function getSensorGeographicMapCellPositionList(this::UnitLayer)
        return this.sensorGeographicMapCellPositionList
end


function select(this::UnitLayer)
        this.pathAnimation = this.initPathAnimation
        AllBinary.select(this)
        nothing
end


function deselect(this::UnitLayer)
        this.pathAnimation = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), Int32(0))
        AllBinary.deselect(this)
        nothing
end


function setSelected(this::UnitLayer, selected)
        AllBinary.setSelected(this, selected)
        if selected
            if this.debug
                this.rtsLogHelper = AllBinary.getInstance(RTSLayerSelectedLogHelper)
            end
            this.rtsLayer2LogHelper = AllBinary.getInstance(RTSLayer2SelectedLogHelper)
        else
            if this.debug
                this.rtsLogHelper = AllBinary.getInstance(RTSLayerLogHelper)
            end
            this.rtsLayer2LogHelper = AllBinary.getInstance(RTSLayer2LogHelper)
        end
        nothing
end


function setClosestGeographicMapCellHistory(this::UnitLayer, pathsList)
        AllBinary.setClosestGeographicMapCellHistory(this.rtsLogHelper, this, pathsList)
        local closestIndex::Int32 = -Int32(1)
        local shortestDistance::Int32 = staticGet_MAX_VALUE(Integer)
        local currentDistance::Int32 = staticGet_MAX_VALUE(Integer)
        let
            local index::Int32 = AllBinary.size(pathsList) - Int32(1)
            while index >= Int32(0)
            try
            local geographicMapCellPositionBasicArrayList = (AllBinary.get(pathsList, index))
            local geographicMapCellPosition = (AllBinary.get(geographicMapCellPositionBasicArrayList, AllBinary.size(geographicMapCellPositionBasicArrayList) - Int32(1)))
            currentDistance = AllBinary.getDistanceAt(this.layerDistanceUtil, this, AllBinary.getMidPoint(geographicMapCellPosition))
            if currentDistance < shortestDistance
                shortestDistance = currentDistance
                closestIndex = index
            end
            finally
                index -= Int32(1)
            end
            end
        end
        if closestIndex >= Int32(0)
            geographicMapCellPositionBasicArrayList = (AllBinary.get(pathsList, closestIndex))
            geographicMapCellPosition = (AllBinary.get(geographicMapCellPositionBasicArrayList, Int32(0)))
            AllBinary.teleportTo(this, geographicMapCellPosition)
        end
        nothing
end


function init(this::UnitLayer, geographicMapCellHistory, geographicMapCellPositionBasicArrayList)
        AllBinary.trackAll(geographicMapCellHistory, geographicMapCellPositionBasicArrayList)
        nothing
end


function onMovement(this::UnitLayer, trackingEvent)
        try
            local layerInterface = (AllBinary.getLayerInterface(trackingEvent))
            if AllBinary.getGroupInterface(layerInterface)[Int32(0) + 1] != AllBinary.getGroupInterface(this)[Int32(0) + 1]
                AllBinary.add(AllBinary.getPossibleTargetList(AllBinary.getUnitWaypointBehavior(this)), layerInterface)
                AllBinary.onMovementFound(layerInterface, AllBinary.getTrackingEvent(this))
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "onMovement", e)
        end
        nothing
end


function onMovementFound(this::UnitLayer, trackingEvent)
        local layerInterface = (AllBinary.getLayerInterface(trackingEvent))
        if AllBinary.getGroupInterface(layerInterface)[Int32(0) + 1] != AllBinary.getGroupInterface(this)[Int32(0) + 1]
            AllBinary.add(AllBinary.getPossibleTargetList(AllBinary.getUnitWaypointBehavior(this)), layerInterface)
        end
        nothing
end


function initRangeHack(this::UnitLayer)
        local basicWeaponPart = (AllBinary.getPartInterfaceArray(this)[Int32(0) + 1])
        local weaponProperties = AllBinary.getWeaponProperties(basicWeaponPart)
        this.weaponRange = AllBinary.getRange(weaponProperties)
        this.initRangeAnimation = AllBinary.createW(AdjustedCircleAnimation, this.weaponRange, this.weaponRange, AllBinary.getWidth(this), this.basicColorFactory.GREEN)
        local sensorRange::Int32 = this.weaponRange * staticGet_SENSOR_RANGE_MULTIPLIER(UnitLayer)
        this.initSensorRangeAnimation = AllBinary.createW(AdjustedCircleAnimation, sensorRange, sensorRange, AllBinary.getWidth(this), this.basicColorFactory.RED)
        AllBinary.initRange(AllBinary.getUnitWaypointBehavior(this), this.weaponRange)
        this.fireTimeHelper.delay = (((AllBinary.getReloadTime(weaponProperties)) % Int32))
        nothing
end


function processBuiltTick(this::UnitLayer, allBinaryLayerManager)
        if !AllBinary.isAlive(AllBinary.getHealthInterface(this))
            if AllBinary.isReadyForExplosion(this)
                local currentFrame::Int32 = AllBinary.getFrame(this.destroyAnimationInterface)
                local size::Int32 = AllBinary.getSize(this.destroyAnimationInterface) - Int32(1)
                if currentFrame == size
                    if !AllBinary.isAlive(AllBinary.getHealthInterface(this))
                        AllBinary.setDestroyed(this, true)
                    end
                else
                    AllBinary.nextFrame(this.destroyAnimationInterface)
                end
            else
                AllBinary.setAnimationInterface(this, this.destroyAnimationInterface)
                AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(ExplosionBasicSound))
                AllBinary.onSmallShakeEvent(this.shakeListener)
                AllBinary.vibrate(this.vibration, this.duration, Int32(0), Int32(0))
                AllBinary.setReadyForExplosion(this, true)
            end
        else
            AllBinary.processBuiltTick(this, allBinaryLayerManager)
        end
        AllBinary.tick(this.captionAnimationHelper)
        AllBinary.processTick(AllBinary.getUnitWaypointBehavior(this), allBinaryLayerManager)
        nothing
end


function teleportTo(this::UnitLayer, geographicMapCellPosition)
        local point = AllBinary.getMidPoint(geographicMapCellPosition)
        AllBinary.setPosition(this, AllBinary.getX(point) - AllBinary.getHalfWidth(this), AllBinary.getY(point) - AllBinary.getHalfHeight(this), this.z)
        nothing
end


function getCurrentGeographicMapCellPosition(this::UnitLayer)
        local geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        local geographicMapCellPosition = AllBinary.getCellPositionAtXY(geographicMapInterface, this.x + AllBinary.getHalfWidth(this), this.y + AllBinary.getHalfHeight(this))
        local raceTrackGeographicMap = (geographicMapInterface)
        if !AllBinary.isValid(raceTrackGeographicMap, geographicMapCellPosition)
            throw(jNewException("Exception", jstr("Position is not really on the map: ") * jstr(geographicMapCellPosition)))
        end
        return geographicMapCellPosition
end


function fire(this::UnitLayer, layerManager, gameKeyEvent)
        if AllBinary.isTimeTNT(this.fireTimeHelper)
            AllBinary.fireAll(this, layerManager)
        else
            AllBinary.reload(this)
        end
        nothing
end


function left(this::UnitLayer)
        AllBinary.previousRotation(this.initResourceAnimation)
        AllBinary.previousRotation(this.decalAnimation)
        AllBinary.previousRotation(this.rotationAnimationInterfaceP)
        nothing
end


function right(this::UnitLayer)
        AllBinary.nextRotation(this.initResourceAnimation)
        AllBinary.nextRotation(this.decalAnimation)
        AllBinary.nextRotation(this.rotationAnimationInterfaceP)
        nothing
end


function down(this::UnitLayer)
        local velocityProperties = AllBinary.getVelocityProperties(AllBinary.getVehicleProperties(this))
        if !AllBinary.isOverXYMaxForwardVelocity(velocityProperties)
            AllBinary.accelerate(this, this.decelerationBasicDecimal)
        end
        nothing
end


function up(this::UnitLayer)
        local velocityProperties = AllBinary.getVelocityProperties(AllBinary.getVehicleProperties(this))
        if !AllBinary.isOverXYMaxForwardVelocity(velocityProperties)
            AllBinary.accelerate(this, this.accelerationBasicDecimal)
        end
        nothing
end


function initInputProcessors(this::UnitLayer)
        this.inputProcessorArray[staticGet_RIGHT(Canvas) + 1] = newSpecialRightGameInputProcessor(this)
        this.inputProcessorArray[staticGet_LEFT(Canvas) + 1] = newSpecialLeftGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_NUM0(Canvas) + 1] = newSpecialFireGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_POUND(Canvas) + 1] = this.inputProcessorArray[staticGet_KEY_NUM0(Canvas) + 1]
        this.inputProcessorArray[staticGet_DOWN(Canvas) + 1] = newSpecialDownGameInputProcessor(this)
        this.inputProcessorArray[staticGet_UP(Canvas) + 1] = newSpecialUpGameInputProcessor(this)
        AllBinary.initInputProcessors(this)
        nothing
end


function processInput(this::UnitLayer, layerManager)
        local list = AllBinary.getGameKeyEventList(this)
        local size::Int32 = AllBinary.size(list)
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            local anyType = AllBinary.get(list, index)
            local key::Int32 = AllBinary.getKey(GameKeyEventUtil, anyType)
            AllBinary.processEvent(this.inputProcessorArray[key + 1], layerManager, staticGet_NONE(GameKeyEvent))
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.clear(list)
        AllBinary.groundFriction(this)
        AllBinary.move(this)
        nothing
end


function accelerate(this::UnitLayer, accelerate)
        AllBinary.addVelocityi(AllBinary.getVelocityProperties(AllBinary.getVehicleProperties(this)), AllBinary.getUnscaled(accelerate), ((AllBinary.getAngle(AllBinary.getAngleInfoP(this.rotationAnimationInterfaceP))) % Int32), Int32(90))
        nothing
end


function fireAll(this::UnitLayer, layerManager)
        local angleInfo = AllBinary.getAngleInfoP(this.rotationAnimationInterfaceP)
        local angle::Int32 = (((AllBinary.getAngle(angleInfo) + this.slightAngle)) % Int32)
        AllBinary.put(this.hashtable, AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(1)), AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), ((AllBinary.getValue(AllBinary.getAt(AllBinary.getInstance(AngleFactory), angle))) % Int32)))
        local salvoInterface = (AllBinary.getPartInterfaceArray(this)[Int32(0) + 1])
        AllBinary.process(salvoInterface, layerManager, ((angle) % Int16), ((Int32(90)) % Int16))
        nothing
end


function downgrade(this::UnitLayer)
        if AllBinary.getLevel(this) > Int32(1)
            AllBinary.downgrade(this)
        end
        nothing
end


function upgrade(this::UnitLayer)
        AllBinary.upgrade(this)
        AllBinary.initRangeHack(this)
        nothing
end


function groundFriction(this::UnitLayer)
        local vehicleFrictionProperties = AllBinary.getVehicleFrictionProperties(AllBinary.getVehicleProperties(this))
        AllBinary.friction(AllBinary.getVehicleFrictionProperties(AllBinary.getVehicleProperties(this)), AllBinary.getVelocityProperties(AllBinary.getVehicleProperties(this)), AllBinary.getTireFrictionNominator(vehicleFrictionProperties))
        nothing
end


function trackTo(this::UnitLayer, reason)
        local waypointBehaviorBase = (this.waypointBehaviorBase)
        local nextUnvisitedPathGeographicMapCellPosition = AllBinary.getNextUnvisitedPathGeographicMapCellPosition(waypointBehaviorBase)
        local point = AllBinary.getMidPoint(nextUnvisitedPathGeographicMapCellPosition)
        local dx::Int32 = (AllBinary.getXP(this) + AllBinary.getHalfWidth(this)) - AllBinary.getX(point)
        local dy::Int32 = (AllBinary.getYP(this) + AllBinary.getHalfHeight(this)) - AllBinary.getY(point)
        AllBinary.trackTo(this.rtsLogHelper, this, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason)
        AllBinary.trackToDXY(this, dx, dy)
        nothing
end


function trackToDXY(this::UnitLayer, dx, dy)
        local angleOfTarget::Int32 = Int32(0)
        AllBinary.trackToDXYTargetAngle(this, dx, dy, angleOfTarget)
        nothing
end


function turnTo(this::UnitLayer, dx, dy, targetAngle)
        local waypointBehaviorBase = (this.waypointBehaviorBase)
        local nextUnvisitedPathGeographicMapCellPosition = AllBinary.getNextUnvisitedPathGeographicMapCellPosition(waypointBehaviorBase)
        local evading::Bool = false
        if AllBinary.getSensorAction(AllBinary.getUnitWaypointBehavior(this)) == AllBinary.getInstance(SensorActionFactory).EVADE
            AllBinary.evade(this.rtsLogHelper, this)
            evading = true
            targetAngle += Int32(180)
        end
        local angleInfo = AllBinary.getAngleInfoP(this.rotationAnimationInterfaceP)
        local angle::Int32 = AllBinary.adjustAngleToFrameAngle(AllBinary.getInstance(FrameUtil), AllBinary.getAngle(angleInfo) - Int32(270))
        AllBinary.turnTo(this.rtsLogHelper, this, dx, dy, angleInfo, angle, this.movementAngle, evading, targetAngle)
        local gameKeyEventFactory = AllBinary.getInstance(GameKeyEventFactory)
        if dx == Int32(0) && dy == Int32(0)
            AllBinary.doneMoving(this.rtsLogHelper, this)
            return true
        elseif (((AllBinary.getValue(this.movementAngle)) % Int32)) == angle
            if dx > Int32(0) && this.movementAngle === this.angleFactory.LEFT
                AllBinary.movingLeft(this.rtsLogHelper, this)
                return false
            end
            if dx < Int32(0) && this.movementAngle === this.angleFactory.RIGHT
                AllBinary.movingRight(this.rtsLogHelper, this)
                return false
            end
            if dy > Int32(0) && this.movementAngle === this.angleFactory.UP
                AllBinary.movingUp(this.rtsLogHelper, this)
                return false
            end
            if dy < Int32(0) && this.movementAngle === this.angleFactory.DOWN
                AllBinary.movingDown(this.rtsLogHelper, this)
                return false
            end
            AllBinary.currentMoveEnded(this.rtsLogHelper, this)
            if this.movementAngle === this.angleFactory.LEFT || this.movementAngle === this.angleFactory.RIGHT
                AllBinary.handleDeltalY(this, dx, dy)
            elseif this.movementAngle === this.angleFactory.UP || this.movementAngle === this.angleFactory.DOWN
                AllBinary.handleDeltalX(this, dx, dy)
            end
            return true
        else
            if nextUnvisitedPathGeographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                if this.steeringInsideGeographicMapCellPosition !== nextUnvisitedPathGeographicMapCellPosition
                    if Base.abs(dx) > Base.abs(dy) && dy != Int32(0)
                        AllBinary.handleDeltalY(this, dx, dy)
                    elseif dx != Int32(0)
                        AllBinary.handleDeltalX(this, dx, dy)
                    else
                        AllBinary.handleDeltalY(this, dx, dy)
                    end
                end
                local deltaAngle2::Int32 = AllBinary.getValue(this.movementAngle) - angle
                if deltaAngle2 > Int32(0)
                    AllBinary.rotateRight(this.rtsLogHelper, this)
                    AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_RIGHT(Canvas)))
                else
                    AllBinary.rotateLeft(this.rtsLogHelper, this)
                    AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_LEFT(Canvas)))
                end
                return true
            else
                AllBinary.noRotation(this.rtsLogHelper, this)
            end
            return false
        end
end


function handleDeltalX(this::UnitLayer, dx, dy)
        local waypointBehaviorBase = (this.waypointBehaviorBase)
        local nextUnvisitedPathGeographicMapCellPosition = AllBinary.getNextUnvisitedPathGeographicMapCellPosition(waypointBehaviorBase)
        if dx > Int32(0)
            this.movementAngle = this.angleFactory.LEFT
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
        else
            this.movementAngle = this.angleFactory.RIGHT
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
        end
        AllBinary.handle(this.rtsLogHelper, this, this.movementAngle)
        nothing
end


function handleDeltalY(this::UnitLayer, dx, dy)
        local waypointBehaviorBase = (this.waypointBehaviorBase)
        local nextUnvisitedPathGeographicMapCellPosition = AllBinary.getNextUnvisitedPathGeographicMapCellPosition(waypointBehaviorBase)
        if dy > Int32(0)
            this.movementAngle = this.angleFactory.UP
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
        else
            this.movementAngle = this.angleFactory.DOWN
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition
        end
        AllBinary.handle(this.rtsLogHelper, this, this.movementAngle)
        nothing
end


function trackToDXYTargetAngle(this::UnitLayer, dx, dy, targetAngle)
        local list = AllBinary.getSteeringVisitorList(AllBinary.getUnitWaypointBehavior(this))
        if AllBinary.size(list) > Int32(0)
            let
                local index::Int32 = AllBinary.size(list) - Int32(1)
                while index >= Int32(0)
                try
                local steeringVisitor = (AllBinary.get(list, index))
                local anyType = AllBinary.visit(steeringVisitor, this)
                if anyType === nothing
                    AllBinary.removeAt(list, index)
                end
                finally
                    index -= Int32(1)
                end
                end
            end
            AllBinary.fireOrMove(this)
        elseif !AllBinary.turnTo(this, dx, dy, targetAngle)
            AllBinary.fireOrMove(this)
        end
        nothing
end


function fireOrMove(this::UnitLayer)
        local gameKeyEventFactory = AllBinary.getInstance(GameKeyEventFactory)
        if AllBinary.needToMove(AllBinary.getUnitWaypointBehavior(this))
            AllBinary.steeringUp(this.rtsLayer2LogHelper, this)
            if this.showMoreCaptionStates && !AllBinary.isShowing(this.captionAnimationHelper)
                AllBinary.update(this.captionAnimationHelper, staticGet_MOVE(UnitLayer), this.basicColorFactory.GREEN)
            end
            AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_UP(Canvas)))
        else
            AllBinary.update(this.captionAnimationHelper, AllBinary.getInstance(CommonPhoneStrings).FIRE, this.basicColorFactory.RED)
            AllBinary.steeringFireOrStop(this.rtsLayer2LogHelper, this)
            AllBinary.allStop(this)
            AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_KEY_NUM0(Canvas)))
            AllBinary.fireEvent(AllBinary.getInstance(TrackingEventHandler), AllBinary.getTrackingEvent(this))
        end
        nothing
end


function move(this::UnitLayer)
        try
            local velocityProperties = AllBinary.getVelocityProperties(AllBinary.getVehicleProperties(this))
            local velocityXScaled::Int64 = ((AllBinary.getScaled(AllBinary.getVelocityXBasicDecimalP(velocityProperties))) % Int64)
            local velocityYScaled::Int64 = ((AllBinary.getScaled(AllBinary.getVelocityYBasicDecimalP(velocityProperties))) % Int64)
            AllBinary.move(AllBinary.getUnitWaypointBehavior(this))
            if velocityXScaled != Int64(0) || velocityYScaled != Int64(0)
                AllBinary.setMoving(AllBinary.getUnitWaypointBehavior(this), true)
                local geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP)
                local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
                AllBinary.getAllDXY(this.layerPartialCellPositionsUtil, geographicMapInterface, this, ((velocityXScaled) % Int32), ((velocityYScaled) % Int32), AllBinary.getPartialpositionlist(UnitLayer))
                local cellPosition = (AllBinary.getCellPositionWithDrop(AllBinary.getInstance(DropCellPositionHistory), AllBinary.getPartialpositionlist(UnitLayer)))
                if cellPosition === this.cellPositionFactory.NONE
                    local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
                    local tiledLayerUtil = AllBinary.getInstance(TiledLayerUtil)
                    local x::Int32 = this.x + ((velocityXScaled) % Int32)
                    local y::Int32 = this.y + ((velocityYScaled) % Int32)
                    x = AllBinary.keepOnMapX(tiledLayerUtil, tiledLayer, x, AllBinary.getWidth(this))
                    y = AllBinary.keepOnMapY(tiledLayerUtil, tiledLayer, y, AllBinary.getHeight(this))
                    AllBinary.setPosition(this, x, y, this.z)
                else
                    local allbinaryLayer = AllBinary.getLayerInterface(AllBinary.getInstance(DropCellPositionHistory), cellPosition)
                    AllBinary.setMovingFromStopped(AllBinary.getUnitWaypointBehavior(this), false)
                    AllBinary.addBuildingChase(AllBinary.getUnitWaypointBehavior(this), allbinaryLayer, cellPosition)
                end
            end
            if AllBinary.isMoving(AllBinary.getUnitWaypointBehavior(this))
                AllBinary.fireEvent(AllBinary.getInstance(TrackingEventHandler), AllBinary.getTrackingEvent(this))
            else
                AllBinary.setMovingFromStopped(AllBinary.getUnitWaypointBehavior(this), false)
            end
            if AllBinary.isMovingFromStopped(AllBinary.getUnitWaypointBehavior(this)) && AllBinary.isVisible(this)
                AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), this.moveSoundInterface)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "move", e)
        end
        nothing
end


function allStop(this::UnitLayer)
        local velocityProperties = AllBinary.getVelocityProperties(AllBinary.getVehicleProperties(this))
        AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(velocityProperties), Int32(0))
        AllBinary.setint(AllBinary.getVelocityYBasicDecimalP(velocityProperties), Int32(0))
        nothing
end


function paint(this::UnitLayer, graphics)
        if AllBinary.isVisible(this)
            AllBinary.paint(this, graphics)
            local viewPosition = AllBinary.getViewPosition(this)
            local viewX::Int32 = AllBinary.getX(viewPosition)
            local viewY::Int32 = AllBinary.getY(viewPosition)
            AllBinary.paintXY(this.decalAnimation, graphics, viewX, viewY)
            AllBinary.paintXY(this.rangeAnimation, graphics, viewX, viewY)
            AllBinary.paintXY(this.sensorRangeAnimation, graphics, viewX, viewY)
            AllBinary.paint(this.damageFloatersPaintableInterface, graphics)
            AllBinary.paint(this.healthBar, graphics)
            AllBinary.paintXY(this.captionAnimationHelper, graphics, viewX, viewY)
            AllBinary.paintXY(this.pathAnimation, graphics, viewX, viewY)
            AllBinary.paintXY(this.resourceAnimation, graphics, viewX, viewY)
        end
        nothing
end


function onBuildingEvent(this::UnitLayer, event)
        local buildingLayer = (AllBinary.getRtsLayer(event))
        AllBinary.moveAwayFromBuilding(AllBinary.getUnitWaypointBehavior(this), buildingLayer)
        nothing
end


function getVehicleProperties(this::UnitLayer)
        return this.vehicleProperties
end


function damage(this::UnitLayer, damage, damageType)
        AllBinary.damage(this, damage, damageType)
        AllBinary.add(this.damageFloaters, damage)
        if damage > Int32(0)
            AllBinary.damage(AllBinary.getHealthInterface(this), damage)
        end
        nothing
end


function getDamage(this::UnitLayer, damageType)
        return Int32(0)
end


function setDestroyed(this::UnitLayer, destroyed)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, "setDestroyed")
        AllBinary.setDestroyed(this, destroyed)
        if AllBinary.isDestroyed(this)
            AllBinary.removeListener(AllBinary.getInstance(WaypointEventHandlerFactory, AllBinary.getGroupInterface(this)[Int32(0) + 1]), AllBinary.getUnitWaypointBehavior(this))
            AllBinary.removeListener(AllBinary.getInstance(TrackingEventHandler), this)
            AllBinary.removeListener(AllBinary.getInstance(BuildingEventHandler), this)
            if !AllBinary.isAlive(AllBinary.getHealthInterface(this))
                local damage::Int32 = AllBinary.getMaxHealth(AllBinary.getHealthInterface(this))
                if damage > Int32(10)
                    AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(ExplosionBasicSound))
                    if damage < Int32(100)
                        AllBinary.onSmallShakeEvent(this.shakeListener)
                        AllBinary.vibrate(this.vibration, this.duration, Int32(0), Int32(0))
                    elseif damage < Int32(1000)
                        AllBinary.onMediumShakeEvent(this.shakeListener)
                        AllBinary.vibrate(this.vibration, this.duration * Int32(2), Int32(0), Int32(0))
                    elseif damage < Int32(3000)
                        AllBinary.onLargeShakeEvent(this.shakeListener)
                        AllBinary.vibrate(this.vibration, this.duration * Int32(4), Int32(0), Int32(0))
                    end
                end
            end
        end
        nothing
end


function getLoad(this::UnitLayer)
        return this.resourceLoad
end


function clearResourceAnimation(this::UnitLayer)
        this.resourceAnimation = (AllBinary.getInstance(AllBinary.getFactoryInstance(NullIndexedAnimationFactory), Int32(0)))
        nothing
end


function setLoad(this::UnitLayer, resource)
        if resource > Int32(0)
            this.resourceAnimation = this.initResourceAnimation
        else
            AllBinary.clearResourceAnimation(this)
        end
        this.resourceLoad = resource
        nothing
end


function addLoad(this::UnitLayer, resource)
        this.resourceLoad += resource
        nothing
end


function handleCost(this::UnitLayer, ownerLayer)
        if AllBinary.getLoad(this) > Int32(0)
            AllBinary.setValue(this.CAPITAL_EVENT, AllBinary.getLoad(this))
            AllBinary.fireEvent(AllBinary.getInstance(CapitalEventHandlerFactory, AllBinary.getGroupInterface(ownerLayer)[Int32(0) + 1]), this.CAPITAL_EVENT)
            AllBinary.setLoad(this, Int32(0))
        end
        nothing
end


function createHudPaintable(this::UnitLayer)
        local rtsLayerHudPaintable = AllBinary.getInstance(RTSLayerHudPaintable)
        AllBinary.setBasicColorP(rtsLayerHudPaintable, AllBinary.getForegroundBasicColor(this.allBinaryGameLayerManagerP))
        AllBinary.setRtsLayer(rtsLayerHudPaintable, this)
        return rtsLayerHudPaintable
end


function getHudPaintable(this::UnitLayer)
        local rtsLayerHudPaintable = AllBinary.getInstance(RTSLayerHudPaintable)
        return rtsLayerHudPaintable
end


function getType(this::UnitLayer)
        return Int32(1)
end


function getStaticType(::Type{UnitLayer})
        return Int32(1)
end


function getUnitWaypointBehavior(this::UnitLayer)
        return (AllBinary.getWaypointBehavior(this))
end


function getTrackingEvent(this::UnitLayer)
        return this.trackingEvent
end


function getCaptionAnimationHelper(this::UnitLayer)
        return this.captionAnimationHelper
end


function isSelfUpgradeable(this::UnitLayer)
        return false
end


function getMaxResourceLoad(this::UnitLayer)
        return this.maxResourceLoad
end


function getPartialpositionlist(::Type{UnitLayer})
        return staticGet_partialPositionList(UnitLayer)
end

