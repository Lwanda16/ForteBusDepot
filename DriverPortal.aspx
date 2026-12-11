<%@ Page Title="Driver Portal" Language="C#" MasterPageFile="~/PortalMaster.Master" AutoEventWireup="true" CodeBehind="DriverPortal.aspx.cs" Inherits="TechGurusGroup13.DriverPortal" %>

<asp:Content ID="HeadContent" 
    ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" 
    ContentPlaceHolderID="MainContent" runat="server">

    <!-- HERO -->
    <div class="portal-hero">
        <div class="portal-hero-left">
            <div class="portal-hero-title">
                Welcome, 
                <asp:Label ID="lblDriverName" runat="server" />
            </div>
            <div class="portal-hero-sub">
                Forte Bus Depot  Driver Portal
            </div>
        </div>
        <div class="portal-hero-icon"></div>
    </div>

    <!-- NAV CARDS -->
    <div class="portal-nav-grid">
    <div class="portal-nav-card"
         onclick="showSection('secShift', this)">
        <div class="pnc-icon">📅</div>
        <div class="pnc-label">View Assigned Route</div>
        <div class="pnc-desc">
            See your route and schedule
        </div>
    </div>
    <div class="portal-nav-card"
         onclick="showSection('secBus', this)">
        <div class="pnc-icon">🚌</div>
        <div class="pnc-label">View Assigned Bus</div>
        <div class="pnc-desc">
            Check your bus details
        </div>
    </div>
    <div class="portal-nav-card"
         onclick="showSection('secTrip', this)">
        <div class="pnc-icon">🗺</div>
        <div class="pnc-label">View Scheduled Trip</div>
        <div class="pnc-desc">
            Start or end your trip
        </div>
    </div>
    <div class="portal-nav-card"
         onclick="showSection('secFuel', this)">
        <div class="pnc-icon">⛽</div>
        <div class="pnc-label">Submit Fuel Log</div>
        <div class="pnc-desc">
            Log your fuel fill-up
        </div>
    </div>
    <div class="portal-nav-card"
         onclick="showSection('secMaint', this)">
        <div class="pnc-icon">🔧</div>
        <div class="pnc-label">Report Issue</div>
        <div class="pnc-desc">
            Report a bus fault
        </div>
    </div>
    <div class="portal-nav-card"
         onclick="showSection('secFuelHistory', this)">
        <div class="pnc-icon">📋</div>
        <div class="pnc-label">View My Fuel Log History</div>
        <div class="pnc-desc">
            View submitted fuel logs
        </div>
    </div>
    <div class="portal-nav-card"
     onclick="showSection('secVerify',this)">
    <div class="pnc-icon">🎫</div>
    <div class="pnc-label">Verify Ticket</div>
    <div class="pnc-desc">
        Scan or enter passenger ticket number
    </div>
</div>
</div>

    <!-- SERVICE ALERTS FOR DRIVER -->
<asp:Repeater ID="rptDriverAlerts"
    runat="server">
    <ItemTemplate>
        <div class="alert-strip alert-strip-red"
             style="margin-bottom:8px;">
            <strong>
                <%# Eval("AlertType") %>
            </strong>
            — Route
            <strong><%# Eval("RouteID") %></strong>:
            <%# Eval("AlertMessage") %>
        </div>
    </ItemTemplate>
</asp:Repeater>
<asp:Label ID="lblNoDriverAlerts"
    runat="server" Visible="false">
    <div class="alert-strip alert-strip-green"
         style="margin-bottom:8px;">
        ✅ No service disruptions today.
    </div>
