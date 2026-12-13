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
# java-import org.allbinary.game.identification.GroupCommonFactory
# java-import org.allbinary.game.layer.RTSLayer
# java-import org.allbinary.game.layer.RTSPlayerLayerInterface
# java-import org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem
# java-import org.allbinary.graphics.form.item.ABCustomItem
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.direction.DirectionFactory
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.form.ScrollSelectionForm
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.layer.LayerInterfaceFactoryInterface
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
# java-import org.allbinary.util.ABHashtable

mutable struct RTSFormInput <: JObject
    logUtil::Any
    groupCommonFactory_pRTSFormInput::Any
    hashtable_pRTSFormInput::Any
    newUnconstructedRTSLayerInterfaceArray::Any
    groupInterfaceArray::Any
    selectedGeographicCellPosition_pRTSFormInput::Any
    stickyItemSelected_pRTSFormInput::Bool
    selectedStickyItemIndex_pRTSFormInput::Int32
    selectedStickyItem_pRTSFormInput::Any
    RTSFormInput() = new(nothing, nothing, nothing, nothing, nothing, nothing, false, Int32(0), nothing)
end


function initFieldsRTSFormInput(this::RTSFormInput)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.groupCommonFactory_pRTSFormInput = AllBinary.getInstance(GroupCommonFactory)
    this.hashtable_pRTSFormInput = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    this.newUnconstructedRTSLayerInterfaceArray = jNewArray(Any, (7 % Int32), nothing)
    
    this.selectedGeographicCellPosition_pRTSFormInput = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    
    
    this.selectedStickyItem_pRTSFormInput = AllBinary.getNullInstance(ABCustomItem)
    nothing
end


function initRTSFormInput(this::RTSFormInput, groupInterfaceArray)
        initFieldsRTSFormInput(this)
        local size::Int32 = jArrayLength(this.newUnconstructedRTSLayerInterfaceArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            this.newUnconstructedRTSLayerInterfaceArray[index + 1] = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            finally
                index += Int32(1)
            end
            end
        end
        this.groupInterfaceArray = groupInterfaceArray
        AllBinary.put(this.hashtable_pRTSFormInput, AllBinary.getInstance(DirectionFactory).NAME, AllBinary.getInstance(DirectionFactory).DOWN)
        if groupInterfaceArray !== nothing
            AllBinary.put(this.hashtable_pRTSFormInput, this.groupCommonFactory_pRTSFormInput.ID, groupInterfaceArray)
        end
        nothing
end

function newRTSFormInput(groupInterfaceArray)
    initializeJavaClass(RTSFormInput)
    this = RTSFormInput()
    initRTSFormInput(this, groupInterfaceArray)
    this
end


function setAllBinaryGameLayerManager(this::RTSFormInput, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        nothing
        nothing
end


function processAtPoint(this::RTSFormInput, associatedRtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer), rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerManager::jOverloadType(:AllBinaryLayerManager), point::jOverloadType(:GPoint))
        local index::Int32 = AllBinary.getIndexAt(this, rtsPlayerLayerInterface, point)
        if index < (0 % Int32)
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


function process(this::RTSFormInput, layerManager::jOverloadType(:AllBinaryLayerManager))
        AllBinary.setAllBinaryGameLayerManager(this, (layerManager))
        nothing
end


function processGameSpecific(this::RTSFormInput, associatedRtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer), rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerManager::jOverloadType(:AllBinaryLayerManager), item::jOverloadType(:ABCustomItem), index)
        nothing
        nothing
end


function processSticky(this::RTSFormInput, associatedRtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer), rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerManager::jOverloadType(:AllBinaryLayerManager), point::jOverloadType(:GPoint))
        local index::Int32 = AllBinary.getIndexAt(this, rtsPlayerLayerInterface, point)
        if index < (0 % Int32)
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


function processStickyGameSpecific(this::RTSFormInput, associatedRtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer), rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerManager::jOverloadType(:AllBinaryLayerManager), item::jOverloadType(:ABCustomItem), index)
        nothing
        nothing
end


function getItemAt(this::RTSFormInput, rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), point::jOverloadType(:GPoint))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Point: "), AllBinary.toString(AllBinary.getInstance(StringUtil), point))), this, "getItemAt")
        local scrollSelectionForm = AllBinary.getCurrentScrollSelectionForm(rtsPlayerLayerInterface)
        return AllBinary.getSelectedItem(scrollSelectionForm, point)
end


function getIndexAt(this::RTSFormInput, rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), point::jOverloadType(:GPoint))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Point: "), AllBinary.toString(AllBinary.getInstance(StringUtil), point))), this, "getItemAt")
        local scrollSelectionForm = AllBinary.getCurrentScrollSelectionForm(rtsPlayerLayerInterface)
        return AllBinary.getSelectedIndexForPoint(scrollSelectionForm, point)
end


function getInstance(this::RTSFormInput, layerManager::jOverloadType(:AllBinaryLayerManager), aItem::jOverloadType(:ABCustomItem), geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local item = (aItem)
        local layerInterfaceFactoryInterface = AllBinary.getLayerInterfaceFactoryInterface(item)
        local cellPoint = AllBinary.getPoint(geographicMapCellPosition)
        if layerInterfaceFactoryInterface !== nothing
            AllBinary.put(this.hashtable_pRTSFormInput, staticGet_ID(AllBinaryGameLayerManager), layerManager)
            return (AllBinary.getNextInstance(layerInterfaceFactoryInterface, AllBinary.getHashtable(this), AllBinary.getX(cellPoint), AllBinary.getY(cellPoint), AllBinary.getZ(cellPoint)))
        end
        return AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
end


function getSelectedGeographicCellPosition(this::RTSFormInput)
        return this.selectedGeographicCellPosition_pRTSFormInput
end


function setSelectedGeographicCellPosition(this::RTSFormInput, selectedGeographicCellPosition::jOverloadType(:GeographicMapCellPosition))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Selected GeographicMapCellPosition: "), AllBinary.toString(selectedGeographicCellPosition))), this, "setSelectedGeographicCellPosition")
        this.selectedGeographicCellPosition_pRTSFormInput = selectedGeographicCellPosition
        nothing
end


function isStickyItemSelected(this::RTSFormInput)
        return this.stickyItemSelected_pRTSFormInput
end


function setStickyItemSelected(this::RTSFormInput, stickyItemSelected)
        this.stickyItemSelected_pRTSFormInput = stickyItemSelected
        nothing
end


function getSelectedStickyItem(this::RTSFormInput)
        return this.selectedStickyItem_pRTSFormInput
end


function setSelectedStickyItem(this::RTSFormInput, selectedStickyItem::jOverloadType(:ABCustomItem))
        this.selectedStickyItem_pRTSFormInput = selectedStickyItem
        nothing
end


function getSelectedStickyItemIndex(this::RTSFormInput)
        return this.selectedStickyItemIndex_pRTSFormInput
end


function setSelectedStickyItemIndex(this::RTSFormInput, selectedStickyItemIndex)
        this.selectedStickyItemIndex_pRTSFormInput = selectedStickyItemIndex
        nothing
end


function getHashtable(this::RTSFormInput)
        return this.hashtable_pRTSFormInput
end

