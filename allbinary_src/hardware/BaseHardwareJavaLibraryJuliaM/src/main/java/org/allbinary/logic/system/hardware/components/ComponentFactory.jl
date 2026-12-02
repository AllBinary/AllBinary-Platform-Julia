#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2011 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components
# java-import org.allbinary.string.CommonStrings

mutable struct ComponentFactory <: JObject
    VGA::Any
    IDE::Any
    SCSI::Any
    BRIDGE::Any
    ETHERNET::Any
    USB::Any
    MULTIMEDIA::Any
    PCI::Any
    RAID::Any
    SMBUS::Any
    PIC::Any
    Class::Any
    UNKNOWN::Any
    ComponentFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const ComponentFactory_instanceValue = Ref{Any}(nothing)
const ComponentFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{ComponentFactory})
    if !ComponentFactory_instanceSet[]
        ComponentFactory_instanceSet[] = true
        ComponentFactory_instanceValue[] = AllBinary.newComponentFactory()
    end
    ComponentFactory_instanceValue[]
end
function staticSet_instance(::Type{ComponentFactory}, value)
    ComponentFactory_instanceSet[] = true
    ComponentFactory_instanceValue[] = value
end

function initFieldsComponentFactory(this::ComponentFactory)
    this.VGA = AllBinary.newComponent("VGA")
    this.IDE = AllBinary.newComponent("IDE")
    this.SCSI = AllBinary.newComponent("SCSI")
    this.BRIDGE = AllBinary.newComponent("bridge")
    this.ETHERNET = AllBinary.newComponent("Ethernet")
    this.USB = AllBinary.newComponent("USB")
    this.MULTIMEDIA = AllBinary.newComponent("Multimedia")
    this.PCI = AllBinary.newComponent("PCI")
    this.RAID = AllBinary.newComponent("RAID")
    this.SMBUS = AllBinary.newComponent("SMBus")
    this.PIC = AllBinary.newComponent("PIC")
    this.Class = AllBinary.newComponent("Class")
    this.UNKNOWN = AllBinary.newComponent(AllBinary.getInstance(CommonStrings).UNKNOWN)
    nothing
end

function initComponentFactory(this::ComponentFactory)
    initFieldsComponentFactory(this)
end

function newComponentFactory()
    this = ComponentFactory()
    initComponentFactory(this)
    this
end


function getInstance(::Type{ComponentFactory})
        return staticGet_instance(ComponentFactory)
end