</asp:Label>

    <!-- SECTION: ASSIGNED ROUTE -->
    <div id="secShift" class="portal-section-area">
        <div class="portal-section">📅 My Shift Today</div>
        <div class="panel">
            <div class="panel-body">
                <asp:Label ID="lblNoShift" runat="server"
                    Text="No shift assigned yet. 
                          Contact your System Administrator."
                    style="color:#6b7c6b;font-size:14px;" />
                <asp:GridView ID="gvShift" runat="server"
                    CssClass="data-table"
                    AutoGenerateColumns="false"
                    Visible="false"
                    GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="RouteID"   
                            HeaderText="Route" />
                        <asp:BoundField DataField="ShiftDate" 
                            HeaderText="Date"
                            DataFormatString="{0:dd MMM yyyy}"/>
                        <asp:BoundField DataField="ShiftStart"
                            HeaderText="Start" />
                        <asp:BoundField DataField="ShiftEnd"  
                            HeaderText="End" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- SECTION: ASSIGNED BUS -->
    <div id="secBus" class="portal-section-area" 
         style="display:none;">
        <div class="portal-section">🚌 My Assigned Bus</div>
        <div class="panel">
            <div class="panel-body">
                <asp:Label ID="lblNoBus" runat="server"
                    Text="No bus assigned yet."
                    style="color:#6b7c6b;font-size:14px;" />
                <asp:GridView ID="gvBus" runat="server"
                    CssClass="data-table"
                    AutoGenerateColumns="false"
                    Visible="false"
                    GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="BusID"    
                            HeaderText="Reg No." />
                        <asp:BoundField DataField="Make"     
                            HeaderText="Make" />
                        <asp:BoundField DataField="Model"    
                            HeaderText="Model" />
                        <asp:BoundField DataField="Year"     
                            HeaderText="Year" />
                        <asp:BoundField DataField="Capacity" 
                            HeaderText="Capacity" />
                        <asp:BoundField DataField="Status"   
                            HeaderText="Status" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- SECTION: SCHEDULED TRIP -->
    <asp:HiddenField ID="hfTripOpen" runat="server" Value="0"/>

<div id="secTrip" class="portal-section-area" style="display:none;">
    <div class="portal-section">🗺 View Scheduled Trip</div>

    <asp:Label ID="lblTripMsg" runat="server" CssClass="success-msg"
        style="display:block;margin-bottom:12px;"/>

    <!-- START A TRIP -->
    <asp:Panel ID="pnlTripStart" runat="server">
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">Start a Trip</span>
            </div>
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Today's Shift</label>
                        <asp:DropDownList ID="ddlTripShift" runat="server"/>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnStartTrip" runat="server"
                        Text="▶ Start Trip" CssClass="btn btn-amber"
                        OnClick="btnStartTrip_Click"/>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- END THE TRIP -->
    <asp:Panel ID="pnlTripActive" runat="server" Visible="false">
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">Trip In Progress</span>
            </div>
            <div class="panel-body">
                <div style="font-weight:700;color:#1C3D1E;margin-bottom:14px;">
                    <asp:Label ID="lblActiveTrip" runat="server"/>
                </div>
                <div class="form-field">
                    <label>Passengers boarded this trip</label>
                    <asp:TextBox ID="txtTripPassengers" runat="server"
                        placeholder="e.g. 42"/>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnEndTrip" runat="server"
                        Text="■ End Trip" CssClass="btn btn-amber"
                        OnClick="btnEndTrip_Click"/>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- TODAY'S TRIPS -->
    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">My Trips Today</span>
            <span class="badge badge-green">Live</span>
        </div>
        <asp:GridView ID="gvTrips" runat="server" CssClass="data-table"
            AutoGenerateColumns="false" GridLines="None"
            EmptyDataText="No trips started today.">
            <Columns>
                <asp:BoundField DataField="RouteID" HeaderText="Route"/>
                <asp:BoundField DataField="TripNumber" HeaderText="Trip"/>
                <asp:BoundField DataField="StartTime" HeaderText="Started"
                    DataFormatString="{0:HH:mm}"/>
                <asp:BoundField DataField="EndTime" HeaderText="Ended"
                    DataFormatString="{0:HH:mm}" NullDisplayText="-"/>
                <asp:BoundField DataField="PassengersBoarded"
                    HeaderText="Passengers"/>
                <asp:BoundField DataField="Status" HeaderText="Status"/>
            </Columns>
        </asp:GridView>
    </div>
