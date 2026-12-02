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
# package org.allbinary.logic.system.hardware.windows
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.system.hardware.HardwareInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.BridgeInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.CpuInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.EthernetInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.FireWireInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.HardDriveInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.MachineAccessControlAddressInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.MediaInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.MonitorInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.UsbInterface
# java-import org.allbinary.logic.system.hardware.components.interfaces.VideoInterface
# java-import org.allbinary.util.ABHashtable
# java-interfaces WindowsHardware HardwareInterface

mutable struct WindowsHardware <: JObject
    WindowsHardware() = new()
end


function initFieldsWindowsHardware(this::WindowsHardware)
    nothing
end


function initWindowsHardware(this::WindowsHardware)
        initFieldsWindowsHardware(this)
        nothing
        nothing
end

function newWindowsHardware()
    initializeJavaClass(WindowsHardware)
    this = WindowsHardware()
    initWindowsHardware(this)
    this
end


function getMultimedia(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function getBridge(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function getCpu(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function getEthernet(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function getFireWire(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function getHardDriveController(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function getHardDrive(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function getMachineAccessControlAddress(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function getMonitor(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function getUsb(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function getVideo(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function getComponent(this::WindowsHardware, index)
        throw(jNewException("RuntimeException", ""))
end


function toString(this::WindowsHardware)
        return AllBinary.getInstance(StringUtil).EMPTY_STRING
end


function compareTo(this::WindowsHardware, hardwareInterface::jOverloadType(:HardwareInterface))
        return true
end


function difference(this::WindowsHardware, hardwareInterface::jOverloadType(:HardwareInterface))
        return AllBinary.getInstance(StdUtil).NULL_TABLE
end

