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
# java-import org.allbinary.input.motion.button.BasicTouchInputFactory
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.input.motion.gesture.TrackballMotionGestureFactory
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

# extends PersistentInputMapping: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PCGameInputMapping <: JObject
    PCGameInputMapping() = new()
end


function initFieldsPCGameInputMapping(this::PCGameInputMapping)
    nothing
end


function initPCGameInputMapping(this::PCGameInputMapping)
        jInitBase(:PersistentInputMapping, this, AllBinary.getInstance(GamePersistanceStrings).SAVED_INPUT_CONFIGURATION_RECORD_ID)
        nothing
end

function newPCGameInputMapping()
    initializeJavaClass(PCGameInputMapping)
    this = PCGameInputMapping()
    initPCGameInputMapping(this)
    this
end


function init(this::PCGameInputMapping, abeClientInformation::jOverloadType(:AbeClientInformationInterface))
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.INIT)
        AllBinary.getInstance(PCKeyFactory)
        AllBinary.getInstance(TouchMotionGestureFactory)
        AllBinary.getInstance(TrackballMotionGestureFactory)
        AllBinary.getInstance(BasicTouchInputFactory)
        jSuperInvoke(AllBinary.init, PersistentInputMapping, this, abeClientInformation)
        if AllBinary.getTotalMapped(this) == (0 % Int32) || AllBinary.isDefaultNew(this)
            AllBinary.addMapping(AllBinary.getInputMapping(this), AllBinary.getDefault(this))
            AllBinary.save(this, abeClientInformation)
        end
        nothing
end


function isDelete(this::PCGameInputMapping, input::jOverloadType(:Input))
        if input === AllBinary.getInstance(PCKeyFactory).DEL
            return true
        else
            return false
        end
end


function isSystemInput(this::PCGameInputMapping, input::jOverloadType(:Input))
        return false
end