</div>

    <!-- SECTION: FUEL LOG -->
    <div id="secFuel" class="portal-section-area" 
         style="display:none;">
        <div class="portal-section">⛽ Submit Fuel Log</div>
        <div class="panel">
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
    <label>Bus Registration</label>
    <asp:TextBox ID="txtFuelBus" runat="server" ReadOnly="true" 
        style="background:rgba(28,61,30,0.06); font-weight:700; color:#1C3D1E;" />
</div>
                    <div class="form-field">
                        <label>Litres Filled</label>
                        <asp:TextBox ID="txtLitres" 
                            runat="server" 
                            placeholder="0.0" />
                    </div>
                    <div class="form-field">
                        <label>Cost per Litre (R)</label>
                        <asp:TextBox ID="txtCostPerLitre" 
                            runat="server" 
                            placeholder="0.00" />
                    </div>
                    <div class="form-field">
                        <label>Odometer Reading (km)</label>
                        <asp:TextBox ID="txtOdometer" 
                            runat="server" 
                            placeholder="0" />
                    </div>
                    <div class="form-field">
                        <label>Fuel Station Name</label>
                        <asp:TextBox ID="txtStation" 
                            runat="server" 
                            placeholder="Station name" />
                    </div>
                    <div class="form-field">
                        <label>Date</label>
                        <asp:TextBox ID="txtFuelDate" 
                            runat="server" 
                            placeholder="DD/MM/YYYY" />
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnLogFuel" runat="server"
                        Text="Submit Fuel Log"
                        CssClass="btn btn-amber"
                        OnClick="btnLogFuel_Click" />
                </div>
                <asp:Label ID="lblFuelMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>
    </div>

    <!-- SECTION: REPORT ISSUE -->
    <div id="secMaint" class="portal-section-area"
     style="display:none;">
    <div class="portal-section">
        🔧 Report Bus Issue
    </div>
    <div class="panel">
        <div class="panel-body">
            <div class="form-grid">
                <div class="form-field">
    <label>Bus Registration</label>
    <asp:TextBox ID="txtMaintBus" runat="server" ReadOnly="true" 
        style="background:rgba(28,61,30,0.06); font-weight:700; color:#1C3D1E;" />
</div>
                <div class="form-field">
                    <label>Issue Type</label>
                    <asp:DropDownList ID="ddlIssueType"
                        runat="server">
                        <asp:ListItem>
                            Engine Problem
                        </asp:ListItem>
                        <asp:ListItem>
                            Brake Fault
                        </asp:ListItem>
                        <asp:ListItem>
                            Tyre Damage
                        </asp:ListItem>
                        <asp:ListItem>
                            Electrical Fault
                        </asp:ListItem>
                        <asp:ListItem>
                            Body Damage
                        </asp:ListItem>
                        <asp:ListItem>Other</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-field">
                    <label>Priority</label>
                    <asp:DropDownList
                        ID="ddlIssuePriority"
                        runat="server">
                        <asp:ListItem Value="High">
                            High — Bus cannot operate
                        </asp:ListItem>
                        <asp:ListItem Value="Medium">
                            Medium — Monitor closely
                        </asp:ListItem>
                        <asp:ListItem Value="Low">
                            Low — Fix at next service
                        </asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-field">
                    <label>Date Noticed</label>
                    <asp:TextBox ID="txtIssueDate"
                        runat="server"
                        placeholder="YYYY-MM-DD"/>
                </div>
            </div>
            <div class="form-field">
                <label>
                    Notes
                    <span style="font-size:11px;
                                 color:#6b7c6b;">
                        (optional)
                    </span>
                </label>
                <asp:TextBox ID="txtIssueNotes"
                    runat="server"
                    TextMode="MultiLine"
                    Rows="3"
                    MaxLength="500"
                    placeholder="Describe what you noticed..."/>
            </div>
            <div class="form-actions">
                <asp:Button ID="btnReportIssue"
                    runat="server"
                    Text="Report Issue"
                    CssClass="btn btn-amber"
                    OnClick="btnReportIssue_Click"/>
            </div>
            <asp:Label ID="lblIssueMsg"
                runat="server"
                CssClass="success-msg"/>
        </div>
    </div>

    <!-- DRIVER'S REPORTED ISSUES -->
    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">
                My Reported Issues
            </span>
        </div>
        <asp:GridView ID="gvMyIssues"
            runat="server"
            CssClass="data-table"
            AutoGenerateColumns="false"
            EmptyDataText="No issues reported yet."
            GridLines="None">
            <Columns>
                <asp:BoundField DataField="BusID"
                    HeaderText="Bus"/>
                <asp:BoundField DataField="IssueType"
                    HeaderText="Issue"/>
                <asp:BoundField DataField="Priority"
                    HeaderText="Priority"/>
                <asp:BoundField DataField="DateReported"
                    HeaderText="Date"
                    DataFormatString="{0:dd MMM yyyy}"/>
                <asp:BoundField DataField="Status"
                    HeaderText="Status"/>
                <asp:BoundField DataField="Notes"
                    HeaderText="Notes"/>
            </Columns>
        </asp:GridView>
    </div>
