<%@ Page Title="Reports" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Reports.aspx.cs"
    Inherits="TechGurusGroup13.Reports" %>

<asp:Content ID="HeadContent"
    ContentPlaceHolderID="HeadContent"
    runat="server">
</asp:Content>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <asp:Label ID="lblExportMsg" runat="server" CssClass="success-msg"
    style="display:block;margin-bottom:10px;"/>

<!-- 1. DAILY ROUTE COMPLETION SUMMARY -->
<div class="panel">
    <div class="panel-head">
        <span class="panel-title">📋 Daily Route Completion Summary</span>
        <span class="badge badge-green">Live</span>
    </div>
    <div class="panel-body">
        <div style="font-size:13px;color:#6b7c6b;margin-bottom:12px;">
            Shifts scheduled against trips completed for each route on the
            chosen day, with passengers carried and tickets sold and boarded.
        </div>
        <div style="display:flex;gap:12px;align-items:flex-end;flex-wrap:wrap;">
            <div class="form-field" style="margin-bottom:0;">
                <label>Date</label>
                <asp:TextBox ID="txtReportDate" runat="server"
                    placeholder="YYYY-MM-DD"/>
            </div>
            <asp:Button ID="btnShowDate" runat="server" Text="Show"
                CssClass="btn btn-amber" OnClick="btnShowDate_Click"/>
            <asp:Button ID="btnExport1" runat="server" Text="⬇ Export CSV"
                CssClass="btn btn-ghost" OnClick="btnExport1_Click"/>
        </div>
    </div>
    <asp:GridView ID="gvDailyRoutes" runat="server" CssClass="data-table"
        AutoGenerateColumns="true" GridLines="None"
        EmptyDataText="No routes found."/>
</div>

<!-- 2. FUEL EFFICIENCY TRENDS -->
<div class="panel">
    <div class="panel-head">
        <span class="panel-title">⛽ Fuel Efficiency Trends</span>
        <span class="badge badge-green">Live</span>
    </div>
    <div class="panel-body">
        <div style="font-size:13px;color:#6b7c6b;margin-bottom:12px;">
            Kilometres per litre for each bus by month, worked out from odometer
            readings between fill-ups. A falling figure can point to a
            mechanical problem.
        </div>
        <asp:Button ID="btnExport2" runat="server" Text="⬇ Export CSV"
            CssClass="btn btn-ghost" OnClick="btnExport2_Click"/>
    </div>
    <asp:GridView ID="gvFuelTrend" runat="server" CssClass="data-table"
        AutoGenerateColumns="true" GridLines="None"
        EmptyDataText="No fuel logs yet."/>
</div>

<!-- 3. DRIVER PERFORMANCE REPORT -->
<div class="panel">
    <div class="panel-head">
        <span class="panel-title">👤 Driver Performance Report</span>
        <span class="badge badge-green">Live</span>
    </div>
    <div class="panel-body">
        <div style="font-size:13px;color:#6b7c6b;margin-bottom:12px;">
            Shifts assigned, trips completed, passengers carried, tickets
            verified and faults reported for each driver.
        </div>
        <asp:Button ID="btnExport3" runat="server" Text="⬇ Export CSV"
            CssClass="btn btn-ghost" OnClick="btnExport3_Click"/>
    </div>
    <asp:GridView ID="gvDriverPerf" runat="server" CssClass="data-table"
        AutoGenerateColumns="true" GridLines="None"
        EmptyDataText="No drivers registered."/>
</div>

<!-- 4. MAINTENANCE DUE / OVERDUE LIST -->
<div class="panel">
    <div class="panel-head">
        <span class="panel-title">🔧 Maintenance Due / Overdue List</span>
        <span class="badge badge-green">Live</span>
    </div>
    <div class="panel-body">
        <div style="font-size:13px;color:#6b7c6b;margin-bottom:12px;">
            Latest service for every bus, most urgent first. A new service
            record with a future due date clears the warning.
        </div>
        <asp:Button ID="btnExport4" runat="server" Text="⬇ Export CSV"
            CssClass="btn btn-ghost" OnClick="btnExport4_Click"/>
    </div>
    <asp:GridView ID="gvDueList" runat="server" CssClass="data-table"
        AutoGenerateColumns="true" GridLines="None"
        EmptyDataText="No buses registered."
        OnRowDataBound="gvDueList_RowDataBound"/>
</div>

    <!-- VIEW DETAIL CARDS -->
