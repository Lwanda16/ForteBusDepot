<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="TechGurusGroup13.ManageUsers" %>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <asp:HiddenField ID="hfUsersOpen" runat="server" Value="0"/>

    <!-- STATS GRID -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-label">Total Users</div>
            <div class="stat-value">
                <asp:Label ID="lblTotal" runat="server" Text="0"/>
            </div>
            <div class="stat-sub">Registered accounts</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Drivers</div>
            <div class="stat-value text-green">
                <asp:Label ID="lblDrivers" runat="server" Text="0"/>
            </div>
            <div class="stat-sub">Registered drivers</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Passengers</div>
            <div class="stat-value text-green">
                <asp:Label ID="lblPassengers" runat="server" Text="0"/>
            </div>
            <div class="stat-sub">Registered passengers</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Suspended</div>
            <div class="stat-value text-red">
                <asp:Label ID="lblSuspended" runat="server" Text="0"/>
            </div>
            <div class="stat-sub">Inactive accounts</div>
        </div>
    </div>

    <!-- REPORTS TABLE PANEL -->
    <div class="panel" style="margin-top:20px;">
    <div class="panel-head">
        <span class="panel-title">🚩 User Reports</span>
        <span class="badge badge-green">Live</span>
    </div>
    <asp:GridView ID="gvReports" runat="server"
        CssClass="data-table"
        AutoGenerateColumns="false"
        EmptyDataText="No reports submitted yet."
        GridLines="None"
        OnRowCommand="gvReports_RowCommand">
        <Columns>
            <asp:BoundField DataField="ReportID" HeaderText="ID"/>
            <asp:BoundField DataField="ReportedBy" HeaderText="Reported By"/>
            <asp:BoundField DataField="ReportedUser" HeaderText="Reported User"/>
            <asp:BoundField DataField="TimesReported" HeaderText="Times Reported"/>
            <asp:BoundField DataField="ReportReason" HeaderText="Reason"/>
            <asp:BoundField DataField="ReportDetails" HeaderText="Details"/>
            <asp:BoundField DataField="ReportDate" HeaderText="Date"
                DataFormatString="{0:dd MMM yyyy}"/>
            <asp:BoundField DataField="Status" HeaderText="Status"/>
            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>
                    <asp:LinkButton ID="btnDismiss" runat="server"
                        CommandName="Dismiss"
                        CommandArgument='<%# Eval("ReportID") %>'
                        CssClass="btn btn-ghost btn-sm"
                        Visible='<%# Eval("Status").ToString() == "Pending" %>'>
                        ✅ Mark Reviewed
                    </asp:LinkButton>
                    <asp:Label runat="server"
                        Visible='<%# Eval("Status").ToString() != "Pending" %>'
                        Text="✔ Done"
                        style="font-size:12px;color:#6b7c6b;font-weight:600;"/>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
    <asp:Label ID="lblReportMsg" runat="server" CssClass="success-msg"
        style="display:block;padding:10px;"/>