</div>

    <!-- SECTION: FUEL HISTORY -->
    <div id="secFuelHistory" class="portal-section-area" 
         style="display:none;">
        <div class="portal-section">📋 My Fuel Log History</div>
        <div class="panel">
            <asp:GridView ID="gvFuelHistory" runat="server"
                CssClass="data-table"
                AutoGenerateColumns="false"
                EmptyDataText="No fuel logs submitted yet."
                GridLines="None">
                <Columns>
                    <asp:BoundField DataField="BusID"       
                        HeaderText="Bus" />
                    <asp:BoundField DataField="FuelDate"    
                        HeaderText="Date"
                        DataFormatString="{0:dd MMM yyyy}" />
                    <asp:BoundField DataField="LitresFilled"   
                        HeaderText="Litres" />
                    <asp:BoundField DataField="CostPerLitre"   
                        HeaderText="Cost/L" 
                        DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="StationName" 
                        HeaderText="Station" />
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <script>
        var currentSection = 'secShift';

        function showSection(id, clickedCard) {
            // Hide all sections
            document.querySelectorAll('.portal-section-area')
                .forEach(function (s) {
                    s.style.display = 'none';
                });

            // Remove active from all cards
            document.querySelectorAll('.portal-nav-card')
                .forEach(function (c) {
                    c.classList.remove('active');
                });

            // Show selected section
            document.getElementById(id).style.display = 'block';

            // Highlight clicked card
            if (clickedCard) {
                clickedCard.classList.add('active');
            }

            currentSection = id;

            // Smooth scroll to section
            document.getElementById(id).scrollIntoView(
                { behavior: 'smooth', block: 'start' });
        }

        window.onload = function () {
            // Highlight first card and show first section
            var firstCard = document.querySelector(
                '.portal-nav-card');
            showSection('secShift', firstCard);
        };
    </script>

<script>
    window.addEventListener('load', function () {
        var hf = document.getElementById('<%= hfTripOpen.ClientID %>');
    if (hf && hf.value === '1') {
        var card = document.querySelector('.portal-nav-card[onclick*="secTrip"]');
        showSection('secTrip', card);
        hf.value = '0';
    }
});
</script>
    <!-- ══ SECTION: VERIFY TICKET ════════════════════════ -->
