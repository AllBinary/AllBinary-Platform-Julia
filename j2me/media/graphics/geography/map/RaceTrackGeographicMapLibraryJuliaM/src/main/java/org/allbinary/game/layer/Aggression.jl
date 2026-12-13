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
# package org.allbinary.game.layer
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory

mutable struct Aggression <: JObject
    ram_pAggression::Any
    projectile_pAggression::Any
    drops_pAggression::Any
    Aggression() = new(nothing, nothing, nothing)
end


function initFieldsAggression(this::Aggression)
    this.ram_pAggression = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (0 % Int32))
    this.projectile_pAggression = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (0 % Int32))
    this.drops_pAggression = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (0 % Int32))
    nothing
end


function initAggression(this::Aggression, ram::jOverloadType(:Integer), projectile::jOverloadType(:Integer), drops::jOverloadType(:Integer))
        initFieldsAggression(this)
        AllBinary.setRam(this, ram)
        AllBinary.setProjectile(this, projectile)
        AllBinary.setDrops(this, drops)
        nothing
end

function newAggression(ram::jOverloadType(:Integer), projectile::jOverloadType(:Integer), drops::jOverloadType(:Integer))
    initializeJavaClass(Aggression)
    this = Aggression()
    initAggression(this, ram, projectile, drops)
    this
end


function getRam(this::Aggression)
        return this.ram_pAggression
end


function setRam(this::Aggression, ram::jOverloadType(:Integer))
        this.ram_pAggression = ram
        nothing
end


function getProjectile(this::Aggression)
        return this.projectile_pAggression
end


function setProjectile(this::Aggression, projectile::jOverloadType(:Integer))
        this.projectile_pAggression = projectile
        nothing
end


function getDrops(this::Aggression)
        return this.drops_pAggression
end


function setDrops(this::Aggression, drops::jOverloadType(:Integer))
        this.drops_pAggression = drops
        nothing
end

