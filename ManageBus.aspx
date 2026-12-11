<%@ Page Title="Manage Bus" Language="C#" 
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="ManageBus.aspx.cs"
    Inherits="TechGurusGroup13.ManageBus" %>

<asp:Content ID="HeadContent" 
    ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" 
    ContentPlaceHolderID="MainContent" runat="server">

    <!-- STAT CARDS — live from database -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-label">Total Buses</div>
            <div class="stat-value">
                <asp:Label ID="lblTotal" runat="server" Text="0"/>
            </div>
            <div class="stat-sub">Registered in fleet</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Active</div>
            <div class="stat-value text-green">
                <asp:Label ID="lblActive" runat="server" Text="0"/>
            </div>
            <div class="stat-sub">On road</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">In Maintenance</div>
            <div class="stat-value text-amber">
                <asp:Label ID="lblMaint" runat="server" Text="0"/>
            </div>
            <div class="stat-sub">Being serviced</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Overdue Service</div>
            <div class="stat-value text-red">
                <asp:Label ID="lblOverdue" runat="server" Text="0"/>
            </div>
            <div class="stat-sub">Needs attention</div>
        </div>
    </div>

    <div class="two-col">

        <!-- ADD BUS FORM -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">➕ Add New Bus</span>
            </div>
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Registration No.</label>
                        <asp:TextBox ID="txtRegNo" runat="server" 
                            placeholder="e.g. FB-025" />
                    </div>
                    <div class="form-field">
                        <label>Make</label>
                        <asp:DropDownList ID="ddlMake" runat="server">
                            <asp:ListItem>Volvo</asp:ListItem>
                            <asp:ListItem>Mercedes</asp:ListItem>
                            <asp:ListItem>Scania</asp:ListItem>
                            <asp:ListItem>MAN</asp:ListItem>
                            <asp:ListItem>Iveco</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Model</label>
                        <asp:TextBox ID="txtModel" runat="server" 
                            placeholder="e.g. B8R" />
                    </div>
                    <div class="form-field">
                        <label>Year</label>
                        <asp:TextBox ID="txtYear" runat="server" 
                            placeholder="e.g. 2024" />
                    </div>
                    <div class="form-field">
                        <label>Capacity</label>
                        <asp:TextBox ID="txtCapacity" runat="server" 
                            placeholder="e.g. 72" />
                    </div>
                    <div class="form-field">
                        <label>Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server">
                            <asp:ListItem>Active</asp:ListItem>
                            <asp:ListItem>Maintenance</asp:ListItem>
                            <asp:ListItem>Out of Service</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnAddBus" runat="server" 
                        Text="Add Bus" CssClass="btn btn-amber"
                        OnClick="btnAddBus_Click" />
                </div>
                <asp:Label ID="lblAddMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>

        <!-- UPDATE BUS FORM -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">✏️ Update Bus Status</span>
            </div>
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Select Bus</label>
                        <asp:DropDownList ID="ddlUpdateBus" 
                            runat="server" />
                    </div>
                    <div class="form-field">
                        <label>New Status</label>
                        <asp:DropDownList ID="ddlUpdateStatus" 
                            runat="server">
                            <asp:ListItem>Active</asp:ListItem>
                            <asp:ListItem>Maintenance</asp:ListItem>
                            <asp:ListItem>Overdue Service</asp:ListItem>
                            <asp:ListItem>Out of Service</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnUpdateBus" runat="server" 
                        Text="Update Bus" CssClass="btn btn-amber"
                        OnClick="btnUpdateBus_Click" />
                </div>
                <asp:Label ID="lblUpdateMsg" runat="server" 
                    CssClass="success-msg" />
            </div>

            <!-- DELETE BUS -->
            <div class="panel-head" style="margin-top:1px;">
                <span class="panel-title">🗑 Delete Bus</span>
                <span class="badge badge-red">Caution</span>
            </div>
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Select Bus to Delete</label>
                        <asp:DropDownList ID="ddlDeleteBus" 
                            runat="server" />
                    </div>
                    <div class="form-field">
                        <label>Type DELETE to confirm</label>
                        <asp:TextBox ID="txtConfirmDelete" 
                            runat="server" 
                            placeholder="Type DELETE" />
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnDeleteBus" runat="server" 
                        Text="Delete Bus" CssClass="btn btn-danger"
                        OnClick="btnDeleteBus_Click" />
                </div>
                <asp:Label ID="lblDeleteMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>
    </div>

    <!-- FLEET TABLE — live from database -->
<div style="margin-top:20px;max-width:400px;">
    <button type="button"
            onclick="openDataModal(
                '📋 Fleet Register',
                'fleetData')"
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
            🚌
        </div>
        <div style="flex:1;">
            <div style="font-size:16px;
                        font-weight:700;
                        color:#e8d5a3;
                        margin-bottom:4px;">
                View Fleet Register
            </div>
            <div style="font-size:13px;
                        color:#8ab88a;
                        line-height:1.4;">
                See all registered buses
                and their current status
            </div>
        </div>
        <div style="font-size:20px;
                    color:#e8d5a3;
                    opacity:0.6;">
            →
        </div>
    </button>
</div>

<!-- Hidden data source for modal -->
<div id="fleetData" style="display:none;">
    <asp:GridView ID="gvFleet" runat="server"
        CssClass="data-table"
        AutoGenerateColumns="false"
        EmptyDataText="No buses registered yet."
        GridLines="None">
        <Columns>
            <asp:BoundField DataField="BusID"
                HeaderText="Reg No."/>
            <asp:BoundField DataField="Make"
                HeaderText="Make"/>
            <asp:BoundField DataField="Model"
                HeaderText="Model"/>
            <asp:BoundField DataField="Year"
                HeaderText="Year"/>
            <asp:BoundField DataField="Capacity"
                HeaderText="Capacity"/>
            <asp:BoundField DataField="Status"
                HeaderText="Status"/>
            <asp:BoundField DataField="AssignedRoute"
                HeaderText="Route"/>
        </Columns>
    </asp:GridView>
</div>
    
</asp:Content>