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
            placeholder="e.g. D032"/>
    </div>
    <div class="form-field">
        <label>Identification Type</label>
        <asp:DropDownList ID="ddlDriverIDType" runat="server">
        <asp:ListItem Value="">-- Select Type --</asp:ListItem>
        <asp:ListItem Value="SAID">
            South African ID
        </asp:ListItem>
        <asp:ListItem Value="Passport">
            Passport
        </asp:ListItem>
        </asp:DropDownList>
    </div>

    <div class="form-field">
       <label>ID / Passport Number</label>
       <asp:TextBox ID="txtDriverIDNumber"
        runat="server"
        placeholder="Enter SA ID or passport number"/>
    </div>
    <div class="form-field">
        <label>Full Name</label>
        <asp:TextBox ID="txtDriverName" runat="server"
            placeholder="First Surname"/>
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
            placeholder="YYYY-MM-DD"/>
    </div>
    <div class="form-field">
        <label>Phone Number</label>
        <asp:TextBox ID="txtPhone" runat="server"
            placeholder="0XX XXX XXXX"/>
    </div>
    <div class="form-field">
        <label>Hire Date</label>
        <asp:TextBox ID="txtHireDate" runat="server"
            placeholder="YYYY-MM-DD"/>
    </div>
    <div class="form-field">
        <label>Email Address</label>
        <asp:TextBox ID="txtDriverEmail" runat="server"
            placeholder="driver@email.com"/>
    </div>
    <div class="form-field">
        <label>
            Username
            <span style="font-size:11px;
                         color:#6b7c6b;
                         font-weight:400;">
                (for system login)
            </span>
        </label>
        <asp:TextBox ID="txtDriverUsername"
            runat="server"
            placeholder="e.g. Your"/>
    </div>
</div>

<!-- INFO BOX -->
<div style="background:rgba(28,61,30,0.08);
            border:1px solid rgba(28,61,30,0.2);
            border-radius:10px;
            padding:12px 16px;
            margin-bottom:14px;
            font-size:13px;
            color:#3d5c3f;">
    <strong>ℹ️ Login credentials:</strong>
    The driver will use the username you set here
    to log in. Their default password will be
    <strong>Forte@2026</strong> They can change
    it via the View my Profile page.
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

        <!-- DRIVER LEAVE MANAGEMENT -->
<div class="panel">
    <div class="panel-head">
        <span class="panel-title">
            🏖 Manage Driver Leave
        </span>
    </div>
    <div class="panel-body">
        <div class="form-grid">
            <div class="form-field">
                <label>Select Driver</label>
                <asp:DropDownList ID="ddlLeaveDriver"
                    runat="server"/>
            </div>
            <div class="form-field">
                <label>Leave Type</label>
                <asp:DropDownList ID="ddlLeaveType"
                    runat="server">
                    <asp:ListItem Value="Annual Leave">
                        Annual Leave
                    </asp:ListItem>
                    <asp:ListItem Value="Sick Leave">
                        Sick Leave
                    </asp:ListItem>
                    <asp:ListItem Value="Family Leave">
                        Family Responsibility Leave
                    </asp:ListItem>
                    <asp:ListItem Value="Unpaid Leave">
                        Unpaid Leave
                    </asp:ListItem>
                    <asp:ListItem Value="Other">
                        Other
                    </asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="form-field">
                <label>Leave Start Date</label>
                <asp:TextBox ID="txtLeaveStart"
                    runat="server"
                    placeholder="YYYY-MM-DD"/>
            </div>
            <div class="form-field">
                <label>Leave End Date</label>
                <asp:TextBox ID="txtLeaveEnd"
                    runat="server"
                    placeholder="YYYY-MM-DD"/>
            </div>
        </div>
        <div class="form-field">
            <label>
                Reason
                <span style="font-size:11px;
                             color:#6b7c6b;">
                    (optional)
                </span>
            </label>
            <asp:TextBox ID="txtLeaveReason"
                runat="server"
                TextMode="MultiLine"
                Rows="2"
                MaxLength="300"
                placeholder="Reason for leave..."/>
        </div>

        <asp:Label ID="lblLeaveMsg"
            runat="server"
            CssClass="success-msg"/>

        <div class="form-actions">
            <asp:Button ID="btnGrantLeave"
                runat="server"
                Text="✅ Grant Leave"
                CssClass="btn btn-amber"
                OnClick="btnGrantLeave_Click"/>
        </div>
    </div>
