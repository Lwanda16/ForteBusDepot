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
            <asp:Label ID="lblTotalFleet" runat="server" 
                Text="0"/>
        </div>
        <div class="stat-sub">
            <span class="text-green">
                <asp:Label ID="lblActiveBuses" runat="server" 
                    Text="0"/> Active
            </span>
            · 
            <asp:Label ID="lblMaintBuses" runat="server" 
                Text="0"/> In Maintenance
        </div>
    </div>
    <div class="stat-card">
        <div class="stat-label">Active Routes</div>
        <div class="stat-value">
            <asp:Label ID="lblTotalRoutes" runat="server" 
                Text="0"/>
        </div>
        <div class="stat-sub">Registered in system</div>
    </div>
    <div class="stat-card">
        <div class="stat-label">Registered Drivers</div>
        <div class="stat-value">
            <asp:Label ID="lblTotalDrivers" runat="server" 
                Text="0"/>
        </div>
        <div class="stat-sub">In the system</div>
    </div>
    <div class="stat-card">
        <div class="stat-label">Maintenance Overdue</div>
        <div class="stat-value text-red">
            <asp:Label ID="lblOverdueMaint" runat="server" 
                Text="0"/>
        </div>
        <div class="stat-sub">Requires immediate action</div>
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

        </div>
    </div>
</div>

</asp:Content>