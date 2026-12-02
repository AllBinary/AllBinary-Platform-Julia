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
# package org.allbinary.game.input
# java-import org.allbinary.game.configuration.persistance.GamePersistanceStrings
# java-import org.allbinary.game.input.mapping.PersistentInputMapping
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

# extends PersistentInputMapping: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct J2MEGameInputMapping <: JObject
    J2MEGameInputMapping() = new()
end


function initFieldsJ2MEGameInputMapping(this::J2MEGameInputMapping)
    nothing
end


function initJ2MEGameInputMapping(this::J2MEGameInputMapping)
        jInitBase(:PersistentInputMapping, this, AllBinary.getInstance(GamePersistanceStrings).SAVED_INPUT_CONFIGURATION_RECORD_ID)
        nothing
end

function newJ2MEGameInputMapping()
    initializeJavaClass(J2MEGameInputMapping)
    this = J2MEGameInputMapping()
    initJ2MEGameInputMapping(this)
    this
end


function init(this::J2MEGameInputMapping, abeClientInformation::jOverloadType(:AbeClientInformationInterface))
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.INIT)
        AllBinary.init(AllBinary.getInstance(J2MEKeyFactory))
        jSuperInvoke(AllBinary.init, PersistentInputMapping, this, abeClientInformation)
        if AllBinary.getTotalMapped(this) == (0 % Int32) || AllBinary.isDefaultNew(this)
            AllBinary.addMapping(AllBinary.getInputMapping(this), AllBinary.getDefault(this))
            AllBinary.save(this, abeClientInformation)
        end
        nothing
end


function isDelete(this::J2MEGameInputMapping, input::jOverloadType(:Input))
        if input === AllBinary.getInstance(GameKeyFactory).GAME_D
            return true
        else
            return false
        end
end


function isSystemInput(this::J2MEGameInputMapping, input::jOverloadType(:Input))
        return false
end