<div style="margin-top:28px;
            display:grid;
            grid-template-columns:1fr 1fr;
            gap:12px;">

    <button type="button"
            onclick="openDataModal(
                '🔧 Maintenance Records Detail',
                'maintDetailData')"
            style="display:flex;
                   align-items:center;
                   gap:16px;
                   background:#1C3D1E;
                   border-radius:14px;
                   padding:20px 24px;
                   cursor:pointer;
                   border:none;
                   width:100%;
                   text-align:left;"
            onmouseover="this.style.background='#2A5230'"
            onmouseout="this.style.background='#1C3D1E'">
        <div style="font-size:28px;
                    flex-shrink:0;
                    width:48px;height:48px;
                    background:rgba(212,160,23,0.18);
                    border-radius:12px;
                    display:flex;align-items:center;
                    justify-content:center;">
            🔧
        </div>
        <div style="flex:1;">
            <div style="font-size:16px;
                        font-weight:700;
                        color:#e8d5a3;
                        margin-bottom:4px;">
                Maintenance Records Detail
            </div>
            <div style="font-size:13px;
                        color:#8ab88a;">
                Monthly breakdown of all
                service records and costs
            </div>
        </div>
        <div style="font-size:20px;
                    color:#e8d5a3;opacity:0.6;">
            →
        </div>
    </button>

    <button type="button"
            onclick="openDataModal(
                '⛽ Fuel Log Detail',
                'fuelDetailData')"
            style="display:flex;
                   align-items:center;
                   gap:16px;
                   background:#1C3D1E;
                   border-radius:14px;
                   padding:20px 24px;
                   cursor:pointer;
                   border:none;
                   width:100%;
                   text-align:left;"
            onmouseover="this.style.background='#2A5230'"
            onmouseout="this.style.background='#1C3D1E'">
        <div style="font-size:28px;
                    flex-shrink:0;
                    width:48px;height:48px;
                    background:rgba(212,160,23,0.18);
                    border-radius:12px;
                    display:flex;align-items:center;
                    justify-content:center;">
            ⛽
        </div>
        <div style="flex:1;">
            <div style="font-size:16px;
                        font-weight:700;
                        color:#e8d5a3;
                        margin-bottom:4px;">
                Fuel Log Detail
            </div>
            <div style="font-size:13px;
                        color:#8ab88a;">
                Monthly fuel usage and
                cost breakdown per bus
            </div>
        </div>
        <div style="font-size:20px;
                    color:#e8d5a3;opacity:0.6;">
            →
        </div>
    </button>

</div>

<!-- ══ HIDDEN DATA SOURCES FOR MODALS ════════════════ -->
<div style="display:none;">

    <!-- MAINTENANCE RECORDS DATA -->
    <div id="maintDetailData">
        <div class="stats-grid"
             style="margin-bottom:16px;">
            <div class="stat-card">
                <div class="stat-label">
                    Total Services
                </div>
                <div class="stat-value">
                    <asp:Label ID="lblMTotalServices"
                        runat="server" Text="0"/>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-label">
                    Total Cost
                </div>
                <div class="stat-value text-amber">
                    R<asp:Label ID="lblMTotalCost"
                        runat="server" Text="0.00"/>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-label">
                    Buses Serviced
                </div>
                <div class="stat-value text-green">
                    <asp:Label ID="lblMBusesServiced"
                        runat="server" Text="0"/>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-label">
                    Avg Cost per Service
                </div>
                <div class="stat-value">
                    R<asp:Label ID="lblMAvgCost"
                        runat="server" Text="0.00"/>
                </div>
            </div>
        </div>
        <asp:GridView ID="gvMaintDetail"
            runat="server"
            CssClass="data-table"
            AutoGenerateColumns="false"
            EmptyDataText=
                "No maintenance records yet."
            GridLines="None">
            <Columns>
                <asp:BoundField DataField="BusID"
                    HeaderText="Bus"/>
                <asp:BoundField
                    DataField="ServiceType"
                    HeaderText="Service"/>
                <asp:BoundField
                    DataField="DatePerformed"
                    HeaderText="Performed"
                    DataFormatString=
                        "{0:dd MMM yyyy}"/>
                <asp:BoundField
                    DataField="NextDueDate"
                    HeaderText="Next Due"
                    DataFormatString=
                        "{0:dd MMM yyyy}"/>
                <asp:BoundField
                    DataField="MechanicName"
                    HeaderText="Mechanic"/>
                <asp:BoundField DataField="Cost"
                    HeaderText="Cost (R)"
                    DataFormatString="{0:N2}"/>
                <asp:BoundField DataField="Priority"
                    HeaderText="Status"/>
            </Columns>
        </asp:GridView>
    </div>

    <!-- FUEL LOG DATA -->
    <div id="fuelDetailData">
        <div class="stats-grid"
             style="margin-bottom:16px;">
            <div class="stat-card">
                <div class="stat-label">
                    Total Fill-Ups
                </div>
                <div class="stat-value">
                    <asp:Label ID="lblFTotalFillUps"
                        runat="server" Text="0"/>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-label">
                    Total Litres
                </div>
                <div class="stat-value text-green">
                    <asp:Label ID="lblFTotalLitres"
                        runat="server" Text="0"/>L
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-label">
                    Total Cost
                </div>
                <div class="stat-value text-amber">
                    R<asp:Label ID="lblFFuelCost"
                        runat="server" Text="0.00"/>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-label">
                    Avg Cost per Litre
                </div>
                <div class="stat-value">
                    R<asp:Label ID="lblFAvgCost"
                        runat="server" Text="0.00"/>
                </div>
            </div>
        </div>
        <asp:GridView ID="gvFuelDetail"
            runat="server"
            CssClass="data-table"
            AutoGenerateColumns="false"
            EmptyDataText="No fuel records yet."
            GridLines="None">
            <Columns>
                <asp:BoundField DataField="BusID"
                    HeaderText="Bus"/>
                <asp:BoundField DataField="FuelDate"
                    HeaderText="Date"
                    DataFormatString=
                        "{0:dd MMM yyyy}"/>
                <asp:BoundField
                    DataField="LitresFilled"
                    HeaderText="Litres"
                    DataFormatString="{0:N1}"/>
                <asp:BoundField
                    DataField="CostPerLitre"
                    HeaderText="Cost/L (R)"
                    DataFormatString="{0:N2}"/>
                <asp:BoundField
                    DataField="TotalCost"
                    HeaderText="Total (R)"
                    DataFormatString="{0:N2}"/>
                <asp:BoundField
                    DataField="OdometerReading"
                    HeaderText="Odometer"/>
                <asp:BoundField
                    DataField="StationName"
                    HeaderText="Station"/>
            </Columns>
        </asp:GridView>
    </div>

</div>

</asp:Content>