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
# package org.allbinary.game.midlet

mutable struct LicenseLoadingType <: JObject
    LicenseLoadingType() = new()
end


function initFieldsLicenseLoadingType(this::LicenseLoadingType)
    nothing
end


function initLicenseLoadingType(this::LicenseLoadingType, name)
        initFieldsLicenseLoadingType(this)
        nothing
        nothing
end

function newLicenseLoadingType(name)
    initializeJavaClass(LicenseLoadingType)
    this = LicenseLoadingType()
    initLicenseLoadingType(this, name)
    this
end

