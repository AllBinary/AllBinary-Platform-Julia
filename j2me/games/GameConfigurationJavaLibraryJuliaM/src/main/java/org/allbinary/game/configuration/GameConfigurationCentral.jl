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
# package org.allbinary.game.configuration
# java-import org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton
# java-import org.allbinary.game.configuration.persistance.KeyValuePersistance
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList

mutable struct GameConfigurationCentral <: JObject
    logUtil::Any
    SCALE::Any
    ORIENTATION::Any
    SENSOR_UPDATE_RATE::Any
    VIBRATION::Any
    CHALLENGE_LEVEL::Any
    COLLIDE_DAMAGE::Any
    DURABILITY_CHALLENGE_LEVEL::Any
    SPEED_CHALLENGE_LEVEL::Any
    ATTACK_CHALLENGE_LEVEL::Any
    CONTROL_LEVEL::Any
    PLAYER_INPUT_WAIT::Any
    SPEED::Any
    SOUND_VOLUME::Any
    MAX_GAME_OBJECTS::Any
    MAX_LAYERS::Any
    gameControlFidelity::Int32
    GameConfigurationCentral() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0))
end

const GameConfigurationCentral_SINGLETONValue = Ref{Any}(nothing)
const GameConfigurationCentral_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{GameConfigurationCentral})
    if !GameConfigurationCentral_SINGLETONSet[]
        GameConfigurationCentral_SINGLETONSet[] = true
        GameConfigurationCentral_SINGLETONValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    GameConfigurationCentral_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{GameConfigurationCentral}, value)
    GameConfigurationCentral_SINGLETONSet[] = true
    GameConfigurationCentral_SINGLETONValue[] = value
end

function initFieldsGameConfigurationCentral(this::GameConfigurationCentral)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.gameControlFidelity = (36 % Int32)
    nothing
end


function getInstance(::Type{GameConfigurationCentral})
        if staticGet_SINGLETON(GameConfigurationCentral) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_SINGLETON(GameConfigurationCentral, AllBinary.newGameConfigurationCentral())
        end
        return (staticGet_SINGLETON(GameConfigurationCentral))
end


