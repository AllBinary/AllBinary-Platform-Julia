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
# package org.allbinary.logic.system.os.windows
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
# java-import org.allbinary.logic.communication.log.config.type.LogConfigTypes
# java-import org.allbinary.logic.system.os.GenericOperatingSystem
# java-import org.allbinary.logic.system.os.NoOperatingSystem
# java-import org.allbinary.logic.system.os.OperatingSystems
# java-import org.allbinary.logic.system.os.SystemProperties
# java-import org.allbinary.string.CommonStrings

mutable struct WindowsOperatingSystemFactory <: JObject
    logUtil::Any
    WindowsOperatingSystemFactory() = new(nothing)
end

const WindowsOperatingSystemFactory_instanceValue = Ref{Any}(nothing)
const WindowsOperatingSystemFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{WindowsOperatingSystemFactory})
    if !WindowsOperatingSystemFactory_instanceSet[]
        WindowsOperatingSystemFactory_instanceSet[] = true
        WindowsOperatingSystemFactory_instanceValue[] = AllBinary.newWindowsOperatingSystemFactory()
    end
    WindowsOperatingSystemFactory_instanceValue[]
end
function staticSet_instance(::Type{WindowsOperatingSystemFactory}, value)
    WindowsOperatingSystemFactory_instanceSet[] = true
    WindowsOperatingSystemFactory_instanceValue[] = value
end

function initFieldsWindowsOperatingSystemFactory(this::WindowsOperatingSystemFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end


function getInstance(::Type{WindowsOperatingSystemFactory})
        return staticGet_instance(WindowsOperatingSystemFactory)
end


function initWindowsOperatingSystemFactory(this::WindowsOperatingSystemFactory)
        initFieldsWindowsOperatingSystemFactory(this)
        nothing
        nothing
end

function newWindowsOperatingSystemFactory()
    initializeJavaClass(WindowsOperatingSystemFactory)
    this = WindowsOperatingSystemFactory()
    initWindowsOperatingSystemFactory(this)
    this
end


function getOperatingSystemInstance(this::WindowsOperatingSystemFactory)
        try
            local operatingSystems = AllBinary.getInstance(OperatingSystems)
            local osName = AllBinary.getName(AllBinary.getInstance(SystemProperties))
            local operatingSystemInterface = nothing
            if jCompareTo(osName, operatingSystems.WINDOWS_NT) == (0 % Int32)
                operatingSystemInterface = AllBinary.newWindowsOS()
            elseif jCompareTo(osName, operatingSystems.WINDOWS_10) == (0 % Int32)
                operatingSystemInterface = AllBinary.newWindowsOS()
            elseif jCompareTo(osName, operatingSystems.WINDOWS_11) == (0 % Int32)
                operatingSystemInterface = AllBinary.newWindowsOS()
            elseif jCompareTo(osName, operatingSystems.WINDOWS2000) == (0 % Int32)
                operatingSystemInterface = AllBinary.newWindowsOS()
            elseif jCompareTo(osName, operatingSystems.WINDOWS_XP) == (0 % Int32)
                operatingSystemInterface = AllBinary.newWindowsOS()
            elseif jCompareTo(osName, operatingSystems.WINDOWS_VISTA) == (0 % Int32)
                operatingSystemInterface = AllBinary.newWindowsOS()
            else
                if AllBinary.isUnknownSpecificOSAllowed(operatingSystems)
                    operatingSystemInterface = AllBinary.newWindowsOS()
                else
                    throw(jNewException("Exception", jstr("Specific Windows OS Not Supported: ") * jstr(osName)))
                end
            end
            return operatingSystemInterface
        catch e
            if AllBinary.contains(staticGet_LOGGING(LogConfigTypes), AllBinary.getInstance(LogConfigTypeFactory).FACTORYERROR)
                local commonStrings = AllBinary.getInstance(CommonStrings)
                AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            end
            return staticGet_NO_OPERATING_SYSTEM(NoOperatingSystem)
        end
end

