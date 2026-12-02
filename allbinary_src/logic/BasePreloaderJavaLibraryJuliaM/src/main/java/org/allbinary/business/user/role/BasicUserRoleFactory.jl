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
# package org.allbinary.business.user.role

mutable struct BasicUserRoleFactory <: JObject
    INACTIVITYTIMEOUT::Int64
    CUSTOMERTIMEOUT::Int64
    CUSTOMERMAXSESSIONTIME::Int64
    MAXSESSIONTIME::Int64
    INSTALLER::Any
    ADMINISTRATOR::Any
    CUSTOMER::Any
    SUBSCRIBERCUSTOMER::Any
    WHOLESALECUSTOMER::Any
    STOREMANAGER::Any
    PRODUCTMANAGER::Any
    CUSTOMERMANAGER::Any
    PAYMENTMANAGER::Any
    ORDERMANAGER::Any
    WEBMANAGER::Any
    REVIEWER::Any
    SHIPPING::Any
    ADJUSTER::Any
    WORKFLOWEDITOR::Any
    WIZARD::Any
    VIEWEDITOR::Any
    BasicUserRoleFactory() = new(Int64(0), Int64(0), Int64(0), Int64(0), nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const BasicUserRoleFactory_instanceValue = Ref{Any}(nothing)
const BasicUserRoleFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{BasicUserRoleFactory})
    if !BasicUserRoleFactory_instanceSet[]
        BasicUserRoleFactory_instanceSet[] = true
        BasicUserRoleFactory_instanceValue[] = AllBinary.newBasicUserRoleFactory()
    end
    BasicUserRoleFactory_instanceValue[]
end
function staticSet_instance(::Type{BasicUserRoleFactory}, value)
    BasicUserRoleFactory_instanceSet[] = true
    BasicUserRoleFactory_instanceValue[] = value
end

function initFieldsBasicUserRoleFactory(this::BasicUserRoleFactory)
    this.INACTIVITYTIMEOUT = Int64(360000000)
    this.CUSTOMERTIMEOUT = Int64(360000000)
    this.CUSTOMERMAXSESSIONTIME = Int64(360000000)
    this.MAXSESSIONTIME = Int64(360000000)
    this.INSTALLER = AllBinary.newBasicUserRole("Installer", (16 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.ADMINISTRATOR = AllBinary.newBasicUserRole("Administrator", (0 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.CUSTOMER = AllBinary.newBasicUserRole("CustomerUser", "Customer User", (1 % Int32), this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME)
    this.SUBSCRIBERCUSTOMER = AllBinary.newBasicUserRole("SubscriberUser", "Subscriber User", (2 % Int32), this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME)
    this.WHOLESALECUSTOMER = AllBinary.newBasicUserRole("WholesaleUser", "Wholesale User", (3 % Int32), this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME)
    this.STOREMANAGER = AllBinary.newBasicUserRole("StoreManager", "Store Manager", (4 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.PRODUCTMANAGER = AllBinary.newBasicUserRole("ProductManager", "Product Manager", (5 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.CUSTOMERMANAGER = AllBinary.newBasicUserRole("UserManager", "User Manager", (6 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.PAYMENTMANAGER = AllBinary.newBasicUserRole("PaymentManager", "Payment Manager", (7 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.ORDERMANAGER = AllBinary.newBasicUserRole("OrderManager", "Order Manager", (8 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.WEBMANAGER = AllBinary.newBasicUserRole("WebManager", "Web Manager", (9 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.REVIEWER = AllBinary.newBasicUserRole("Reviewer", (10 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.SHIPPING = AllBinary.newBasicUserRole("Shipping", (11 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.ADJUSTER = AllBinary.newBasicUserRole("Adjuster", (12 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.WORKFLOWEDITOR = AllBinary.newBasicUserRole("WorkFlowEditor", "WorkFlow Editor", (13 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.WIZARD = AllBinary.newBasicUserRole("WizardUser", "Wizard User", (14 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    this.VIEWEDITOR = AllBinary.newBasicUserRole("ViewEditor", "View Editor", (15 % Int32), this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT)
    nothing
end

function initBasicUserRoleFactory(this::BasicUserRoleFactory)
    initFieldsBasicUserRoleFactory(this)
end

function newBasicUserRoleFactory()
    this = BasicUserRoleFactory()
    initBasicUserRoleFactory(this)
    this
end


function getInstance(::Type{BasicUserRoleFactory})
        return staticGet_instance(BasicUserRoleFactory)
end

