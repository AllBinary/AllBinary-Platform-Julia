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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.canvas.Processor
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.form.item.ABCustomItem
# java-interfaces ScrollCurrentSelectionForm UpdateMyFontInterface

# extends ScrollSelectionForm: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ScrollCurrentSelectionForm <: JObject
    moveForSmallScreen::Bool
    updateMyFontProcessor::Any
    myFontProcessor::Any
    processor::Any
    preItemIndexDx::Any
    dx::Int32
    dy::Int32
    maxWidth::Int32
    ScrollCurrentSelectionForm() = new(false, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0))
end


function initFieldsScrollCurrentSelectionForm(this::ScrollCurrentSelectionForm)
    
    this.updateMyFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.myFontProcessor = this.updateMyFontProcessor
    this.processor = AllBinary.getInstance(Processor)
    this.preItemIndexDx = AllBinary.getInstance(ItemIndexDx)
    
    
    this.maxWidth = (0 % Int32)
    nothing
end


function initScrollCurrentSelectionForm(this::ScrollCurrentSelectionForm, title, items, formPaintableFactory::jOverloadType(:ItemPaintableFactory), border, adjustedExtraBorder, moveForSmallScreen, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:ScrollSelectionForm, this, title, items, formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor)
        initFieldsScrollCurrentSelectionForm(this)
        this.moveForSmallScreen = moveForSmallScreen
        nothing
end

