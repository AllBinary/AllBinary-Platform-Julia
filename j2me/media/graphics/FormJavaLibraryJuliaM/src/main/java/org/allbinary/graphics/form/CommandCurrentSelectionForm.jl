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
# package org.allbinary.graphics.form
# java-import javax.microedition.lcdui.Command
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.animation.vector.RectangleAdjustedAnimation
# java-import org.allbinary.animation.vector.RectangleFilledAdjustedAnimation
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.form.item.CommandTextItem
# java-import org.allbinary.graphics.form.item.ABCustomItem
# java-interfaces CommandCurrentSelectionForm UpdateMyFontInterface

# extends ScrollCurrentSelectionForm: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CommandCurrentSelectionForm <: JObject
    selectedAnimationArray::Any
    unSelectedAnimationArray::Any
    CommandCurrentSelectionForm() = new(nothing, nothing)
end


function initFieldsCommandCurrentSelectionForm(this::CommandCurrentSelectionForm)
    this.selectedAnimationArray = jNewArray(Any, (16 % Int32), nothing)
    this.unSelectedAnimationArray = jNewArray(Any, (16 % Int32), nothing)
    nothing
end


function initCommandCurrentSelectionForm(this::CommandCurrentSelectionForm, title, items, border, moveForSmallScreen, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:ScrollCurrentSelectionForm, this, title, items, AllBinary.getInstance(ItemPaintableFactory), border, -(3 % Int32), moveForSmallScreen, backgroundBasicColor, foregroundBasicColor)
        initFieldsCommandCurrentSelectionForm(this)
        AllBinary.initAnimations(this)
        AllBinary.addAll(this, items)
        nothing
end

