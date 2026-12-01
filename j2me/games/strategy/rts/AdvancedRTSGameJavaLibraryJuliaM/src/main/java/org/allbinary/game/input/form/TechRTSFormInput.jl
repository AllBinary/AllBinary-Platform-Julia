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
# package org.allbinary.game.input.form

# extends RTSFormInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TechRTSFormInput <: JObject
    EVENT::Any
    noMoneyGameNotificationEvent::Any
    TechRTSFormInput() = new()
end


function initFieldsTechRTSFormInput(this::TechRTSFormInput)
    this.EVENT = nothing
    this.noMoneyGameNotificationEvent = nothing
    this.EVENT = newAllBinaryEventObject(this)
    
    nothing
end


function initTechRTSFormInput(this::TechRTSFormInput, groupInterface)
        initRTSFormInput(this, groupInterface)
        initFieldsTechRTSFormInput(this)
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        this.noMoneyGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).NO_MONEY, AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(2)), basicColorFactory.WHITE, AllBinary.getInstance(BooleanFactory).FALSE)
        nothing
end

function newTechRTSFormInput(groupInterface)
    this = TechRTSFormInput()
    initTechRTSFormInput(this, groupInterface)
    this
end


function setAllBinaryGameLayerManager(this::TechRTSFormInput, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        AllBinary.setBasicColorP(this.noMoneyGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        nothing
end


function processGameSpecific(this::TechRTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex)
        AllBinary.process(this, layerManager)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        local stringMaker = newStringMaker()
        local technologyRTSInterfaceImageItem = (item)
        local rtsInterface = AllBinary.getRtsInterface(technologyRTSInterfaceImageItem)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendboolean(AllBinary.append(stringMaker, "isUpgradeable: "), AllBinary.isUpgradeable(rtsInterface))), this, commonStrings.PROCESS)
        if AllBinary.isUpgradeable(rtsInterface)
            local cost::Int32 = AllBinary.getUpgradeCost(rtsInterface)
            local capital = AllBinary.getCapital(rtsPlayerLayerInterface)
            AllBinary.delete(stringMaker, Int32(0), AllBinary.length(stringMaker))
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.appendint(stringMaker, cost), "<="), ((AllBinary.getTotalMoney(capital)) % Int32))), this, commonStrings.PROCESS)
            if cost <= AllBinary.getTotalMoney(capital)
                AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(BuildingSound))
                AllBinary.removeMoney(capital, cost)
                AllBinary.upgrade(rtsInterface)
                AllBinary.update(technologyRTSInterfaceImageItem)
                AllBinary.fireEvent(AllBinary.getInstance(TechEventHandler), this.EVENT)
            else
                AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
                if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                    AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.noMoneyGameNotificationEvent)
                end
            end
        end
        nothing
end

