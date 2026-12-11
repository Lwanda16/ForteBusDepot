<%@ Page Title="Manage Routes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageRoutes.aspx.cs" Inherits="TechGurusGroup13.ManageRoutes" %>

<asp:Content ID="HeadContent" 
    ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" 
    ContentPlaceHolderID="MainContent" runat="server">

    <div class="two-col">
        </div>
    
        <!-- CREATE ROUTE -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">➕ Create Route</span>
            </div>
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Route ID</label>
                        <asp:TextBox ID="txtRouteID" runat="server" 
                            placeholder="e.g. R08" />
                    </div>
                    <div class="form-field">
                        <label>Route Name</label>
                        <asp:TextBox ID="txtRouteName" runat="server" 
                            placeholder="e.g. Marina Loop" />
                    </div>
                    <div class="form-field">
                        <label>Start Point</label>
                        <asp:TextBox ID="txtStart" runat="server" 
                            placeholder="Origin stop" />
                    </div>
                    <div class="form-field">
                        <label>End Point</label>
                        <asp:TextBox ID="txtEnd" runat="server" 
                            placeholder="Terminal stop" />
                    </div>
                    <div class="form-field">
                        <label>Total Stops</label>
                        <asp:TextBox ID="txtStops" runat="server" 
                            placeholder="0" />
                    </div>
                    <div class="form-field">
                        <label>Distance (km)</label>
                        <asp:TextBox ID="txtDistance" runat="server" 
                            placeholder="0.0" />
                    </div>
                    <div class="form-field">
                        <label>Frequency</label>
                        <asp:DropDownList ID="ddlFrequency" 
                            runat="server">
                            <asp:ListItem>30 min</asp:ListItem>
                            <asp:ListItem>45 min</asp:ListItem>
                            <asp:ListItem>60 min</asp:ListItem>
                            <asp:ListItem>Morning Only</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Status</label>
                        <asp:DropDownList ID="ddlRouteStatus" 
                            runat="server">
                            <asp:ListItem>Active</asp:ListItem>
                            <asp:ListItem>Inactive</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnCreateRoute" runat="server" 
                        Text="Create Route" CssClass="btn btn-amber"
                        OnClick="btnCreateRoute_Click" />
                    <asp:Button ID="btnClearRoute" runat="server" 
                        Text="Clear" CssClass="btn btn-ghost" />
                </div>
                <asp:Label ID="lblRouteMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>

        <!-- ASSIGN ROUTE -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">🔗 Assign Route to Bus</span>
            </div>
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Select Route</label>
                        <asp:DropDownList ID="ddlAssignRoute" runat="server">
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Assign Bus</label>
                        <asp:DropDownList ID="ddlAssignBus" runat="server">
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnAssignRoute" runat="server" 
                        Text="Assign Bus to Route" CssClass="btn btn-amber"
                        OnClick="btnAssignRoute_Click" />
                </div>
                <asp:Label ID="lblAssignMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>

   <!-- CURRENT ASSIGNMENTS -->

    <div style="margin-top:20px;max-width:400px;">
    <button type="button"
            onclick="openDataModal(
                '🗺 Route Assignments',
                'routeData')"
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
            🗺
        </div>
        <div style="flex:1;">
            <div style="font-size:16px;
                        font-weight:700;
                        color:#e8d5a3;
                        margin-bottom:4px;">
                View Route Assignments
            </div>
            <div style="font-size:13px;
                        color:#8ab88a;
                        line-height:1.4;">
                See all routes and
                their assigned buses
            </div>
        </div>
        <div style="font-size:20px;
                    color:#e8d5a3;
                    opacity:0.6;">
            →
        </div>
    </button>
</div>

<div id="routeData" style="display:none;">
    <asp:GridView ID="gvRoutes" runat="server"
        CssClass="data-table"
        AutoGenerateColumns="false"
        EmptyDataText="No routes created yet."
        GridLines="None">
        <Columns>
            <asp:BoundField DataField="RouteID"
                HeaderText="Route ID"/>
            <asp:BoundField DataField="RouteName"
                HeaderText="Name"/>
            <asp:BoundField DataField="StartPoint"
                HeaderText="From"/>
            <asp:BoundField DataField="EndPoint"
                HeaderText="To"/>
            <asp:BoundField DataField="Frequency"
                HeaderText="Frequency"/>
            <asp:BoundField DataField="Status"
                HeaderText="Status"/>
            <asp:BoundField DataField="AssignedBus"
                HeaderText="Bus"/>
        </Columns>
    </asp:GridView>
</div>

</asp:Content>