function newCommandCurrentSelectionForm(title, items, border, moveForSmallScreen, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(CommandCurrentSelectionForm)
    this = CommandCurrentSelectionForm()
    initCommandCurrentSelectionForm(this, title, items, border, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor)
    this
end


function updateMeasurement(this::CommandCurrentSelectionForm, graphics::jOverloadType(:Graphics))
        AllBinary.updateAll(this, graphics, AllBinary.getAllitems(this))
        jSuperInvoke(AllBinary.updateMeasurement, ScrollCurrentSelectionForm, this, graphics)
        nothing
end


function initAnimations(this::CommandCurrentSelectionForm)
        local nullAnimation = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
        let
            local index::Int32 = jArrayLength(this.selectedAnimationArray)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            this.selectedAnimationArray[index + 1] = nullAnimation
            finally
            end
            end
        end
        let
            index = jArrayLength(this.unSelectedAnimationArray)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            this.unSelectedAnimationArray[index + 1] = nullAnimation
            finally
            end
            end
        end
        nothing
end


function addAll(this::CommandCurrentSelectionForm, items)
        let
            local index::Int32 = jArrayLength(items)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.addAt(this, index, items[index + 1])
            finally
            end
            end
        end
        nothing
end


function addAt(this::CommandCurrentSelectionForm, index, item::jOverloadType(:ABCustomItem))
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        local buttonColor = basicColorFactory.TRANSPARENT_GREY
        local selectedButtonColor = basicColorFactory.TRANSPARENT_RED
        local width::Int32 = AllBinary.getMinimumWidth(item)
        local height::Int32 = AllBinary.getMinimumHeight(item)
        local adjustedBorder::Int32 = (3 % Int32)
        local offset::Int32 = -(jAdd(this.halfBorder, adjustedBorder))
        local rectWidth::Int32 = jAdd(width, this.border) - adjustedBorder
        local rectHeight::Int32 = jAdd(height, this.border) - adjustedBorder
        if AllBinary.isJ2ME(J2MEUtil) || AllBinary.isHTML(J2MEUtil)
            this.selectedAnimationArray[index + 1] = AllBinary.newRectangleAdjustedAnimation(rectWidth, rectHeight, offset, offset, selectedButtonColor)
        else
            this.selectedAnimationArray[index + 1] = AllBinary.newRectangleFilledAdjustedAnimation(rectWidth, rectHeight, offset, offset, selectedButtonColor)
        end
        adjustedBorder = (4 % Int32)
        if AllBinary.isJ2ME(J2MEUtil) || AllBinary.isHTML(J2MEUtil)
            this.unSelectedAnimationArray[index + 1] = AllBinary.newRectangleAdjustedAnimation(rectWidth, rectHeight, offset, offset, buttonColor)
        else
            this.unSelectedAnimationArray[index + 1] = AllBinary.newRectangleFilledAdjustedAnimation(rectWidth, rectHeight, offset, offset, buttonColor)
        end
        nothing
end


function updateAll(this::CommandCurrentSelectionForm, graphics::jOverloadType(:Graphics), items)
        let
            local index::Int32 = jArrayLength(items)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.preMeasurement(items[index + 1], graphics)
            AllBinary.updateAt(this, index, items[index + 1])
            finally
            end
            end
        end
        nothing
end


function updateAt(this::CommandCurrentSelectionForm, index, item::jOverloadType(:ABCustomItem))
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        local buttonColor = basicColorFactory.TRANSPARENT_GREY
        local selectedButtonColor = basicColorFactory.TRANSPARENT_RED
        local width::Int32 = AllBinary.getMinimumWidth(item)
        local height::Int32 = AllBinary.getMinimumHeight(item)
        local adjustedBorder::Int32 = (3 % Int32)
        local offset::Int32 = -(jAdd(this.halfBorder, adjustedBorder))
        local rectWidth::Int32 = jAdd(width, this.border) - adjustedBorder
        local rectHeight::Int32 = jAdd(height, this.border) - adjustedBorder
        if AllBinary.isJ2ME(J2MEUtil) || AllBinary.isHTML(J2MEUtil)
            rectangleAdjustedAnimation = (this.selectedAnimationArray[index + 1])
            AllBinary.setWidth(rectangleAdjustedAnimation, rectWidth)
            AllBinary.setHeight(rectangleAdjustedAnimation, rectHeight)
            AllBinary.setOffsetX(rectangleAdjustedAnimation, offset)
            AllBinary.setOffsetY(rectangleAdjustedAnimation, offset)
            AllBinary.setBasicColorP(rectangleAdjustedAnimation, selectedButtonColor)
        else
            local rectangleAdjustedAnimation = (this.selectedAnimationArray[index + 1])
            AllBinary.setWidth(rectangleAdjustedAnimation, rectWidth)
            AllBinary.setHeight(rectangleAdjustedAnimation, rectHeight)
            AllBinary.setOffsetX(rectangleAdjustedAnimation, offset)
            AllBinary.setOffsetY(rectangleAdjustedAnimation, offset)
            AllBinary.setBasicColorP(rectangleAdjustedAnimation, selectedButtonColor)
        end
        adjustedBorder = (4 % Int32)
        if AllBinary.isJ2ME(J2MEUtil) || AllBinary.isHTML(J2MEUtil)
            rectangleAdjustedAnimation = (this.unSelectedAnimationArray[index + 1])
            AllBinary.setWidth(rectangleAdjustedAnimation, rectWidth)
            AllBinary.setHeight(rectangleAdjustedAnimation, rectHeight)
            AllBinary.setOffsetX(rectangleAdjustedAnimation, offset)
            AllBinary.setOffsetY(rectangleAdjustedAnimation, offset)
            AllBinary.setBasicColorP(rectangleAdjustedAnimation, buttonColor)
        else
            rectangleAdjustedAnimation = (this.unSelectedAnimationArray[index + 1])
            AllBinary.setWidth(rectangleAdjustedAnimation, rectWidth)
            AllBinary.setHeight(rectangleAdjustedAnimation, rectHeight)
            AllBinary.setOffsetX(rectangleAdjustedAnimation, offset)
            AllBinary.setOffsetY(rectangleAdjustedAnimation, offset)
            AllBinary.setBasicColorP(rectangleAdjustedAnimation, buttonColor)
        end
        nothing
end


function getSelectedCommand(this::CommandCurrentSelectionForm)
        local index::Int32 = jSuperInvoke(AllBinary.getSelectedIndex, ScrollCurrentSelectionForm, this)
        local commandTextItem = (AllBinary.get(this, index))
        return AllBinary.getCommand(commandTextItem)
end


function append(this::CommandCurrentSelectionForm, item::jOverloadType(:ABCustomItem))
        local result::Int32 = jSuperInvoke(AllBinary.append, ScrollCurrentSelectionForm, this, item)
        AllBinary.addAt(this, result, item)
        return result
end


function delete(this::CommandCurrentSelectionForm, itemNum)
        jSuperInvoke(AllBinary.delete, ScrollCurrentSelectionForm, this, itemNum)
        nothing
end


function deleteAll(this::CommandCurrentSelectionForm)
        AllBinary.initAnimations(this)
        jSuperInvoke(AllBinary.deleteAll, ScrollCurrentSelectionForm, this)
        nothing
end


function insert(this::CommandCurrentSelectionForm, itemNum, item::jOverloadType(:ABCustomItem))
        jSuperInvoke(AllBinary.insert, ScrollCurrentSelectionForm, this, itemNum, item)
        nothing
end


function set(this::CommandCurrentSelectionForm, itemNum, item::jOverloadType(:ABCustomItem))
        jSuperInvoke(AllBinary.set, ScrollCurrentSelectionForm, this, itemNum, item)
        nothing
end


function paint(this::CommandCurrentSelectionForm, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        jSuperInvoke(AllBinary.paint, ScrollCurrentSelectionForm, this, graphics)
        nothing
end


function paintItem(this::CommandCurrentSelectionForm, graphics::jOverloadType(:Graphics), index, item::jOverloadType(:ABCustomItem), x, y)
        AllBinary.paintXY(this.selectedAnimationArray[index + 1], graphics, x, y)
        return jSuperInvoke(AllBinary.paintItem, ScrollCurrentSelectionForm, this, graphics, index, item, x, y)
end


function paintUnselectedItem(this::CommandCurrentSelectionForm, graphics::jOverloadType(:Graphics), index, item::jOverloadType(:ABCustomItem), x, y)
        AllBinary.paintXY(this.unSelectedAnimationArray[index + 1], graphics, x, y)
        return jSuperInvoke(AllBinary.paintUnselectedItem, ScrollCurrentSelectionForm, this, graphics, index, item, x, y)
end

