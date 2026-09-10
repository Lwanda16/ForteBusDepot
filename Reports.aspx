<%@ Page Title="Reports" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="TechGurusGroup13.Reports" %>

<asp:Content ID="HeadContent" 
    ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" 
    ContentPlaceHolderID="MainContent" runat="server">

    <div class="two-col">

        <!-- REPORT 1: DAILY ROUTE SUMMARY -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    📋 Route Summary
                </span>
                <span class="badge badge-green">Live</span>
            </div>
            <div class="panel-body">
                <div class="report-row">
                    <span class="report-key">Total Routes</span>
                    <span class="report-val">
                        <asp:Label ID="lblTotalRoutes" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">Active Routes</span>
                    <span class="report-val text-green">
                        <asp:Label ID="lblActiveRoutes" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">Inactive Routes</span>
                    <span class="report-val text-amber">
                        <asp:Label ID="lblInactiveRoutes" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">
                        Routes with Bus Assigned
                    </span>
                    <span class="report-val">
                        <asp:Label ID="lblRoutesWithBus" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">
                        Routes without Bus
                    </span>
                    <span class="report-val text-red">
                        <asp:Label ID="lblRoutesNoBus" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <asp:Label ID="lblR1Export" runat="server" 
                    CssClass="success-msg" />
                <div class="form-actions" style="margin-top:12px;">
                    <asp:Button ID="btnExport1" runat="server"
                        Text="Export Report"
                        CssClass="btn btn-ghost"
                        OnClick="btnExport1_Click" />
                </div>
            </div>
        </div>

        <!-- REPORT 2: FUEL EFFICIENCY -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    ⛽ Fuel Efficiency
                </span>
                <span class="badge badge-green">Live</span>
            </div>
            <div class="panel-body">
                <div class="report-row">
                    <span class="report-key">
                        Total Fuel Records
                    </span>
                    <span class="report-val">
                        <asp:Label ID="lblFuelRecords" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">
                        Total Litres Logged
                    </span>
                    <span class="report-val">
                        <asp:Label ID="lblTotalLitres" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">
                        Total Fuel Cost (R)
                    </span>
                    <span class="report-val">
                        <asp:Label ID="lblTotalFuelCost" 
                            runat="server" Text="R0.00"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">
                        Avg Cost per Litre (R)
                    </span>
                    <span class="report-val">
                        <asp:Label ID="lblAvgCost" 
                            runat="server" Text="R0.00"/>
                    </span>
                </div>
                <asp:Label ID="lblR2Export" runat="server" 
                    CssClass="success-msg" />
                <div class="form-actions" style="margin-top:12px;">
                    <asp:Button ID="btnExport2" runat="server"
                        Text="Export Report"
                        CssClass="btn btn-ghost"
                        OnClick="btnExport2_Click" />
                </div>
            </div>
        </div>

        <!-- REPORT 3: DRIVER PERFORMANCE -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    👤 Driver Report
                </span>
                <span class="badge badge-green">Live</span>
            </div>
            <div class="panel-body">
                <div class="report-row">
                    <span class="report-key">
                        Total Drivers
                    </span>
                    <span class="report-val">
                        <asp:Label ID="lblTotalDrivers" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">On Duty</span>
                    <span class="report-val text-green">
                        <asp:Label ID="lblOnDuty" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">Off Duty</span>
                    <span class="report-val text-amber">
                        <asp:Label ID="lblOffDuty" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">On Leave</span>
                    <span class="report-val text-amber">
                        <asp:Label ID="lblOnLeave" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">
                        Total Shifts Assigned
                    </span>
                    <span class="report-val">
                        <asp:Label ID="lblTotalShifts" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <asp:Label ID="lblR3Export" runat="server" 
                    CssClass="success-msg" />
                <div class="form-actions" style="margin-top:12px;">
                    <asp:Button ID="btnExport3" runat="server"
                        Text="Export Report"
                        CssClass="btn btn-ghost"
                        OnClick="btnExport3_Click" />
                </div>
            </div>
        </div>

        <!-- REPORT 4: MAINTENANCE DUE LIST -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    🔧 Maintenance Report
                </span>
                <span class="badge badge-green">Live</span>
            </div>
            <div class="panel-body">
                <div class="report-row">
                    <span class="report-key">
                        Total Service Records
                    </span>
                    <span class="report-val">
                        <asp:Label ID="lblTotalRecords" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">
                        Overdue Services
                    </span>
                    <span class="report-val text-red">
                        <asp:Label ID="lblOverdueCount" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">Due This Week</span>
                    <span class="report-val text-amber">
                        <asp:Label ID="lblDueSoon" 
                            runat="server" Text="0"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">
                        Total Maintenance Cost (R)
                    </span>
                    <span class="report-val">
                        <asp:Label ID="lblTotalMaintCost" 
                            runat="server" Text="R0.00"/>
                    </span>
                </div>
                <asp:Label ID="lblR4Export" runat="server" 
                    CssClass="success-msg" />
                <div class="form-actions" style="margin-top:12px;">
                    <asp:Button ID="btnExport4" runat="server"
                        Text="Export Report"
                        CssClass="btn btn-ghost"
                        OnClick="btnExport4_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- DETAILED MAINTENANCE TABLE -->
    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">
                Maintenance Records Detail
            </span>
        </div>
        <asp:GridView ID="gvMaintReport" runat="server"
            CssClass="data-table"
            AutoGenerateColumns="false"
            EmptyDataText="No maintenance records found."
            GridLines="None">
            <Columns>
                <asp:BoundField DataField="BusID"         
                    HeaderText="Bus" />
                <asp:BoundField DataField="ServiceType"   
                    HeaderText="Service" />
                <asp:BoundField DataField="DatePerformed" 
                    HeaderText="Date Done"
                    DataFormatString="{0:dd MMM yyyy}" />
                <asp:BoundField DataField="NextDueDate"   
                    HeaderText="Next Due"
                    DataFormatString="{0:dd MMM yyyy}" />
                <asp:BoundField DataField="DaysUntilDue"  
                    HeaderText="Days" />
                <asp:BoundField DataField="MechanicName"  
                    HeaderText="Mechanic" />
                <asp:BoundField DataField="Cost"          
                    HeaderText="Cost (R)"
                    DataFormatString="{0:N2}" />
            </Columns>
        </asp:GridView>
    </div>

    <!-- FUEL LOG TABLE -->
    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">Fuel Log Detail</span>
        </div>
        <asp:GridView ID="gvFuelReport" runat="server"
            CssClass="data-table"
            AutoGenerateColumns="false"
            EmptyDataText="No fuel records found."
            GridLines="None">
            <Columns>
                <asp:BoundField DataField="BusID"      
                    HeaderText="Bus" />
                <asp:BoundField DataField="FuelDate"   
                    HeaderText="Date"
                    DataFormatString="{0:dd MMM yyyy}" />
                <asp:BoundField DataField="LitresFilled"  
                    HeaderText="Litres" />
                <asp:BoundField DataField="CostPerLitre"  
                    HeaderText="Cost/L (R)"
                    DataFormatString="{0:N2}" />
                <asp:BoundField DataField="TotalCost"  
                    HeaderText="Total (R)"
                    DataFormatString="{0:N2}" />
                <asp:BoundField DataField="StationName"   
                    HeaderText="Station" />
            </Columns>
        </asp:GridView>
    </div>

</asp:Content>