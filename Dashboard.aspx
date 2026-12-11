<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="TechGurusGroup13.Dashboard" %>

<asp:Content ID="HeadContent" 
    ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" 
    ContentPlaceHolderID="MainContent" runat="server">

    <!-- WELCOME BANNER -->
    <div class="welcome-banner">
        <div>
            <div class="welcome-title">
                Welcome back, 
                <asp:Label ID="lblWelcome" runat="server" />
            </div>
            <div class="welcome-sub">
                Here is your depot overview for today
            </div>
        </div>
        <div class="welcome-date">
            <asp:Label ID="lblDate" runat="server" />
        </div>
    </div>

    <!-- STAT CARDS -->
    <div class="stats-grid">
    <div class="stat-card">
        <div class="stat-label">Total Fleet</div>
        <div class="stat-value">
            <asp:Label ID="lblTotalFleet"
                runat="server" Text="0"/>
        </div>
        <div class="stat-sub">
            <span class="text-green">
                <asp:Label ID="lblActiveBuses"
                    runat="server" Text="0"/>
                Active
            </span>
            ·
            <asp:Label ID="lblMaintBuses"
                runat="server" Text="0"/>
            In Maintenance
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-label">Active Routes</div>
        <div class="stat-value">
            <asp:Label ID="lblTotalRoutes"
                runat="server" Text="0"/>
        </div>
        <div class="stat-sub">
            Registered in system
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-label">
            Registered Drivers
        </div>
        <div class="stat-value">
            <asp:Label ID="lblTotalDrivers"
                runat="server" Text="0"/>
        </div>
        <div class="stat-sub">
            In the system
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-label">
            Registered Passengers
        </div>
        <div class="stat-value text-green">
            <asp:Label ID="lblTotalPassengers"
                runat="server" Text="0"/>
        </div>
        <div class="stat-sub">
            Active accounts
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-label">
            Maintenance Overdue
        </div>
        <div class="stat-value text-red">
            <asp:Label ID="lblOverdueMaint"
                runat="server" Text="0"/>
        </div>
        <div class="stat-sub">
            Requires immediate action
        </div>
    </div>
</div>
    
    <!-- MAINTENANCE ALERTS -->
    <div class="two-col">
    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">Maintenance Alerts</span>
            <span class="badge badge-green">Live</span>
        </div>
        <div class="panel-body">
            <asp:Repeater ID="rptAlerts" runat="server">
                <ItemTemplate>
                    <div class='<%# GetAlertClass(Eval("DaysUntilDue").ToString()) %>'>
                        <%# GetAlertIcon(Eval("DaysUntilDue").ToString()) %>
                        <%# Eval("BusID") %> ·
                        <%# Eval("ServiceType") %> —
                        <%# GetAlertText(Eval("DaysUntilDue").ToString()) %>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Label ID="lblNoAlerts"
                runat="server"
                Text="✅ No maintenance alerts at this time."
                Visible="false"
                Style="color:#1C3D1E;font-size:13px;" />
        </div>
    </div>

    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">Fleet Status Summary</span>
        </div>
        <div class="panel-body">

            <div class="report-row">
                <span class="report-key">Total Buses</span>
                <span class="report-val">
                    <asp:Label ID="lblSumTotal" runat="server" Text="0" />
                </span>
            </div>

            <div class="report-row">
                <span class="report-key">Active / On Road</span>
                <span class="report-val text-green">
                    <asp:Label ID="lblSumActive" runat="server" Text="0" />
                </span>
            </div>

            <div class="report-row">
                <span class="report-key">In Maintenance</span>
                <span class="report-val text-amber">
                    <asp:Label ID="lblSumMaint" runat="server" Text="0" />
                </span>
            </div>

            <div class="report-row">
                <span class="report-key">Overdue Service</span>
                <span class="report-val text-red">
                    <asp:Label ID="lblSumOverdue" runat="server" Text="0" />
                </span>
            </div>

            <div class="report-row">
                <span class="report-key">Total Routes</span>
                <span class="report-val">
                    <asp:Label ID="lblSumRoutes" runat="server" Text="0" />
                </span>
            </div>

            <div class="report-row">
                <span class="report-key">Registered Drivers</span>
                <span class="report-val">
                    <asp:Label ID="lblSumDrivers" runat="server" Text="0" />
                </span>
            </div>

            <div class="report-row">
                 <span class="report-key">Registered Passengers</span>
                 <span class="report-val text-green">
                     <asp:Label ID="lblSumPassengers" runat="server" Text="0"/>
                 </span>
           </div>

        </div>
    </div>