function initGameConfigurationCentral(this::GameConfigurationCentral)
        initFieldsGameConfigurationCentral(this)
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        this.SCALE = AllBinary.newGameConfiguration("Scale", AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (3 % Int32)))
        this.ORIENTATION = AllBinary.newGameConfiguration("Orientation", AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (8 % Int32)))
        this.SENSOR_UPDATE_RATE = AllBinary.newGameConfiguration("Sensor Update Rate", AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (3 % Int32)))
        this.VIBRATION = AllBinary.newGameConfiguration("Vibration", AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (3 % Int32)))
        this.CHALLENGE_LEVEL = AllBinary.newGameConfiguration("Global Challenge Level", AllBinary.getAt(smallIntegerSingletonFactory, (3 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (1 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32)))
        this.COLLIDE_DAMAGE = AllBinary.newGameConfiguration("Collide Damage Challenge Level", AllBinary.getAt(smallIntegerSingletonFactory, (3 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (1 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32)))
        this.DURABILITY_CHALLENGE_LEVEL = AllBinary.newGameConfiguration("Enemy Durability Challenge Level", AllBinary.getAt(smallIntegerSingletonFactory, (3 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (1 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32)))
        this.SPEED_CHALLENGE_LEVEL = AllBinary.newGameConfiguration("Enemy Speed Challenge Level", AllBinary.getAt(smallIntegerSingletonFactory, (3 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (1 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32)))
        this.ATTACK_CHALLENGE_LEVEL = AllBinary.newGameConfiguration("Enemy Attack Challenge Level", AllBinary.getAt(smallIntegerSingletonFactory, (3 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (1 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32)))
        this.CONTROL_LEVEL = AllBinary.newGameConfiguration("Control Fidelity", AllBinary.getAt(smallIntegerSingletonFactory, (5 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (1 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32)))
        this.PLAYER_INPUT_WAIT = AllBinary.newGameConfiguration("Input Wait", AllBinary.getAt(smallIntegerSingletonFactory, (5 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (1 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32)))
        this.SPEED = AllBinary.newGameConfiguration("Game Speed (Device Specific)", AllBinary.getAt(smallIntegerSingletonFactory, (5 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (1 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32)))
        this.SOUND_VOLUME = AllBinary.newGameConfiguration("Sound Volume", AllBinary.getAt(smallIntegerSingletonFactory, (6 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32)))
        this.MAX_GAME_OBJECTS = AllBinary.newGameConfiguration("Max Game Objects", AllBinary.getAt(smallIntegerSingletonFactory, (20 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (1 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (50 % Int32)))
        this.MAX_LAYERS = AllBinary.newGameConfiguration("Max Layers", AllBinary.getAt(smallIntegerSingletonFactory, (20 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (1 % Int32)), AllBinary.getAt(smallIntegerSingletonFactory, (50 % Int32)))
        nothing
end

function newGameConfigurationCentral()
    initializeJavaClass(GameConfigurationCentral)
    this = GameConfigurationCentral()
    initGameConfigurationCentral(this)
    this
end


function load(this::GameConfigurationCentral, abeClientInformation::jOverloadType(:AbeClientInformationInterface))
        local commonStrings = AllBinary.getInstance(CommonStrings)
        try
            local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
            local keyValuePersistance = AllBinary.getInstance(GameConfigurationPersistanceSingleton)
            AllBinary.clear(keyValuePersistance)
            AllBinary.loadAll(keyValuePersistance, abeClientInformation)
            local list = AllBinary.getIds(keyValuePersistance)
            if AllBinary.size(list) > (0 % Int32)
                local hashtable = AllBinary.get(keyValuePersistance, (0 % Int32))
                local anyType = (AllBinary.getName(this.SCALE))
                local value = (AllBinary.get(hashtable, anyType))
                AllBinary.setValue(this.SCALE, AllBinary.getAt(smallIntegerSingletonFactory, AllBinary.intValue(jstr(value))))
            else
                AllBinary.putF(this.logUtil, "No Game Configuration To Load", this, commonStrings.LOAD)
            end
        catch e
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.LOAD, e)
        end
        nothing
end


function setGameControlFidelity(this::GameConfigurationCentral, gameControlFidelity)
        this.gameControlFidelity = gameControlFidelity
        nothing
end


function getGameControlFidelity(this::GameConfigurationCentral)
        return this.gameControlFidelity
end


function toString(this::GameConfigurationCentral)
        local stringBuffer = AllBinary.newStringMaker()
        local commonStrings = AllBinary.getInstance(CommonSeps)
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.SCALE))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.SCALE))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.ORIENTATION))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.ORIENTATION))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.SENSOR_UPDATE_RATE))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.SENSOR_UPDATE_RATE))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.VIBRATION))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.VIBRATION))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.CHALLENGE_LEVEL))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.CHALLENGE_LEVEL))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.COLLIDE_DAMAGE))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.COLLIDE_DAMAGE))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.DURABILITY_CHALLENGE_LEVEL))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.DURABILITY_CHALLENGE_LEVEL))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.SPEED_CHALLENGE_LEVEL))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.SPEED_CHALLENGE_LEVEL))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.ATTACK_CHALLENGE_LEVEL))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.ATTACK_CHALLENGE_LEVEL))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.CONTROL_LEVEL))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.CONTROL_LEVEL))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.SPEED))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.SPEED))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.MAX_GAME_OBJECTS))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.MAX_GAME_OBJECTS))))
        AllBinary.append(stringBuffer, commonStrings.COMMA_SEP)
        AllBinary.append(stringBuffer, AllBinary.getName(this.MAX_LAYERS))
        AllBinary.append(stringBuffer, commonStrings.EQUALS)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.intValue(AllBinary.getValue(this.MAX_LAYERS))))
        return AllBinary.toString(stringBuffer)
end

