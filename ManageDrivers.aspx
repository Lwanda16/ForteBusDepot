<%@ Page Title="Manage Drivers" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageDrivers.aspx.cs" Inherits="TechGurusGroup13.ManageDrivers" %>

<asp:Content ID="HeadContent" 
    ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" 
    ContentPlaceHolderID="MainContent" runat="server">

    <div class="two-col">

        <!-- REGISTER DRIVER -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    👤 Register New Driver
                </span>
            </div>
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Driver ID</label>
                        <asp:TextBox ID="txtDriverID" runat="server" 
                            placeholder="e.g. D032" />
                    </div>
                    <div class="form-field">
                        <label>Full Name</label>
                        <asp:TextBox ID="txtDriverName" runat="server" 
                            placeholder="First Surname" />
                    </div>
                    <div class="form-field">
                        <label>Licence Code</label>
                        <asp:DropDownList ID="ddlLicence" runat="server">
                            <asp:ListItem>EC</asp:ListItem>
                            <asp:ListItem>EC1</asp:ListItem>
                            <asp:ListItem>C</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Licence Expiry Date</label>
                        <asp:TextBox ID="txtExpiry" runat="server" 
                            placeholder="DD/MM/YYYY" />
                    </div>
                    <div class="form-field">
                        <label>Phone Number</label>
                        <asp:TextBox ID="txtPhone" runat="server" 
                            placeholder="0XX XXX XXXX" />
                    </div>
                    <div class="form-field">
                        <label>Hire Date</label>
                        <asp:TextBox ID="txtHireDate" runat="server" 
                            placeholder="DD/MM/YYYY" />
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnRegDriver" runat="server" 
                        Text="Register Driver" CssClass="btn btn-amber"
                        OnClick="btnRegDriver_Click" />
                    <asp:Button ID="btnClearDriver" runat="server" 
                        Text="Clear" CssClass="btn btn-ghost" />
                </div>
                <asp:Label ID="lblRegMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>

        <!-- ASSIGN DRIVER -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    🔗 Assign Driver to Route
                </span>
            </div>
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
    <label>Select Driver</label>
    <asp:DropDownList ID="ddlDriver" runat="server"/>
</div>
<div class="form-field">
    <label>Assign to Route</label>
    <asp:DropDownList ID="ddlDriverRoute" runat="server"/>
</div>
<div class="form-field">
    <label>Assign Bus</label>
    <asp:DropDownList ID="ddlDriverBus" runat="server"/>
</div>
                    <div class="form-field">
                        <label>Shift Start</label>
                        <asp:TextBox ID="txtShiftStart" runat="server" 
                            placeholder="06:00" />
                    </div>
                    <div class="form-field">
                        <label>Shift End</label>
                        <asp:TextBox ID="txtShiftEnd" runat="server" 
                            placeholder="14:00" />
                    </div>
                    <div class="form-field">
                        <label>Shift Date</label>
                        <asp:TextBox ID="txtShiftDate" runat="server" 
                            placeholder="DD/MM/YYYY" />
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnAssignDriver" runat="server" 
                        Text="Assign Driver" CssClass="btn btn-amber"
                        OnClick="btnAssignDriver_Click" />
                </div>
                <asp:Label ID="lblAssignMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>
    </div>

    <!-- DRIVER REGISTER TABLE -->
<div class="panel">
    <div class="panel-head">
        <span class="panel-title">Driver Register</span>
        <span class="badge badge-green">Live</span>
    </div>
    <asp:GridView ID="gvDrivers" runat="server"
        CssClass="data-table"
        AutoGenerateColumns="false"
        EmptyDataText="No drivers registered yet."
        GridLines="None">
        <Columns>
            <asp:BoundField DataField="DriverID"
                HeaderText="ID"/>
            <asp:BoundField DataField="FullName"
                HeaderText="Full Name"/>
            <asp:BoundField DataField="LicenceCode"
                HeaderText="Licence"/>
            <asp:BoundField DataField="LicenceExpiry"
                HeaderText="Expiry"
                DataFormatString="{0:dd MMM yyyy}"/>
            <asp:BoundField DataField="Phone"
                HeaderText="Phone"/>
            <asp:BoundField DataField="Status"
                HeaderText="Status"/>
        </Columns>
    </asp:GridView>
</div>

</asp:Content>