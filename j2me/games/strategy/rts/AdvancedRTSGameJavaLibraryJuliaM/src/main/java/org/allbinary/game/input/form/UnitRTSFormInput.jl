#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
=#
# Generated Code Do Not Modify
# package org.allbinary.game.input.form

# extends RTSFormInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UnitRTSFormInput <: JObject
    noMoneyGameNotificationEvent::Any
    newUnitGameNotificationEvent::Any
    UnitRTSFormInput() = new()
end

const UnitRTSFormInput_DECAL_IDValue = Ref{Any}(nothing)
const UnitRTSFormInput_DECAL_IDSet = Ref(false)
function staticGet_DECAL_ID(::Type{UnitRTSFormInput})
    if !UnitRTSFormInput_DECAL_IDSet[]
        UnitRTSFormInput_DECAL_IDSet[] = true
        UnitRTSFormInput_DECAL_IDValue[] = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(23))
    end
    UnitRTSFormInput_DECAL_IDValue[]
end
function staticSet_DECAL_ID(::Type{UnitRTSFormInput}, value)
    UnitRTSFormInput_DECAL_IDSet[] = true
    UnitRTSFormInput_DECAL_IDValue[] = value
end

function initFieldsUnitRTSFormInput(this::UnitRTSFormInput)
    this.noMoneyGameNotificationEvent = nothing
    this.newUnitGameNotificationEvent = nothing
    
    
    nothing
end


function initUnitRTSFormInput(this::UnitRTSFormInput, groupInterface)
        initRTSFormInput(this, groupInterface)
        initFieldsUnitRTSFormInput(this)
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        this.noMoneyGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).NO_MONEY, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.WHITE, AllBinary.getInstance(BooleanFactory).FALSE)
        this.newUnitGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).NEW_UNIT, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.WHITE, AllBinary.getInstance(BooleanFactory).FALSE)
        AllBinary.put(AllBinary.getHashtable(this), staticGet_ID(WorkWaypoint), AllBinary.getAt(smallIntegerSingletonFactory, Int32(50)))
        nothing
end

function newUnitRTSFormInput(groupInterface)
    this = UnitRTSFormInput()
    initUnitRTSFormInput(this, groupInterface)
    this
end


function setAllBinaryGameLayerManager(this::UnitRTSFormInput, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        AllBinary.setBasicColorP(this.noMoneyGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.newUnitGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        nothing
end


function processGameSpecific(this::UnitRTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex)
        AllBinary.process(this, layerManager)
        local associatedRtsLayer2 = (associatedRtsLayer)
        local geographicMapCellPositionArea = associatedRtsLayer2.geographicMapCellPositionAreaBase
        local geographicMapCellPosition = AllBinary.getNextSurroundingGeographicMapCellPosition(geographicMapCellPositionArea)
        AllBinary.put(AllBinary.getHashtable(this), staticGet_ID(Layer), associatedRtsLayer)
        AllBinary.put(AllBinary.getHashtable(this), staticGet_DECAL_ID(UnitRTSFormInput), AllBinary.getDecalBasicColor(((rtsPlayerLayerInterface))))
        if this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1] == AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1] = AllBinary.getInstance(this, layerManager, item, geographicMapCellPosition)
        else
            local selectedCellPoint = AllBinary.getPoint(geographicMapCellPosition)
            local positionedLayer = (this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1])
            AllBinary.setPosition(positionedLayer, AllBinary.getX(selectedCellPoint), AllBinary.getY(selectedCellPoint), AllBinary.getZP(positionedLayer))
            local geographicMapCompositeInterface = (positionedLayer.allBinaryGameLayerManagerP)
            local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
            AllBinary.update(positionedLayer.geographicMapCellPositionAreaBase, geographicMapInterface)
        end
        local cellPoint = AllBinary.getMidPoint(geographicMapCellPosition)
        local rtsLayer = (this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1])
        AllBinary.setPosition(rtsLayer, AllBinary.getX(cellPoint) - AllBinary.getHalfWidth(rtsLayer), AllBinary.getY(cellPoint) - AllBinary.getHalfHeight(rtsLayer), AllBinary.getZP(rtsLayer))
        AllBinary.attemptBuild(this, associatedRtsLayer2, rtsPlayerLayerInterface, layerManager, (rtsLayer), itemIndex)
        nothing
end


function attemptBuild(this::UnitRTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex)
        local cost::Int32 = AllBinary.getCost(layerInterface)
        local capital = AllBinary.getCapital(rtsPlayerLayerInterface)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "Trying to Build: ")
        AllBinary.append(stringBuffer, AllBinary.getName(layerInterface))
        AllBinary.append(stringBuffer, " for: \$")
        AllBinary.appendint(stringBuffer, cost)
        AllBinary.append(stringBuffer, " with ")
        AllBinary.appendint(stringBuffer, ((AllBinary.getTotalMoney(capital)) % Int32))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "attemptBuild")
        if cost <= AllBinary.getTotalMoney(capital)
            AllBinary.construct(layerInterface, rtsPlayerLayerInterface)
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1] = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(BuildingSound))
            AllBinary.removeMoney(capital, cost)
            AllBinary.set(AllBinary.getInstance(AssignWaypointsUtil), (layerInterface), (associatedRtsLayer))
            AllBinary.appendAt(layerManager, layerInterface, staticGet_total(PlayersSingletonFactory))
            local advancedRTSPlayerLayerInterface = (rtsPlayerLayerInterface)
            local advancedPlayerOwnedRTSLayers = AllBinary.getAdvancedPlayerOwnedRTSLayers(advancedRTSPlayerLayerInterface)
            AllBinary.addUnit(advancedPlayerOwnedRTSLayers, layerInterface)
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.newUnitGameNotificationEvent)
            end
        else
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.noMoneyGameNotificationEvent)
            end
        end
        nothing
end

