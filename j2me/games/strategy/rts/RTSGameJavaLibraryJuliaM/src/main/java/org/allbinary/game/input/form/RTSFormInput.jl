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
# package org.allbinary.game.input.form

mutable struct RTSFormInput <: JObject
    logUtil::Any
    groupCommonFactory::Any
    hashtable::Any
    newUnconstructedRTSLayerInterfaceArray::Any
    groupInterfaceArray::Any
    selectedGeographicCellPosition::Any
    stickyItemSelected::Bool
    selectedStickyItemIndex::Int32
    selectedStickyItem::Any
    RTSFormInput() = new()
end


function initFieldsRTSFormInput(this::RTSFormInput)
    this.logUtil = nothing
    this.groupCommonFactory = nothing
    this.hashtable = nothing
    this.newUnconstructedRTSLayerInterfaceArray = nothing
    this.groupInterfaceArray = nothing
    this.selectedGeographicCellPosition = nothing
    this.stickyItemSelected = false
    this.selectedStickyItemIndex = Int32(0)
    this.selectedStickyItem = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.groupCommonFactory = AllBinary.getInstance(GroupCommonFactory)
    this.hashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    this.newUnconstructedRTSLayerInterfaceArray = jNewArray(Any, Int32(7), nothing)
    
    this.selectedGeographicCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.stickyItemSelected = false
    this.selectedStickyItemIndex = Int32(0)
    this.selectedStickyItem = AllBinary.getNullInstance(ABCustomItem)
    nothing
end


function initRTSFormInput(this::RTSFormInput, groupInterfaceArray)
        initFieldsRTSFormInput(this)
        local size::Int32 = jArrayLength(this.newUnconstructedRTSLayerInterfaceArray)
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            this.newUnconstructedRTSLayerInterfaceArray[index + 1] = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            finally
                index += Int32(1)
            end
            end
        end
        this.groupInterfaceArray = groupInterfaceArray
        AllBinary.put(this.hashtable, AllBinary.getInstance(DirectionFactory).NAME, AllBinary.getInstance(DirectionFactory).DOWN)
        if groupInterfaceArray !== nothing
            AllBinary.put(this.hashtable, this.groupCommonFactory.ID, groupInterfaceArray)
        end
        nothing
end

function newRTSFormInput(groupInterfaceArray)
    this = RTSFormInput()
    initRTSFormInput(this, groupInterfaceArray)
    this
end


function setAllBinaryGameLayerManager(this::RTSFormInput, allBinaryGameLayerManager)
        nothing
        nothing
end


function processAtPoint(this::RTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
        local index::Int32 = AllBinary.getIndexAt(this, rtsPlayerLayerInterface, point)
        if index < Int32(0)
            return
        end
        local scrollSelectionForm = AllBinary.getCurrentScrollSelectionForm(rtsPlayerLayerInterface)
        local item = AllBinary.get(scrollSelectionForm, index)
        if item === nothing
            return
        end
        AllBinary.processGameSpecific(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        nothing
end


function process(this::RTSFormInput, layerManager)
        AllBinary.setAllBinaryGameLayerManager(this, (layerManager))
        nothing
end


function processGameSpecific(this::RTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        nothing
        nothing
end


function processSticky(this::RTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
        local index::Int32 = AllBinary.getIndexAt(this, rtsPlayerLayerInterface, point)
        if index < Int32(0)
            return false
        end
        local scrollSelectionForm = AllBinary.getCurrentScrollSelectionForm(rtsPlayerLayerInterface)
        local item = AllBinary.get(scrollSelectionForm, index)
        if item === nothing
            return false
        end
        AllBinary.processStickyGameSpecific(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        return true
end


function processStickyGameSpecific(this::RTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        nothing
        nothing
end


function getItemAt(this::RTSFormInput, rtsPlayerLayerInterface, point)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), "Point: "), AllBinary.toString(AllBinary.getInstance(StringUtil), point))), this, "getItemAt")
        local scrollSelectionForm = AllBinary.getCurrentScrollSelectionForm(rtsPlayerLayerInterface)
        return AllBinary.getSelectedItem(scrollSelectionForm, point)
end


function getIndexAt(this::RTSFormInput, rtsPlayerLayerInterface, point)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), "Point: "), AllBinary.toString(AllBinary.getInstance(StringUtil), point))), this, "getItemAt")
        local scrollSelectionForm = AllBinary.getCurrentScrollSelectionForm(rtsPlayerLayerInterface)
        return AllBinary.getSelectedIndexForPoint(scrollSelectionForm, point)
end


function getInstance(this::RTSFormInput, layerManager, aItem, geographicMapCellPosition)
        local item = (aItem)
        local layerInterfaceFactoryInterface = AllBinary.getLayerInterfaceFactoryInterface(item)
        local cellPoint = AllBinary.getPoint(geographicMapCellPosition)
        if layerInterfaceFactoryInterface !== nothing
            AllBinary.put(this.hashtable, staticGet_ID(AllBinaryGameLayerManager), layerManager)
            return (AllBinary.getNextInstance(layerInterfaceFactoryInterface, AllBinary.getHashtable(this), AllBinary.getX(cellPoint), AllBinary.getY(cellPoint), AllBinary.getZ(cellPoint)))
        end
        return AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
end


function getSelectedGeographicCellPosition(this::RTSFormInput)
        return this.selectedGeographicCellPosition
end


function setSelectedGeographicCellPosition(this::RTSFormInput, selectedGeographicCellPosition)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), "Selected GeographicMapCellPosition: "), AllBinary.toString(selectedGeographicCellPosition))), this, "setSelectedGeographicCellPosition")
        this.selectedGeographicCellPosition = selectedGeographicCellPosition
        nothing
end


function isStickyItemSelected(this::RTSFormInput)
        return this.stickyItemSelected
end


function setStickyItemSelected(this::RTSFormInput, stickyItemSelected)
        this.stickyItemSelected = stickyItemSelected
        nothing
end


function getSelectedStickyItem(this::RTSFormInput)
        return this.selectedStickyItem
end


function setSelectedStickyItem(this::RTSFormInput, selectedStickyItem)
        this.selectedStickyItem = selectedStickyItem
        nothing
end


function getSelectedStickyItemIndex(this::RTSFormInput)
        return this.selectedStickyItemIndex
end


function setSelectedStickyItemIndex(this::RTSFormInput, selectedStickyItemIndex)
        this.selectedStickyItemIndex = selectedStickyItemIndex
        nothing
end


function getHashtable(this::RTSFormInput)
        return this.hashtable
end