function newScrollCurrentSelectionForm(title, items, formPaintableFactory::jOverloadType(:ItemPaintableFactory), border, adjustedExtraBorder, moveForSmallScreen, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(ScrollCurrentSelectionForm)
    this = ScrollCurrentSelectionForm()
    initScrollCurrentSelectionForm(this, title, items, formPaintableFactory, border, adjustedExtraBorder, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor)
    this
end


function init(this::ScrollCurrentSelectionForm, rectangle::jOverloadType(:Rectangle), formType::jOverloadType(:FormType))
        jSuperInvoke(AllBinary.init, ScrollSelectionForm, this, rectangle, formType)
        local formTypeFactory = AllBinary.getInstance(FormTypeFactory)
        if formType === formTypeFactory.TEMP_HORIZONTAL_FORM
            this.processor = AllBinary.newTempHorizontalFormProcessor(this)
            this.preItemIndexDx = AllBinary.newTempHorizontalItemIndexDx(this)
        elseif formType === formTypeFactory.HORIZONTAL_FORM
            this.processor = AllBinary.newHorizontalFormProcessor(this)
            this.preItemIndexDx = AllBinary.newHorizontalItemIndexDx(this)
        elseif formType === formTypeFactory.VERTICAL_CENTER_FORM
            this.processor = AllBinary.newVerticalFormProcessor(this)
            this.preItemIndexDx = AllBinary.newVerticalItemIndexDx(this)
        elseif formType === formTypeFactory.NULL_FORM_TYPE
            nothing
        else
            AllBinary.putF(this.logUtil, formTypeFactory.UNK, this, this.commonStrings.INIT)
        end
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function updateMeasurement(this::ScrollCurrentSelectionForm, graphics::jOverloadType(:Graphics))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function processTempHorizontalForm(this::ScrollCurrentSelectionForm)
        this.dx = jAdd(this.x - (30 % Int32), (AllBinary.getWidth(this.rectangle) >> (1 % Int32)))
        this.dy = this.y
        nothing
end


function processHorizontalForm(this::ScrollCurrentSelectionForm)
        local size::Int32 = AllBinary.size(this)
        local totalWidth::Int32 = (0 % Int32)
        local item = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            item = AllBinary.get(this, index)
            totalWidth += jAdd(AllBinary.getMinimumWidth(item), this.border)
            finally
                index += Int32(1)
            end
            end
        end
        this.dx = jAdd(this.x, (AllBinary.getWidth(this.rectangle) >> (1 % Int32))) - (totalWidth >> (1 % Int32))
        this.dy = jAdd(this.y, (AllBinary.getHeight(this.rectangle) >> (1 % Int32)))
        if this.moveForSmallScreen
            local maxTitleHeight::Int32 = (175 % Int32)
            if this.dy < maxTitleHeight
                this.dy = maxTitleHeight
            end
        end
        nothing
end


function processVerticalForm(this::ScrollCurrentSelectionForm)
        local totalHeight::Int32 = (0 % Int32)
        local size::Int32 = AllBinary.size(this)
        local item2 = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            item2 = AllBinary.get(this, index)
            if this.maxWidth < AllBinary.getMinimumWidth(item2)
                this.maxWidth = AllBinary.getMinimumWidth(item2)
            end
            totalHeight += jAdd(AllBinary.getMinimumHeight(item2), this.border)
            finally
                index += Int32(1)
            end
            end
        end
        this.dx = (jDivide((AllBinary.getWidth(this.rectangle) - this.maxWidth), (2 % Int32)))
        if AllBinary.size(this) > (0 % Int32)
            this.dy = jAdd(this.y, (jDivide((AllBinary.getHeight(this.rectangle) - totalHeight), (2 % Int32))))
            if this.moveForSmallScreen
                local maxTitleHeight::Int32 = (175 % Int32)
                if this.dy < maxTitleHeight
                    this.dy = maxTitleHeight
                end
            end
        else
            this.dy = this.y
        end
        nothing
end


function getXTempHorizontalForm(this::ScrollCurrentSelectionForm, index, item::jOverloadType(:ABCustomItem), dx, dy)
        return AllBinary.getDiffX(this, item)
end


function getXHorizontalForm(this::ScrollCurrentSelectionForm, index, item::jOverloadType(:ABCustomItem), dx, dy)
        return (0 % Int32)
end


function getXVerticalForm(this::ScrollCurrentSelectionForm, index, item::jOverloadType(:ABCustomItem), dx, dy)
        return jAdd(AllBinary.getDiffX(this, item), this.halfBorder)
end


function getDiffX(this::ScrollCurrentSelectionForm, item::jOverloadType(:ABCustomItem))
        return ((this.maxWidth - AllBinary.getMinimumWidth(item)) >> (1 % Int32))
end


function getDx(this::ScrollCurrentSelectionForm)
        return this.dx
end


function getDy(this::ScrollCurrentSelectionForm)
        return this.dy
end


function paint(this::ScrollCurrentSelectionForm, graphics::jOverloadType(:Graphics))
        try
            AllBinary.process(this.processor)
            local delta::Int32 = (0 % Int32)
            local deltaX::Int32 = AllBinary.getDx(this)
            local deltaY::Int32 = AllBinary.getDy(this)
            local size::Int32 = AllBinary.size(this)
            local formTypeFactory = AllBinary.getInstance(FormTypeFactory)
            local item = nothing
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                item = AllBinary.get(this, index)
                local diffX::Int32 = AllBinary.getDx(this.preItemIndexDx, index, item, this.dx, this.dy)
                if index == AllBinary.getSelectedIndex(this)
                    delta = AllBinary.paintItem(this, graphics, index, item, deltaX + diffX, deltaY)
                    AllBinary.paint(this.paintable, graphics, index, deltaX + diffX, deltaY)
                else
                    delta = AllBinary.paintUnselectedItem(this, graphics, index, item, deltaX + diffX, deltaY)
                    AllBinary.paint(this.paintable, graphics, index, deltaX + diffX, deltaY)
                end
                if this.formType == formTypeFactory.TEMP_HORIZONTAL_FORM
                    nothing
                elseif this.formType == formTypeFactory.HORIZONTAL_FORM
                    deltaX = delta
                elseif this.formType == formTypeFactory.VERTICAL_CENTER_FORM
                    deltaY = delta
                else
                    throw(jNewException("Exception", formTypeFactory.UNK))
                end
                finally
                    index += Int32(1)
                end
                end
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT, e)
        end
        nothing
end