</div>
    
    <!-- SEARCH BAR PANEL -->
    <div class="panel" style="margin-top:20px;">
        <div class="panel-body">
            <div style="display:flex;gap:12px;align-items:flex-end;flex-wrap:wrap;">
                <div class="form-field" style="flex:1;min-width:200px;margin-bottom:0;">
                    <label>Search Users</label>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Name, username or email..."/>
                </div>
                <div class="form-field" style="min-width:140px;margin-bottom:0;">
                    <label>Filter by Role</label>
                    <asp:DropDownList ID="ddlRoleFilter" runat="server">
                        <asp:ListItem Value="">All Roles</asp:ListItem>
                        <asp:ListItem Value="driver">Drivers Only</asp:ListItem>
                        <asp:ListItem Value="passenger">Passengers Only</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-field" style="min-width:140px;margin-bottom:0;">
                    <label>Filter by Status</label>
                    <asp:DropDownList ID="ddlStatusFilter" runat="server">
                        <asp:ListItem Value="">All Statuses</asp:ListItem>
                        <asp:ListItem Value="1">Active Only</asp:ListItem>
                        <asp:ListItem Value="0">Suspended Only</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div style="display:flex;gap:8px;padding-bottom:1px;">
                    <asp:Button ID="btnSearchUsers" runat="server" Text="🔍 Search" CssClass="btn btn-amber" OnClick="btnSearchUsers_Click"/>
                    <asp:Button ID="btnClearSearch" runat="server" Text="✕ Clear" CssClass="btn btn-ghost" OnClick="btnClearSearch_Click"/>
                </div>
            </div>
            <asp:Label ID="lblSearchResult" runat="server" style="font-size:13px;color:#6b7c6b;display:block;margin-top:10px;"/>
        </div>
    </div>

    <!-- MODAL ACTION BUTTON -->
    <div style="margin-top:20px;max-width:400px;">
        <button type="button"
                onclick="openDataModal(
                    '👥 All Registered Users',
                    'usersData')"
                style="display:flex;
                       align-items:center;
                       gap:16px;
                       background:#1C3D1E;
                       border-radius:14px;
                       padding:20px 24px;
                       cursor:pointer;
                       border:none;
                       width:100%;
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
                👥
            </div>
            <div style="flex:1;">
                <div style="font-size:16px;
                            font-weight:700;
                            color:#e8d5a3;
                            margin-bottom:4px;">
                    View All Registered Users
                </div>
                <div style="font-size:13px;
                            color:#8ab88a;
                            line-height:1.4;">
                    Search, suspend or delete
                    drivers and passengers
                </div>
            </div>
            <div style="font-size:20px;
                        color:#e8d5a3;
                        opacity:0.6;">
                →
            </div>
        </button>
    </div>
    
    <!-- HIDDEN USERS TABLE SOURCE -->
    <div id="usersData" style="display:none;">
        <asp:GridView ID="gvUsers" runat="server"
            CssClass="data-table"
            AutoGenerateColumns="false"
            EmptyDataText="No users found."
            GridLines="None"
            OnRowCommand="gvUsers_RowCommand">
            <Columns>
                <asp:BoundField DataField="FullName" HeaderText="Full Name"/>
                <asp:BoundField DataField="Username" HeaderText="Username"/>
                <asp:BoundField DataField="Role" HeaderText="Role"/>
                <asp:BoundField DataField="Email" HeaderText="Email"/>
                <asp:BoundField DataField="Phone" HeaderText="Phone"/>
                <asp:BoundField DataField="RegisteredOn" HeaderText="Registered" DataFormatString="{0:dd MMM yyyy}"/>
                <asp:BoundField DataField="StatusLabel" HeaderText="Status"/>
                <asp:TemplateField HeaderText="Times Reported">
                    <ItemTemplate>
                        <asp:Label runat="server"
                            Text='<%# Eval("ReportCount") %>'
                            CssClass='<%# Convert.ToInt32(Eval("ReportCount")) > 0 ? "badge-reported" : "badge-normal" %>' />
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <div style="display:flex;gap:6px;">
                            <asp:LinkButton
                                ID="btnSuspend"
                                runat="server"
                                CommandName="SuspendUser"
                                CommandArgument='<%# Eval("UserID") %>'
                                CssClass="btn btn-ghost btn-sm"
                                OnClientClick="return confirm('Suspend or reactivate?');">
                                ⏸ Suspend
                            </asp:LinkButton>
                            <asp:LinkButton
                                ID="btnDel"
                                runat="server"
                                CommandName="DeleteUser"
                                CommandArgument='<%# Eval("UserID") %>'
                                CssClass="btn btn-danger btn-sm"
                                OnClientClick="return confirm('Permanently delete?');">
                                🗑 Delete
                            </asp:LinkButton>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
        <asp:Label ID="lblUserMsg" runat="server" CssClass="success-msg" style="display:block;padding:10px;"/>
    </div>

</asp:Content>