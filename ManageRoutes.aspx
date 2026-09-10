<%@ Page Title="Manage Routes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageRoutes.aspx.cs" Inherits="TechGurusGroup13.ManageRoutes" %>

<asp:Content ID="HeadContent" 
    ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" 
    ContentPlaceHolderID="MainContent" runat="server">

    <div class="two-col">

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
                    <div class="form-field">
                        <label>Effective Date</label>
                        <asp:TextBox ID="txtEffectiveDate" 
                            runat="server" 
                            placeholder="DD/MM/YYYY" />
                    </div>
                    <div class="form-field">
                        <label>Shift</label>
                        <asp:DropDownList ID="ddlShift" runat="server">
                            <asp:ListItem>06:00 – 14:00</asp:ListItem>
                            <asp:ListItem>14:00 – 22:00</asp:ListItem>
                            <asp:ListItem>Full Day</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnAssignRoute" runat="server" 
                        Text="Assign Route" CssClass="btn btn-amber"
                        OnClick="btnAssignRoute_Click" />
                </div>
                <asp:Label ID="lblAssignMsg" runat="server" 
                    CssClass="success-msg" />
            </div>

            <!-- CURRENT ASSIGNMENTS -->
            <div class="panel-head" style="margin-top:1px;">
                <span class="panel-title">
                    Current Route Assignments
                </span>
            </div>
            <asp:GridView ID="gvRoutes" runat="server"
    CssClass="data-table"
    AutoGenerateColumns="false"
    EmptyDataText="No routes created yet."
    GridLines="None">
    <Columns>
        <asp:BoundField DataField="RouteID" 
            HeaderText="ID" />
        <asp:BoundField DataField="RouteName" 
            HeaderText="Route Name" />
        <asp:BoundField DataField="StartPoint" 
            HeaderText="From" />
        <asp:BoundField DataField="EndPoint" 
            HeaderText="To" />
        <asp:BoundField DataField="TotalStops" 
            HeaderText="Stops" />
        <asp:BoundField DataField="Distance" 
            HeaderText="km" />
        <asp:BoundField DataField="Frequency" 
            HeaderText="Frequency" />
        <asp:BoundField DataField="Status" 
            HeaderText="Status" />
        <asp:BoundField DataField="BusID" 
            HeaderText="Bus" />
    </Columns>
</asp:GridView>
        </div>
    </div>

</asp:Content>