</div>

        <!-- MODAL BUTTONS -->

    <div style="display:flex; gap:16px; margin-top:20px; width:100%;">
    
    <!-- TICKET SALES BUTTON -->
    <button type="button"
            onclick="openDataModal('📊 Ticket Sales and Revenue', 'salesData')"
            style="display:flex;
                   align-items:center;
                   gap:16px;
                   background:#1C3D1E;
                   border-radius:14px;
                   padding:20px 24px;
                   cursor:pointer;
                   border:none;
                   flex:1;
                   text-align:left;
                   transition:background 0.18s;
                   text-decoration:none;"
            onmouseover="this.style.background='#2A5230'"
            onmouseout="this.style.background='#1C3D1E'">
        <div style="font-size:28px;
                    flex-shrink:0;
                    width:48px;
                    height:48px;
                    background:rgba(212,160,23,0.18);
                    border-radius:12px;
                    display:flex;
                    align-items:center;
                    justify-content:center;">
            📊
        </div>
        <div style="flex:1;">
            <div style="font-size:16px;
                        font-weight:700;
                        color:#e8d5a3;
                        margin-bottom:4px;">
                Ticket Sales and Revenue
            </div>
            <div style="font-size:13px;
                        color:#8ab88a;
                        line-height:1.4;">
                Total tickets, revenue and top routes
            </div>
        </div>
        <div style="font-size:20px;
                    color:#e8d5a3;
                    opacity:0.6;">
            →
        </div>
    </button>

    <!-- MONTHLY COST SUMMARY BUTTON -->
    <button type="button"
            onclick="openDataModal('💰 Monthly Cost Summary', 'costData')"
            style="display:flex;
                   align-items:center;
                   gap:16px;
                   background:#1C3D1E;
                   border-radius:14px;
                   padding:20px 24px;
                   cursor:pointer;
                   border:none;
                   flex:1;
                   text-align:left;
                   transition:background 0.18s;
                   text-decoration:none;"
            onmouseover="this.style.background='#2A5230'"
            onmouseout="this.style.background='#1C3D1E'">
        <div style="font-size:28px;
                    flex-shrink:0;
                    width:48px;
                    height:48px;
                    background:rgba(212,160,23,0.18);
                    border-radius:12px;
                    display:flex;
                    align-items:center;
                    justify-content:center;">
            💰
        </div>
        <div style="flex:1;">
            <div style="font-size:16px;
                        font-weight:700;
                        color:#e8d5a3;
                        margin-bottom:4px;">
                Monthly Cost Summary
            </div>
            <div style="font-size:13px;
                        color:#8ab88a;
                        line-height:1.4;">
                Fuel and maintenance costs by month
            </div>
        </div>
        <div style="font-size:20px;
                    color:#e8d5a3;
                    opacity:0.6;">
            →
        </div>
    </button>

</div>

<!-- HIDDEN SALES & REVENUE DATA FOR MODAL -->
<div id="salesData" style="display:none;">
    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">🎫 Ticket Sales & Revenue</span>
            <span class="badge badge-green">Live</span>
        </div>
        <div class="panel-body">
            <div class="stats-grid" style="grid-template-columns: repeat(2,1fr); gap:12px;">
                <div class="stat-card">
                    <div class="stat-label">Total Tickets Sold</div>
                    <div class="stat-value text-green">
                        <asp:Label ID="lblTotalTickets" runat="server" Text="0"/>
                    </div>
                    <div class="stat-sub">All time</div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Total Revenue</div>
                    <div class="stat-value text-green">
                        R<asp:Label ID="lblTotalRevenue" runat="server" Text="0"/>
                    </div>
                    <div class="stat-sub">From ticket sales</div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Tickets This Month</div>
                    <div class="stat-value">
                        <asp:Label ID="lblMonthTickets" runat="server" Text="0"/>
                    </div>
                    <div class="stat-sub">Current month</div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Revenue This Month</div>
                    <div class="stat-value">
                        R<asp:Label ID="lblMonthRevenue" runat="server" Text="0"/>
                    </div>
                    <div class="stat-sub">Current month</div>
                </div>
            </div>

            <!-- MOST BOOKED ROUTES -->
            <div style="margin-top:16px;">
                <div class="panel-title" style="margin-bottom:10px; font-size:13px;">
                    Most Booked Routes
                </div>
                <asp:GridView ID="gvTopRoutes"
                    runat="server"
                    CssClass="data-table"
                    AutoGenerateColumns="false"
                    EmptyDataText="No bookings yet."
                    GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="RouteID" HeaderText="Route"/>
                        <asp:BoundField DataField="TotalBookings" HeaderText="Bookings"/>
                        <asp:BoundField DataField="TotalRevenue" HeaderText="Revenue (R)" DataFormatString="{0:N2}"/>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</div>

<!-- HIDDEN COST DATA FOR MODAL -->
<div id="costData" style="display:none;">
    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">💰 Monthly Cost Summary</span>
            <span class="badge badge-green">Live</span>
        </div>
        <div class="panel-body">
            <div class="stats-grid" style="grid-template-columns: repeat(2,1fr); gap:12px;">
                <div class="stat-card">
                    <div class="stat-label">Fuel Cost This Month</div>
                    <div class="stat-value text-amber">
                        R<asp:Label ID="lblMonthFuel" runat="server" Text="0"/>
                    </div>
                    <div class="stat-sub">From fuel logs</div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Maintenance Cost</div>
                    <div class="stat-value text-amber">
                        R<asp:Label ID="lblMonthMaint" runat="server" Text="0"/>
                    </div>
                    <div class="stat-sub">This month</div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Total Fuel Cost</div>
                    <div class="stat-value">
                        R<asp:Label ID="lblTotalFuel" runat="server" Text="0"/>
                    </div>
                    <div class="stat-sub">All time</div>
                </div>
                <div class="stat-card">
                    <div class="stat-label">Total Maint. Cost</div>
                    <div class="stat-value">
                        R<asp:Label ID="lblTotalMaint" runat="server" Text="0"/>
                    </div>
                    <div class="stat-sub">All time</div>
                </div>
            </div>

            <!-- FUEL BY BUS -->
            <div style="margin-top:16px;">
                <div class="panel-title" style="margin-bottom:10px; font-size:13px;">
                    Fuel Usage by Bus
                </div>
                <asp:GridView ID="gvFuelByBus"
                    runat="server"
                    CssClass="data-table"
                    AutoGenerateColumns="false"
                    EmptyDataText="No fuel logs yet."
                    GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="BusID" HeaderText="Bus"/>
                        <asp:BoundField DataField="TotalLitres" HeaderText="Litres" DataFormatString="{0:N1}"/>
                        <asp:BoundField DataField="TotalCost" HeaderText="Cost (R)" DataFormatString="{0:N2}"/>
                        <asp:BoundField DataField="FillUps" HeaderText="Fill-ups"/>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</div>



</asp:Content>