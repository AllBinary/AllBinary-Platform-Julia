# Generated Code Do Not Modify
# package org.allbinary.animation
# java-import org.allbinary.math.AngleFactory
# java-import org.allbinary.math.AngleInfo
# java-import org.allbinary.util.CircularIndexUtil

# extends RotationAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NullRotationAnimation <: JObject
    NullRotationAnimation() = new()
end


function initFieldsNullRotationAnimation(this::NullRotationAnimation)
    nothing
end


function createTotalAngle(::Type{NullRotationAnimation}, angleInfo::jOverloadType(:AngleInfo), totalAngle, animationBehavior::jOverloadType(:AnimationBehavior))
        return AllBinary.newNullRotationAnimation(angleInfo, AllBinary.createInstance(CircularIndexUtil, jDivide(totalAngle, AllBinary.getAngleIncrement(AllBinary.getAngleIncrementInfo(angleInfo)))), animationBehavior)
end


function createQuarter(::Type{NullRotationAnimation}, animationBehavior::jOverloadType(:AnimationBehavior))
        return AllBinary.newNullRotationAnimation(AllBinary.getInstance(AngleInfo, AllBinary.getInstance(AngleFactory).QUARTER_TOTAL_ANGLE), AllBinary.createInstance(CircularIndexUtil, (4 % Int32)), animationBehavior)
end


function initNullRotationAnimation(this::NullRotationAnimation, angleInfo::jOverloadType(:AngleInfo), circularIndexUtil::jOverloadType(:CircularIndexUtil), animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:RotationAnimation, this, angleInfo, circularIndexUtil, animationBehavior)
        nothing
end

function newNullRotationAnimation(angleInfo::jOverloadType(:AngleInfo), circularIndexUtil::jOverloadType(:CircularIndexUtil), animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(NullRotationAnimation)
    this = NullRotationAnimation()
    initNullRotationAnimation(this, angleInfo, circularIndexUtil, animationBehavior)
    this
end


function getAnimationSize(this::NullRotationAnimation)
        return (0 % Int32)
end

