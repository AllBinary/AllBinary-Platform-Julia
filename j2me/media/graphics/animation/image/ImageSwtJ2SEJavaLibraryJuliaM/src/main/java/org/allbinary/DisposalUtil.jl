#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.string.CommonStrings
# java-import org.eclipse.swt.graphics.Resource
# java-import org.microemu.device.swt.SwtMutableImage

mutable struct DisposalUtil <: JObject
    commonStrings::Any
    DisposalUtil() = new(nothing)
end

const DisposalUtil_instanceValue = Ref{Any}(nothing)
const DisposalUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{DisposalUtil})
    if !DisposalUtil_instanceSet[]
        DisposalUtil_instanceSet[] = true
        DisposalUtil_instanceValue[] = AllBinary.newDisposalUtil()
    end
    DisposalUtil_instanceValue[]
end
function staticSet_instance(::Type{DisposalUtil}, value)
    DisposalUtil_instanceSet[] = true
    DisposalUtil_instanceValue[] = value
end

function initFieldsDisposalUtil(this::DisposalUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    nothing
end

function initDisposalUtil(this::DisposalUtil)
    initFieldsDisposalUtil(this)
end

function newDisposalUtil()
    this = DisposalUtil()
    initDisposalUtil(this)
    this
end


function getInstance(::Type{DisposalUtil})
        return staticGet_instance(DisposalUtil)
end


function disposeImage(this::DisposalUtil, image::jOverloadType(:Image))
        if image === nothing
            return
        end
        if AllBinary.isMutable(image)
            local mutableImage = (image)
            AllBinary.disposeResource(this, (AllBinary.getImage(mutableImage)))
        else
            nothing
        end
        nothing
end


function disposeResource(this::DisposalUtil, resource::jOverloadType(:Resource))
        if !AllBinary.isDisposed(resource)
            Base.println(jstr(this.commonStrings.CLOSE))
            AllBinary.dispose(resource)
        end
        nothing
end

