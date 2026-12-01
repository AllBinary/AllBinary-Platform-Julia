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
# package org.allbinary.game.layer

# extends RTSLayerFormFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AdvancedRTSLayerFormFactory <: JObject
    logUtil::Any
    scrollSelectionForm::Any
    AdvancedRTSLayerFormFactory() = new()
end


function initFieldsAdvancedRTSLayerFormFactory(this::AdvancedRTSLayerFormFactory)
    this.logUtil = nothing
    this.scrollSelectionForm = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    nothing
end


function initAdvancedRTSLayerFormFactory(this::AdvancedRTSLayerFormFactory, label, itemArrayFactoryInterface)
        initRTSLayerFormFactory(this)
        initFieldsAdvancedRTSLayerFormFactory(this)
        local scrollSelectionForm = AllBinary.getNullScrollSelectionForm(ScrollSelectionForm)
        try
            local items = AllBinary.getItems(itemArrayFactoryInterface)
            scrollSelectionForm = AllBinary.getInstance(RTSScrollSelectionFormFactory, label, items)
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e)
        end
        this.scrollSelectionForm = scrollSelectionForm
        nothing
end

function newAdvancedRTSLayerFormFactory(label, itemArrayFactoryInterface)
    this = AdvancedRTSLayerFormFactory()
    initAdvancedRTSLayerFormFactory(this, label, itemArrayFactoryInterface)
    this
end


function getInstance(this::AdvancedRTSLayerFormFactory, rtsLayer)
        return this.scrollSelectionForm
end

