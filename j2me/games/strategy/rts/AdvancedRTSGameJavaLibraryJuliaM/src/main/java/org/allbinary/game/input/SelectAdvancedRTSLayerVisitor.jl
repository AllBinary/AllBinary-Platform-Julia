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
# package org.allbinary.game.input

# extends Visitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SelectAdvancedRTSLayerVisitor <: JObject
    selectedRTSLayersPlayerGameInput::Any
    SelectAdvancedRTSLayerVisitor() = new()
end


function initFieldsSelectAdvancedRTSLayerVisitor(this::SelectAdvancedRTSLayerVisitor)
    this.selectedRTSLayersPlayerGameInput = nothing
    
    nothing
end


function initSelectAdvancedRTSLayerVisitor(this::SelectAdvancedRTSLayerVisitor, selectedRTSLayersPlayerGameInput)
        initVisitor(this)
        initFieldsSelectAdvancedRTSLayerVisitor(this)
        this.selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput
        nothing
end

function newSelectAdvancedRTSLayerVisitor(selectedRTSLayersPlayerGameInput)
    this = SelectAdvancedRTSLayerVisitor()
    initSelectAdvancedRTSLayerVisitor(this, selectedRTSLayersPlayerGameInput)
    this
end


function visit(this::SelectAdvancedRTSLayerVisitor, anyType)
        local selectedLayer = (anyType)
        if selectedLayer !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer) && AllBinary.getType(selectedLayer) == AllBinary.getStaticType(BuildingLayer)
            local rtsGameLayer = (selectedLayer)
            local assignWaypointsUtil = AllBinary.getInstance(AssignWaypointsUtil)
            local list = AllBinary.getSelectedBasicArrayList(this.selectedRTSLayersPlayerGameInput)
            local currentRTSLayer = nothing
            local unitLayer = nothing
            let
                local index::Int32 = AllBinary.size(list) - Int32(1)
                while index >= Int32(0)
                try
                currentRTSLayer = (AllBinary.get(list, index))
                if AllBinary.getType(currentRTSLayer) == AllBinary.getStaticType(UnitLayer)
                    unitLayer = (currentRTSLayer)
                    AllBinary.setParentLayer(unitLayer, rtsGameLayer)
                    AllBinary.set(assignWaypointsUtil, unitLayer, rtsGameLayer)
                end
                finally
                    index -= Int32(1)
                end
                end
            end
        end
        return AllBinary.getInstance(NullUtil).NULL_OBJECT
end