<div id="secVerify" class="portal-section-area"
     style="display:none;">
    <div class="portal-section">
        🎫 Verify Passenger Ticket
    </div>

    <div class="panel" style="max-width:600px;">
        <div class="panel-head">
            <span class="panel-title">
                Enter Ticket Number
            </span>
        </div>
        <div class="panel-body">
            <div class="form-field">
                <label>Ticket Number</label>
                <asp:TextBox ID="txtVerifyTicket"
                    runat="server"
                    placeholder="e.g. TKT-202608141042"
                    style="text-transform:uppercase;
                           font-family:monospace;
                           letter-spacing:1px;"/>
            </div>
            <div class="form-actions">
                <asp:Button ID="btnVerifyTicket"
                    runat="server"
                    Text="🔍 Verify Ticket"
                    CssClass="btn btn-amber"
                    OnClick="btnVerifyTicket_Click"/>
            </div>
            <asp:Label ID="lblVerifyErr"
                runat="server"
                CssClass="login-error"/>
        </div>
    </div>

    <!-- VERIFICATION RESULT -->
    <asp:Panel ID="pnlVerifyResult"
        runat="server" Visible="false">
        <div class="panel" style="max-width:600px;">
            <div class="panel-head">
                <span class="panel-title">
                    Verification Result
                </span>
            </div>
            <div class="panel-body">

                <!-- VALID TICKET -->
                <asp:Panel ID="pnlTicketValid"
                    runat="server" Visible="false">
                    <div style="background:rgba(28,61,30,0.08);
                                border:2px solid #1C3D1E;
                                border-radius:12px;
                                padding:20px 24px;
                                margin-bottom:16px;">
                        <div style="font-size:18px;
                                    font-weight:800;
                                    color:#1C3D1E;
                                    margin-bottom:14px;">
                            ✅ Valid Ticket
                        </div>
                        <div class="report-row">
                            <span class="report-key">
                                Ticket No.
                            </span>
                            <span class="report-val"
                                  style="font-family:
                                         monospace;">
                                <asp:Label
                                    ID="lblVTicketID"
                                    runat="server"/>
                            </span>
                        </div>
                        <div class="report-row">
                            <span class="report-key">
                                Passenger
                            </span>
                            <span class="report-val">
                                <asp:Label
                                    ID="lblVPassenger"
                                    runat="server"/>
                            </span>
                        </div>
                        <div class="report-row">
                            <span class="report-key">
                                Route
                            </span>
                            <span class="report-val">
                                <asp:Label
                                    ID="lblVRoute"
                                    runat="server"/>
                            </span>
                        </div>
                        <div class="report-row">
                            <span class="report-key">
                                Ticket Type
                            </span>
                            <span class="report-val">
                                <asp:Label
                                    ID="lblVType"
                                    runat="server"/>
                            </span>
                        </div>
                        <div class="report-row">
                            <span class="report-key">
                                Payment
                            </span>
                            <span class="report-val">
                                <asp:Label
                                    ID="lblVPayment"
                                    runat="server"/>
                            </span>
                        </div>
                        <div class="report-row">
                            <span class="report-key">
                                Fare
                            </span>
                            <span class="report-val"
                                  style="color:#D4A017;
                                         font-weight:800;">
                                R<asp:Label
                                    ID="lblVFare"
                                    runat="server"/>
                            </span>
                        </div>
                        <div class="report-row">
                            <span class="report-key">
                                Issued
                            </span>
                            <span class="report-val">
                                <asp:Label
                                    ID="lblVIssued"
                                    runat="server"/>
                            </span>
                        </div>
                    </div>
                    <asp:Button ID="btnMarkUsed"
                        runat="server"
                        Text="✅ Mark as Boarded — Allow Passenger"
                        CssClass="btn btn-amber"
                        style="width:100%;"
                        OnClick="btnMarkUsed_Click"/>
                </asp:Panel>

                <!-- ALREADY USED -->
                <asp:Panel ID="pnlTicketUsed"
                    runat="server" Visible="false">
                    <div style="background:rgba(139,32,32,0.08);
                                border:2px solid #8B2020;
                                border-radius:12px;
                                padding:20px 24px;">
                        <div style="font-size:18px;
                                    font-weight:800;
                                    color:#8B2020;
                                    margin-bottom:14px;">
                            ⚠️ Ticket Already Used
                        </div>
                        <div class="report-row">
                            <span class="report-key">
                                Ticket No.
                            </span>
                            <span class="report-val"
                                  style="font-family:
                                         monospace;">
                                <asp:Label
                                    ID="lblUTicketID"
                                    runat="server"/>
                            </span>
                        </div>
                        <div class="report-row">
                            <span class="report-key">
                                Passenger
                            </span>
                            <span class="report-val">
                                <asp:Label
                                    ID="lblUPassenger"
                                    runat="server"/>
                            </span>
                        </div>
                        <div class="report-row">
                            <span class="report-key">
                                Used On
                            </span>
                            <span class="report-val"
                                  style="color:#8B2020;">
                                <asp:Label
                                    ID="lblUUsedOn"
                                    runat="server"/>
                            </span>
                        </div>
                        <div class="report-row">
                            <span class="report-key">
                                Verified By
                            </span>
                            <span class="report-val">
                                <asp:Label
                                    ID="lblUDriver"
                                    runat="server"/>
                            </span>
                        </div>
                        <div style="margin-top:16px;
                                    font-size:13px;
                                    color:#8B2020;
                                    font-weight:600;">
                            ❌ Do not allow this
                            passenger to board.
                        </div>
                    </div>
                </asp:Panel>

                <!-- NOT FOUND -->
                <asp:Panel ID="pnlTicketNotFound"
                    runat="server" Visible="false">
                    <div style="background:rgba(139,32,32,0.08);
                                border:2px solid #8B2020;
                                border-radius:12px;
                                padding:20px 24px;">
                        <div style="font-size:18px;
                                    font-weight:800;
                                    color:#8B2020;
                                    margin-bottom:10px;">
                            ❌ Ticket Not Found
                        </div>
                        <div style="font-size:14px;
                                    color:#8B2020;">
                            No ticket with this number
                            exists in the system.
                            Do not allow boarding.
                        </div>
                    </div>
                </asp:Panel>

                <!-- BOARDED CONFIRMED -->
                <asp:Panel ID="pnlBoardConfirmed"
                    runat="server" Visible="false">
                    <div style="background:rgba(28,61,30,0.08);
                                border:2px solid #1C3D1E;
                                border-radius:12px;
                                padding:24px;
                                text-align:center;">
                        <div style="font-size:40px;
                                    margin-bottom:10px;">
                            ✅
                        </div>
                        <div style="font-size:18px;
                                    font-weight:800;
                                    color:#1C3D1E;
                                    margin-bottom:8px;">
                            Passenger Boarded
                        </div>
                        <asp:Label
                            ID="lblBoardMsg"
                            runat="server"
                            style="font-size:14px;
                                   color:#3d5c3f;
                                   display:block;"/>
                        <asp:Button
                            ID="btnVerifyAnother"
                            runat="server"
                            Text="Verify Another Ticket"
                            CssClass="btn btn-amber"
                            style="margin-top:16px;"
                            OnClick="btnVerifyAnother_Click"/>
                    </div>
                </asp:Panel>

            </div>
        </div>
    </asp:Panel>

    <!-- VERIFIED TICKETS LOG TODAY -->
    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">
                Tickets Verified Today
            </span>
            <span class="badge badge-green">Live</span>
        </div>
        <asp:GridView ID="gvVerifiedToday"
            runat="server"
            CssClass="data-table"
            AutoGenerateColumns="false"
            EmptyDataText="No tickets verified yet today."
            GridLines="None">
            <Columns>
                <asp:BoundField DataField="TicketID"
                    HeaderText="Ticket No."/>
                <asp:BoundField
                    DataField="PassengerName"
                    HeaderText="Passenger"/>
                <asp:BoundField DataField="RouteID"
                    HeaderText="Route"/>
                <asp:BoundField DataField="UsedOn"
                    HeaderText="Boarded At"
                    DataFormatString="{0:HH:mm}"/>
            </Columns>
        </asp:GridView>
    </div>
</div>

</asp:Content>