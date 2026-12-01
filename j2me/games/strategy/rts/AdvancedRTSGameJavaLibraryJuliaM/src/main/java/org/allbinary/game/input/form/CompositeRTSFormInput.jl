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
mutable struct CompositeRTSFormInput <: JObject
    rtsFormInputArray::Any
    itemIndex::Any
    isPrimaryWaypointCreator::Bool
    CompositeRTSFormInput() = new()
end


function initFieldsCompositeRTSFormInput(this::CompositeRTSFormInput)
    this.rtsFormInputArray = nothing
    this.itemIndex = nothing
    this.isPrimaryWaypointCreator = false
    
    
    
    nothing
end


function initCompositeRTSFormInput(this::CompositeRTSFormInput, groupInterface, isPrimaryWaypointCreator, itemIndex)
        initRTSFormInput(this, groupInterface)
        initFieldsCompositeRTSFormInput(this)
        this.itemIndex = itemIndex
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator
        this.rtsFormInputArray = jNewArray(Any, Int32(2), nothing)
        this.rtsFormInputArray[Int32(0) + 1] = newWaypointRTSFormInput(this.groupInterfaceArray, isPrimaryWaypointCreator)
        this.rtsFormInputArray[Int32(1) + 1] = newUnitRTSFormInput(this.groupInterfaceArray)
        nothing
end

function newCompositeRTSFormInput(groupInterface, isPrimaryWaypointCreator, itemIndex)
    this = CompositeRTSFormInput()
    initCompositeRTSFormInput(this, groupInterface, isPrimaryWaypointCreator, itemIndex)
    this
end


function setAllBinaryGameLayerManager(this::CompositeRTSFormInput, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        local size::Int32 = jArrayLength(this.rtsFormInputArray)
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            AllBinary.setAllBinaryGameLayerManager(this.rtsFormInputArray[index + 1], allBinaryGameLayerManager)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function processAtPoint(this::CompositeRTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
        local scrollSelectionForm = AllBinary.getCurrentScrollSelectionForm(rtsPlayerLayerInterface)
        local index::Int32 = AllBinary.getSelectedIndexForPoint(scrollSelectionForm, point)
        if AllBinary.isStickyItemSelected(this) && associatedRtsLayer === AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            if AllBinary.getSelectedStickyItemIndex(this) <= this.itemIndex[Int32(0) + 1]
                AllBinary.processAtPoint(this.rtsFormInputArray[Int32(0) + 1], associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
            end
        elseif index > this.itemIndex[Int32(0) + 1]
            AllBinary.processAtPoint(this.rtsFormInputArray[Int32(1) + 1], associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
        end
        nothing
end


function processGameSpecific(this::CompositeRTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, jstr(jstr(AllBinary.getInstance(CommonLabels).INDEX_LABEL + index) * jstr(" > ")) * jstr(this.itemIndex[Int32(0) + 1]), this, commonStrings.PROCESS)
        if AllBinary.isStickyItemSelected(this) && associatedRtsLayer === AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            if AllBinary.getSelectedStickyItemIndex(this) <= this.itemIndex[Int32(0) + 1]
                AllBinary.processGameSpecific(this.rtsFormInputArray[Int32(0) + 1], associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
            end
        elseif index > this.itemIndex[Int32(0) + 1]
            AllBinary.processGameSpecific(this.rtsFormInputArray[Int32(1) + 1], associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        end
        nothing
end


function processSticky(this::CompositeRTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
        return AllBinary.processSticky(this.rtsFormInputArray[Int32(0) + 1], associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
end


function processStickyGameSpecific(this::CompositeRTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        AllBinary.processStickyGameSpecific(this.rtsFormInputArray[Int32(0) + 1], associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        nothing
end


function getSelectedStickyItemIndex(this::CompositeRTSFormInput)
        return AllBinary.getSelectedStickyItemIndex(this.rtsFormInputArray[Int32(0) + 1])
end


function isStickyItemSelected(this::CompositeRTSFormInput)
        return AllBinary.isStickyItemSelected(this.rtsFormInputArray[Int32(0) + 1])
end


function setStickyItemSelected(this::CompositeRTSFormInput, stickyItemSelected)
        AllBinary.setStickyItemSelected(this.rtsFormInputArray[Int32(0) + 1], stickyItemSelected)
        nothing
end


function getSelectedStickyItem(this::CompositeRTSFormInput)
        return AllBinary.getSelectedStickyItem(this.rtsFormInputArray[Int32(0) + 1])
end


function setSelectedStickyItem(this::CompositeRTSFormInput, selectedStickyItem)
        AllBinary.setSelectedStickyItem(this.rtsFormInputArray[Int32(0) + 1], selectedStickyItem)
        nothing
end

