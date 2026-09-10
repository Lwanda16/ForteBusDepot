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
                Forte Bus Depot — Driver Portal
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
        <div class="pnc-label">Scheduled Trip</div>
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
        <div class="pnc-label">My Fuel History</div>
        <div class="pnc-desc">
            View submitted fuel logs
        </div>
    </div>
</div>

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
    <div id="secTrip" class="portal-section-area" 
         style="display:none;">
        <div class="portal-section">🗺 Scheduled Trip</div>
        <div class="panel">
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Trip Number</label>
                        <asp:TextBox ID="txtTripNo" 
                            runat="server" 
                            placeholder="e.g. Trip 1" />
                    </div>
                    <div class="form-field">
                        <label>Passengers Boarded</label>
                        <asp:TextBox ID="txtBoarded" 
                            runat="server" placeholder="0" />
                    </div>
                    <div class="form-field">
                        <label>Passengers Alighted</label>
                        <asp:TextBox ID="txtAlighted" 
                            runat="server" placeholder="0" />
                    </div>
                    <div class="form-field">
                        <label>Action</label>
                        <asp:DropDownList ID="ddlTripAction" 
                            runat="server">
                            <asp:ListItem>Start Trip</asp:ListItem>
                            <asp:ListItem>End Trip</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnTripAction" runat="server"
                        Text="Submit"
                        CssClass="btn btn-amber"
                        OnClick="btnTripAction_Click" />
                </div>
                <asp:Label ID="lblTripMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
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
                        <asp:DropDownList ID="ddlFuelBus" 
                            runat="server" />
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
        <div class="portal-section">🔧 Report Bus Issue</div>
        <div class="panel">
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Bus Registration</label>
                        <asp:DropDownList ID="ddlMaintBus" 
                            runat="server" />
                    </div>
                    <div class="form-field">
                        <label>Issue Type</label>
                        <asp:DropDownList ID="ddlIssueType" 
                            runat="server">
                            <asp:ListItem>
                                Engine Problem
                            </asp:ListItem>
                            <asp:ListItem>Brake Fault</asp:ListItem>
                            <asp:ListItem>Tyre Damage</asp:ListItem>
                            <asp:ListItem>
                                Electrical Fault
                            </asp:ListItem>
                            <asp:ListItem>Body Damage</asp:ListItem>
                            <asp:ListItem>Other</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Priority</label>
                        <asp:DropDownList ID="ddlIssuePriority" 
                            runat="server">
                            <asp:ListItem>
                                High — Bus cannot operate
                            </asp:ListItem>
                            <asp:ListItem>
                                Medium — Monitor closely
                            </asp:ListItem>
                            <asp:ListItem>
                                Low — Fix at next service
                            </asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Date Noticed</label>
                        <asp:TextBox ID="txtIssueDate" 
                            runat="server" 
                            placeholder="DD/MM/YYYY" />
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnReportIssue" runat="server"
                        Text="Report Issue"
                        CssClass="btn btn-amber"
                        OnClick="btnReportIssue_Click" />
                </div>
                <asp:Label ID="lblIssueMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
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

</asp:Content>