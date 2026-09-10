<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="TechGurusGroup13.ManageUsers" %>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent" runat="server">

    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-label">Total Users</div>
            <div class="stat-value">
                <asp:Label ID="lblTotal"
                    runat="server" Text="0"/>
            </div>
            <div class="stat-sub">Registered accounts</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Drivers</div>
            <div class="stat-value text-green">
                <asp:Label ID="lblDrivers"
                    runat="server" Text="0"/>
            </div>
            <div class="stat-sub">Registered drivers</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Passengers</div>
            <div class="stat-value text-green">
                <asp:Label ID="lblPassengers"
                    runat="server" Text="0"/>
            </div>
            <div class="stat-sub">Registered passengers</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Suspended</div>
            <div class="stat-value text-red">
                <asp:Label ID="lblSuspended"
                    runat="server" Text="0"/>
            </div>
            <div class="stat-sub">Inactive accounts</div>
        </div>
    </div>

    <!-- USERS TABLE -->
    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">
                All Registered Users
            </span>
            <span class="badge badge-green">Live</span>
        </div>
        <asp:GridView ID="gvUsers" runat="server"
            CssClass="data-table"
            AutoGenerateColumns="false"
            EmptyDataText="No users registered yet."
            GridLines="None"
            OnRowCommand="gvUsers_RowCommand">
            <Columns>
                <asp:BoundField DataField="FullName"
                    HeaderText="Full Name"/>
                <asp:BoundField DataField="Username"
                    HeaderText="Username"/>
                <asp:BoundField DataField="Role"
                    HeaderText="Role"/>
                <asp:BoundField DataField="Phone"
                    HeaderText="Phone"/>
                <asp:BoundField DataField="Email"
                    HeaderText="Email"/>
                <asp:BoundField DataField="RegisteredOn"
                    HeaderText="Registered"
                    DataFormatString="{0:dd MMM yyyy}"/>
                <asp:BoundField DataField="StatusLabel"
                    HeaderText="Status"/>
                <asp:TemplateField HeaderText="Actions">
    <ItemTemplate>
        <div style="display:flex;gap:6px;
                    align-items:center;
                    flex-wrap:nowrap;">
            <asp:LinkButton
                ID="btnSuspend"
                runat="server"
                CommandName="SuspendUser"
                CommandArgument='<%# Eval("UserID") %>'
                CssClass="btn btn-ghost btn-sm"
                OnClientClick="return confirm(
                    'Suspend or reactivate this user?');">
                ⏸ Suspend
            </asp:LinkButton>
            <asp:LinkButton
                ID="btnDel"
                runat="server"
                CommandName="DeleteUser"
                CommandArgument='<%# Eval("UserID") %>'
                CssClass="btn btn-danger btn-sm"
                OnClientClick="return confirm(
                    'Permanently delete this user?');">
                🗑 Delete
            </asp:LinkButton>
        </div>
    </ItemTemplate>
</asp:TemplateField>
            </Columns>
        </asp:GridView>
        <asp:Label ID="lblUserMsg" runat="server"
            CssClass="success-msg"
            style="display:block;padding:10px;"/>
    </div>

    <!-- REPORTS TABLE -->
    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">
                🚩 User Reports
            </span>
            <span class="badge badge-green">Live</span>
        </div>
        <asp:GridView ID="gvReports" runat="server"
            CssClass="data-table"
            AutoGenerateColumns="false"
            EmptyDataText="No reports submitted yet."
            GridLines="None"
            OnRowCommand="gvReports_RowCommand">
            <Columns>
                <asp:BoundField DataField="ReportID"
                    HeaderText="ID"/>
                <asp:BoundField DataField="ReportedBy"
                    HeaderText="Reported By"/>
                <asp:BoundField DataField="ReportedUser"
                    HeaderText="Reported User"/>
                <asp:BoundField DataField="ReportReason"
                    HeaderText="Reason"/>
                <asp:BoundField DataField="ReportDetails"
                    HeaderText="Details"/>
                <asp:BoundField DataField="ReportDate"
                    HeaderText="Date"
                    DataFormatString="{0:dd MMM yyyy}"/>
                <asp:BoundField DataField="Status"
                    HeaderText="Status"/>
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:LinkButton
                            ID="btnDismiss"
                            runat="server"
                            CommandName="Dismiss"
                            CommandArgument='<%# Eval("ReportID") %>'
                            CssClass="btn btn-ghost btn-sm">
                            ✅ Mark Reviewed
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        <asp:Label ID="lblReportMsg" runat="server"
            CssClass="success-msg"
            style="display:block;padding:10px;"/>
    </div>

</asp:Content>