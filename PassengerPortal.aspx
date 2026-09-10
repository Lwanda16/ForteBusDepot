<%@ Page Title="Passenger Portal" Language="C#" MasterPageFile="~/PortalMaster.Master" AutoEventWireup="true" CodeBehind="PassengerPortal.aspx.cs" Inherits="TechGurusGroup13.PassengerPortal" %>

<asp:Content ID="HeadContent" 
    ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" 
    ContentPlaceHolderID="MainContent" runat="server">

    <!-- HERO BANNER -->
    <div class="portal-hero">
        <div class="portal-hero-left">
            <div class="portal-hero-title">
                Welcome, 
                <asp:Label ID="lblPassName" runat="server" />
            </div>
            <div class="portal-hero-sub">
                Forte Bus Depot — Passenger Portal
            </div>
        </div>
        <div class="portal-hero-icon"></div>
    </div>

    <!-- NAV CARDS -->
    <div class="portal-nav-grid">
    <div class="portal-nav-card"
         onclick="showSection('secSearch', this)">
        <div class="pnc-icon">🔍</div>
        <div class="pnc-label">Search Routes</div>
        <div class="pnc-desc">
            Find your route and check times
        </div>
    </div>
    <div class="portal-nav-card"
         onclick="showSection('secBuses', this)">
        <div class="pnc-icon">🚌</div>
        <div class="pnc-label">View Available Buses</div>
        <div class="pnc-desc">
            See which buses are running today
        </div>
    </div>
    <div class="portal-nav-card"
         onclick="showSection('secSeats', this)">
        <div class="pnc-icon">💺</div>
        <div class="pnc-label">Check Seat Availability</div>
        <div class="pnc-desc">
            Check how full your route is
        </div>
    </div>
    <div class="portal-nav-card"
         onclick="showSection('secBook', this)">
        <div class="pnc-icon">🎟</div>
        <div class="pnc-label">Book Ticket</div>
        <div class="pnc-desc">
            Purchase your ticket online
        </div>
    </div>
    <div class="portal-nav-card"
         onclick="showSection('secBookings', this)">
        <div class="pnc-icon">📋</div>
        <div class="pnc-label">My Bookings</div>
        <div class="pnc-desc">
            View your ticket history
        </div>
    </div>
    <div class="portal-nav-card"
         onclick="showSection('secAlerts', this)">
        <div class="pnc-icon">🔔</div>
        <div class="pnc-label">Service Alerts</div>
        <div class="pnc-desc">
            Check for delays and disruptions
        </div>
    </div>