</div>

        <!-- ASSIGN DRIVER -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    🔗 Assign Driver to Route Shift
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
                        <label>Shift Date</label>
                        <asp:TextBox ID="txtShiftDate" runat="server" 
                            placeholder="YYYY-MM-DD" />
                    </div>
                    <div class="form-field">
                        <label>Shift Slot</label>
                        <asp:DropDownList ID="ddlShiftSlot" runat="server">
                            <asp:ListItem Value="">-- Select Shift Slot --</asp:ListItem>
                            <asp:ListItem Value="05:00-13:30">Mon–Fri Morning (05:00 – 13:30)</asp:ListItem>
                            <asp:ListItem Value="13:30-22:00">Mon–Fri Evening (13:30 – 22:00)</asp:ListItem>
                            <asp:ListItem Value="06:00-13:00">Sat Morning (06:00 – 13:00)</asp:ListItem>
                            <asp:ListItem Value="13:00-20:00">Sat Afternoon (13:00 – 20:00)</asp:ListItem>
                            <asp:ListItem Value="07:00-18:00">Sun & Public Holiday (07:00 – 18:00)</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                
                <div style="background:rgba(28,61,30,0.08);border:1px solid rgba(28,61,30,0.2);border-radius:10px;padding:10px 14px;margin-top:12px;font-size:12px;color:#3d5c3f;">
                    💡 <strong>Note:</strong> The driver will be automatically linked to the bus currently assigned to the selected route in <em>Manage Routes</em>.
                </div>

                <div class="form-actions">
                    <asp:Button ID="btnAssignDriver" runat="server" 
                        Text="Assign Shift" CssClass="btn btn-amber"
                        OnClick="btnAssignDriver_Click" />
                </div>
                <asp:Label ID="lblAssignMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>
    </div>

    <!-- DRIVER & LEAVE MODAL BUTTONS -->
<div style="display:flex; gap:16px; margin-top:20px; width:100%;">

    <!-- DRIVER REGISTER BUTTON -->
    <button type="button"
            onclick="openDataModal('👤 Driver Register','driverData')"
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
            👤
        </div>
        <div style="flex:1;">
            <div style="font-size:16px;
                        font-weight:700;
                        color:#e8d5a3;
                        margin-bottom:4px;">
                View Driver Register
            </div>
            <div style="font-size:13px;
                        color:#8ab88a;
                        line-height:1.4;">
                See all registered drivers and their licence details
            </div>
        </div>
        <div style="font-size:20px;
                    color:#e8d5a3;
                    opacity:0.6;">
            →
        </div>
    </button>

    <!-- DRIVER LEAVE RECORDS BUTTON -->
    <button type="button"
            onclick="openDataModal('🏖 Driver Leave Records','leaveData')"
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
            🏖
        </div>
        <div style="flex:1;">
            <div style="font-size:16px;
                        font-weight:700;
                        color:#e8d5a3;
                        margin-bottom:4px;">
                View Driver Leave Records
            </div>
            <div style="font-size:13px;
                        color:#8ab88a;
                        line-height:1.4;">
                See all approved and current leave periods
            </div>
        </div>
        <div style="font-size:20px;
                    color:#e8d5a3;
                    opacity:0.6;">
            →
        </div>
    </button>

</div>

<!-- HIDDEN DATA SOURCES FOR MODALS -->
<div id="driverData" style="display:none;">
    <asp:GridView ID="gvDrivers" runat="server"
        CssClass="data-table"
        AutoGenerateColumns="false"
        EmptyDataText="No drivers registered yet."
        GridLines="None">
        <Columns>
            <asp:BoundField DataField="DriverID" HeaderText="Driver ID"/>
            <asp:BoundField DataField="FullName" HeaderText="Full Name"/>
            <asp:BoundField DataField="LicenceCode" HeaderText="Licence"/>
            <asp:BoundField DataField="LicenceExpiry" HeaderText="Expiry" DataFormatString="{0:dd MMM yyyy}"/>
            <asp:BoundField DataField="Phone" HeaderText="Phone"/>
            <asp:BoundField DataField="Status" HeaderText="Status"/>
        </Columns>
    </asp:GridView>
</div>

<div id="leaveData" style="display:none;">
    <asp:GridView ID="gvLeave" runat="server"
        CssClass="data-table"
        AutoGenerateColumns="false"
        EmptyDataText="No leave records yet."
        GridLines="None"
        OnRowCommand="gvLeave_RowCommand">
        <Columns>
            <asp:BoundField DataField="LeaveID" HeaderText="ID"/>
            <asp:BoundField DataField="DriverID" HeaderText="Driver ID"/>
            <asp:BoundField DataField="FullName" HeaderText="Driver Name"/>
            <asp:BoundField DataField="LeaveType" HeaderText="Leave Type"/>
            <asp:BoundField DataField="LeaveStart" HeaderText="From" DataFormatString="{0:dd MMM yyyy}"/>
            <asp:BoundField DataField="LeaveEnd" HeaderText="To" DataFormatString="{0:dd MMM yyyy}"/>
            <asp:BoundField DataField="Status" HeaderText="Status"/>
            <asp:BoundField DataField="Reason" HeaderText="Reason"/>
            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>
                    <asp:LinkButton
                        ID="btnCancelLeave"
                        runat="server"
                        CommandName="CancelLeave"
                        CommandArgument='<%# Eval("LeaveID") %>'
                        CssClass="btn btn-ghost btn-sm"
                        Visible='<%# Eval("Status").ToString() == "Approved" %>'
                        OnClientClick="return confirm('Cancel this leave?');">
                        ✕ Cancel Leave
                    </asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</div>

</asp:Content>