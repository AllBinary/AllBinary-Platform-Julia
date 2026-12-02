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
# package org.allbinary.logic.system.security.licensing
# java-import org.allbinary.TsUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.system.hardware.HardwareInterface
# java-import org.allbinary.logic.system.hardware.SystemHardwareFactory
# java-import org.allbinary.logic.system.os.GenericOperatingSystem
# java-import org.allbinary.logic.system.os.NoOperatingSystem
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListUtil
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.util.ABHashtable
# java-interfaces ClientInformation AbeClientInformationInterface

# This is the information sent to the license server
mutable struct ClientInformation <: JObject
    operatingSystemInterface::Any
    tsUtil::Any
    name::Any
    shortName::Any
    version::Any
    specialName::Any
    hardSale::Bool
    licenseId::Any
    licenseServers::Any
    ClientInformation() = new(nothing, nothing, nothing, nothing, nothing, nothing, false, nothing, nothing)
end


function initFieldsClientInformation(this::ClientInformation)
    this.operatingSystemInterface = staticGet_NO_OPERATING_SYSTEM(NoOperatingSystem)
    this.tsUtil = AllBinary.getInstance(TsUtil)
    
    
    
    
    this.hardSale = true
    this.licenseId = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.licenseServers = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
    nothing
end


function initClientInformation(this::ClientInformation, name, version, specialName, shortName)
        initFieldsClientInformation(this)
        this.name = name
        this.version = version
        this.specialName = specialName
        this.shortName = AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), shortName), AllBinary.getInstance(CommonSeps).UNDERSCORE), version))
        AllBinary.init(this)
        nothing
end

function newClientInformation(name, version, specialName, shortName)
    initializeJavaClass(ClientInformation)
    this = ClientInformation()
    initClientInformation(this, name, version, specialName, shortName)
    this
end


function init(this::ClientInformation)
        nothing
        nothing
end


function getOperatingSystemInterface(this::ClientInformation)
        return this.operatingSystemInterface
end


function getName(this::ClientInformation)
        return this.name
end


function getSpecialName(this::ClientInformation)
        return this.specialName
end


function getVersion(this::ClientInformation)
        return this.version
end


function getLicenseId(this::ClientInformation)
        return this.licenseId
end


function getLicenseServers(this::ClientInformation)
        return this.licenseServers
end


function getLicenseServer(this::ClientInformation, index)
        return (this.licenseServers.objectArray[index + 1])
end


function getNumberOfLicenseServers(this::ClientInformation)
        return AllBinary.size(this.licenseServers)
end


function toHashtable(this::ClientInformation)
        local abeClientInformationData = AllBinary.getInstance(AbeClientInformationData)
        local genericOperatingSystem = AllBinary.getOperatingSystemInterface(this)
        local clientInfoHashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
        AllBinary.put(clientInfoHashtable, abeClientInformationData.NAME, this.name)
        AllBinary.put(clientInfoHashtable, abeClientInformationData.VERSION, this.version)
        AllBinary.put(clientInfoHashtable, abeClientInformationData.SPECIALNAME, this.specialName)
        AllBinary.put(clientInfoHashtable, abeClientInformationData.LICENSEID, AllBinary.getLicenseId(this))
        AllBinary.put(clientInfoHashtable, abeClientInformationData.OSNAME, AllBinary.getName(genericOperatingSystem))
        AllBinary.put(clientInfoHashtable, abeClientInformationData.OSARCH, AllBinary.getArch(genericOperatingSystem))
        AllBinary.put(clientInfoHashtable, abeClientInformationData.OSVERSION, AllBinary.getVersion(genericOperatingSystem))
        AllBinary.put(clientInfoHashtable, abeClientInformationData.OS, AllBinary.toString(genericOperatingSystem))
        local hardwareInterface = AllBinary.getInstance(AllBinary.getInstance(SystemHardwareFactory), genericOperatingSystem)
        local hardwareString = AllBinary.toString(hardwareInterface)
        AllBinary.put(clientInfoHashtable, abeClientInformationData.HARDWARE, hardwareString)
        return clientInfoHashtable
end


function isSameId(this::ClientInformation, alicenseId)
        if AllBinary.compareTo(this.tsUtil, AllBinary.getLicenseId(this), alicenseId) == (0 % Int32)
            return true
        else
            return false
        end
end


function isLargerOrDifferentServerList(this::ClientInformation, list::jOverloadType(:BasicArrayList))
        local size::Int32 = AllBinary.size(list) - (1 % Int32)
        local currentSize::Int32 = AllBinary.size(this.licenseServers) - (1 % Int32)
        if size > currentSize
            return true
        end
        let
            local index::Int32 = size
            while index >= (0 % Int32)
            try
            local newServerName = (list.objectArray[index + 1])
            let
                local index2::Int32 = currentSize
                while index2 >= (0 % Int32)
                try
                local nextOldServerName = (this.licenseServers.objectArray[index + 1])
                if AllBinary.compareTo(this.tsUtil, newServerName, nextOldServerName) != (0 % Int32)
                    return true
                end
                finally
                    index2 -= Int32(1)
                end
                end
            end
            finally
                index -= Int32(1)
            end
            end
        end
        return false
end


function setHardSale(this::ClientInformation, hardSale)
        this.hardSale = hardSale
        nothing
end


function isHardSale(this::ClientInformation)
        return this.hardSale
end


function setOperatingSystemInterface(this::ClientInformation, operatingSystemInterface::jOverloadType(:GenericOperatingSystem))
        this.operatingSystemInterface = operatingSystemInterface
        nothing
end


function setLicenseId(this::ClientInformation, licenseId)
        this.licenseId = licenseId
        nothing
end


function setLicenseServers(this::ClientInformation, licenseServers::jOverloadType(:BasicArrayList))
        this.licenseServers = licenseServers
        nothing
end


function toShortString(this::ClientInformation)
        return this.shortName
end