</div>

    <!-- SECTION: SERVICE ALERTS (shown by default) -->
    <asp:Repeater ID="rptAlerts" runat="server">
    <ItemTemplate>
        <div class="alert-strip alert-strip-red">
            🔴 Bus <%# Eval("BusID") %> 
            (Route <%# Eval("RouteID") %>) — 
            <%# Eval("Status") %> — 
            Service may be affected.
        </div>
    </ItemTemplate>
</asp:Repeater>
<asp:Label ID="lblNoAlerts" runat="server"
    Visible="false">
    <div class="alert-strip alert-strip-green">
        ✅ All services running normally. No disruptions.
    </div>
</asp:Label>

    <!-- SECTION: SEARCH ROUTES -->
    <div id="secSearch" class="portal-section-area" 
         style="display:none;">
        <div class="portal-section">🔍 Search Routes</div>
        <div class="panel">
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>From (Origin Stop)</label>
                        <asp:TextBox ID="txtFrom" runat="server" 
                            placeholder="e.g. Central Station" />
                    </div>
                    <div class="form-field">
                        <label>To (Destination Stop)</label>
                        <asp:TextBox ID="txtTo" runat="server" 
                            placeholder="e.g. Harbour Gate" />
                    </div>
                    <div class="form-field">
                        <label>Travel Date</label>
                        <asp:TextBox ID="txtTravelDate" 
                            runat="server" 
                            placeholder="DD/MM/YYYY" />
                    </div>
                    <div class="form-field">
                        <label>Preferred Time</label>
                        <asp:DropDownList ID="ddlTime" runat="server">
                            <asp:ListItem>Any time</asp:ListItem>
                            <asp:ListItem>Morning (06:00–10:00)</asp:ListItem>
                            <asp:ListItem>Midday (10:00–14:00)</asp:ListItem>
                            <asp:ListItem>Afternoon (14:00–18:00)</asp:ListItem>
                            <asp:ListItem>Evening (18:00–22:00)</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnSearch" runat="server" 
                        Text="Search Routes" 
                        CssClass="btn btn-amber"
                        OnClick="btnSearch_Click" />
                </div>
                <asp:Label ID="lblSearchMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>

        <!-- ROUTE TIMETABLE -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">Route Timetable</span>
            </div>
            <asp:GridView ID="gvTimetable" runat="server"
    CssClass="timetable-table"
    AutoGenerateColumns="false"
    EmptyDataText="No routes created yet."
    GridLines="None">
    <Columns>
        <asp:BoundField DataField="RouteID"   
            HeaderText="Route" />
        <asp:BoundField DataField="RouteName" 
            HeaderText="Name" />
        <asp:BoundField DataField="StartPoint"
            HeaderText="From" />
        <asp:BoundField DataField="EndPoint"  
            HeaderText="To" />
        <asp:BoundField DataField="Frequency" 
            HeaderText="Frequency" />
        <asp:BoundField DataField="Status"    
            HeaderText="Status" />
    </Columns>
</asp:GridView>
        </div>
    </div>

    <!-- SECTION: AVAILABLE BUSES -->
    <div id="secBuses" class="portal-section-area" 
         style="display:none;">
        <div class="portal-section">🚌 Available Buses Today</div>
        <div class="panel">
            <asp:GridView ID="gvBuses" runat="server"
    CssClass="timetable-table"
    AutoGenerateColumns="false"
    EmptyDataText="No buses available right now."
    GridLines="None">
    <Columns>
        <asp:BoundField DataField="BusID"    
            HeaderText="Bus" />
        <asp:BoundField DataField="Make"     
            HeaderText="Make" />
        <asp:BoundField DataField="Model"    
            HeaderText="Model" />
        <asp:BoundField DataField="Capacity" 
            HeaderText="Capacity" />
        <asp:BoundField DataField="RouteID"  
            HeaderText="Route" />
        <asp:BoundField DataField="Status"   
            HeaderText="Status" />
    </Columns>
</asp:GridView>
        </div>
    </div>

    <!-- SECTION: SEAT AVAILABILITY -->
    <div id="secSeats" class="portal-section-area" 
         style="display:none;">
        <div class="portal-section">💺 Check Seat Availability</div>
        <div class="panel">
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Select Route</label>
                        <asp:DropDownList ID="ddlSeatRoute" 
                            runat="server">
                            <asp:ListItem>R01 Town–Harbour</asp:ListItem>
                            <asp:ListItem>R02 West Loop</asp:ListItem>
                            <asp:ListItem>R03 Industrial</asp:ListItem>
                            <asp:ListItem>R04 East Suburbs</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Departure Time</label>
                        <asp:DropDownList ID="ddlDeparture" 
                            runat="server">
                            <asp:ListItem>06:00</asp:ListItem>
                            <asp:ListItem>06:30</asp:ListItem>
                            <asp:ListItem>07:00</asp:ListItem>
                            <asp:ListItem>07:30</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnCheckSeats" runat="server"
                        Text="Check Availability"
                        CssClass="btn btn-amber"
                        OnClick="btnCheckSeats_Click" />
                </div>
                <asp:Label ID="lblSeatsMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>
    </div>

    <!-- SECTION: BOOK TICKET -->
    <div id="secBook" class="portal-section-area" 
         style="display:none;">
        <div class="portal-section">🎟 Book Ticket</div>
        <div class="panel">
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Select Route</label>
                        <asp:DropDownList ID="ddlBookRoute" 
                            runat="server">
                            <asp:ListItem>
                                R01 Town–Harbour (R5.00)
                            </asp:ListItem>
                            <asp:ListItem>
                                R02 West Loop (R6.00)
                            </asp:ListItem>
                            <asp:ListItem>
                                R03 Industrial (R5.00)
                            </asp:ListItem>
                            <asp:ListItem>
                                R04 East Suburbs (R6.00)
                            </asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Ticket Type</label>
                        <asp:DropDownList ID="ddlTicketType" 
                            runat="server">
                            <asp:ListItem>Single</asp:ListItem>
                            <asp:ListItem>Return</asp:ListItem>
                            <asp:ListItem>Day Pass</asp:ListItem>
                            <asp:ListItem>Weekly Pass</asp:ListItem>
                            <asp:ListItem>Monthly Pass</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Origin Stop</label>
                        <asp:TextBox ID="txtOrigin" runat="server" 
                            placeholder="Where are you getting on?" />
                    </div>
                    <div class="form-field">
                        <label>Destination Stop</label>
                        <asp:TextBox ID="txtDestination" 
                            runat="server"
                            placeholder="Where are you going?" />
                    </div>
                    <div class="form-field">
                        <label>Payment Method</label>
                        <asp:DropDownList ID="ddlPayment" 
                            runat="server">
                            <asp:ListItem>Cash</asp:ListItem>
                            <asp:ListItem>Card</asp:ListItem>
                            <asp:ListItem>Mobile</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Travel Date</label>
                        <asp:TextBox ID="txtBookDate" runat="server" 
                            placeholder="DD/MM/YYYY" />
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnBookTicket" runat="server"
                        Text="Book Ticket"
                        CssClass="btn btn-amber"
                        OnClick="btnBookTicket_Click" />
                    <asp:Button ID="btnClearBook" runat="server"
                        Text="Clear"
                        CssClass="btn btn-ghost" />
                </div>
                <asp:Label ID="lblBookMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>
    </div>

    <!-- SECTION: MY BOOKINGS -->
    <div id="secBookings" class="portal-section-area" 
         style="display:none;">
        <div class="portal-section">📋 My Bookings</div>
        <div class="panel">
            <asp:GridView ID="gvMyBookings" runat="server"
    CssClass="timetable-table"
    AutoGenerateColumns="false"
    EmptyDataText="No bookings yet. Book your first ticket above."
    GridLines="None">
    <Columns>
        <asp:BoundField DataField="TicketID"    
            HeaderText="Ticket No." />
        <asp:BoundField DataField="RouteID"     
            HeaderText="Route" />
        <asp:BoundField DataField="TicketType"  
            HeaderText="Type" />
        <asp:BoundField DataField="Fare"        
            HeaderText="Fare (R)"
            DataFormatString="{0:N2}" />
        <asp:BoundField DataField="OriginStop"  
            HeaderText="From" />
        <asp:BoundField DataField="IssueDateTime"
            HeaderText="Date"
            DataFormatString="{0:dd MMM yyyy HH:mm}" />
    </Columns>
</asp:GridView>
        </div>
    </div>

    <!-- JAVASCRIPT — section switcher -->
    <script>
        function showSection(id, clickedCard) {
            document.querySelectorAll('.portal-section-area')
                .forEach(function (s) {
                    s.style.display = 'none';
                });

            document.querySelectorAll('.portal-nav-card')
                .forEach(function (c) {
                    c.classList.remove('active');
                });

            document.getElementById(id).style.display = 'block';

            if (clickedCard) {
                clickedCard.classList.add('active');
            }

            document.getElementById(id).scrollIntoView(
                { behavior: 'smooth', block: 'start' });
        }

        window.onload = function () {
            var firstCard = document.querySelector(
                '.portal-nav-card');
            showSection('secAlerts', firstCard);
        };
    </script>

</asp:Content>
