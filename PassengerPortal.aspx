<%@ Page Title="Passenger Portal" Language="C#" MasterPageFile="~/PortalMaster.Master" AutoEventWireup="true" CodeBehind="PassengerPortal.aspx.cs" Inherits="TechGurusGroup13.PassengerPortal" %>

<asp:Content ID="HeadContent"
    ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent" runat="server">

<asp:HiddenField ID="hfActiveSection"
    runat="server" Value="secAlerts"/>
<asp:HiddenField ID="hfOpenModal"
    runat="server" Value=""/>

    <!-- HERO -->
    <div class="portal-hero">
        <div class="portal-hero-left">
            <div class="portal-hero-title">
                Welcome,
                <asp:Label ID="lblPassName" runat="server"/>
            </div>
            <div class="portal-hero-sub">
                Forte Bus Depot  Passenger Portal
            </div>
        </div>
        <div class="portal-hero-icon"></div>
    </div>

    <!-- NAV CARDS -->
    <div class="portal-nav-grid">
        <div class="portal-nav-card"
             onclick="showSection('secSearch',this)">
            <div class="pnc-icon">🔍</div>
            <div class="pnc-label">Search Routes</div>
            <div class="pnc-desc">
                Find your route and check times
            </div>
        </div>
        <div class="portal-nav-card"
             onclick="showSection('secBuses',this)">
            <div class="pnc-icon">🚌</div>
            <div class="pnc-label">View Available Buses</div>
            <div class="pnc-desc">
                See which buses are running today
            </div>
        </div>
        <div class="portal-nav-card"
             onclick="showSection('secSeats',this)">
            <div class="pnc-icon">💺</div>
            <div class="pnc-label">Check Seat Availability</div>
            <div class="pnc-desc">
                Check how full your route is
            </div>
        </div>
        <div class="portal-nav-card"
             onclick="showSection('secBook',this)">
            <div class="pnc-icon">🎟</div>
            <div class="pnc-label">Book Ticket</div>
            <div class="pnc-desc">
                Purchase your ticket online
            </div>
        </div>
        <div class="portal-nav-card"
             onclick="showSection('secBookings',this)">
            <div class="pnc-icon">📋</div>
            <div class="pnc-label">View My Bookings</div>
            <div class="pnc-desc">
                View your ticket history
            </div>
        </div>
        <div class="portal-nav-card"
             onclick="showSection('secAlerts',this)">
            <div class="pnc-icon">🔔</div>
            <div class="pnc-label">View Service Alerts</div>
            <div class="pnc-desc">
                Check for delays and disruptions
            </div>
        </div>
    </div>

    <!-- ══ SECTION: SERVICE ALERTS ══════════════════════ -->
    <div id="secAlerts" class="portal-section-area">
    <div class="portal-section">🔔 Service Alerts</div>

    <!-- ADMIN POSTED ALERTS -->
    <asp:Repeater ID="rptAlerts" runat="server"
        Visible="false">
        <ItemTemplate>
            <div class="alert-strip alert-strip-red"
                 style="margin-bottom:10px;">
                <strong>
                    <%# Eval("AlertType") %>
                </strong>
                — Route
                <strong><%# Eval("RouteID") %></strong>
                : <%# Eval("AlertMessage") %>
                <span style="font-size:11px;
                             color:#8B2020;
                             margin-left:8px;">
                    Posted:
                    <%# Convert.ToDateTime(
                        Eval("PostedOn"))
                        .ToString("dd MMM yyyy HH:mm") %>
                </span>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <!-- AUTOMATIC BUS FAULT ALERTS -->
    <asp:Repeater ID="rptBusFaults" runat="server"
        Visible="false">
        <ItemTemplate>
            <div class="alert-strip alert-strip-amber"
                 style="margin-bottom:10px;">
                🚌 Bus
                <strong><%# Eval("BusID") %></strong>
                (Route
                <strong><%# Eval("RouteID") %></strong>)
                is currently
                <strong><%# Eval("Status") %></strong>
                — service on this route may be affected.
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <!-- ALL CLEAR -->
    <asp:Label ID="lblNoAlerts" runat="server"
        Visible="false">
        <div class="alert-strip alert-strip-green">
            ✅ All services running normally.
            No disruptions reported.
        </div>
    </asp:Label>
</div>

    <!-- ══ SECTION: SEARCH ROUTES ═══════════════════════ -->
    <div id="secSearch" class="portal-section-area"
         style="display:none;">
        <div class="portal-section">🔍 Search Routes</div>
        <div class="panel">
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>From (Origin Stop)</label>
                        <asp:TextBox ID="txtFrom"
                            runat="server"
                            placeholder="e.g. Central Station"/>
                    </div>
                    <div class="form-field">
                        <label>To (Destination Stop)</label>
                        <asp:TextBox ID="txtTo"
                            runat="server"
                            placeholder="e.g. Harbour Gate"/>
                    </div>
                    <div class="form-field">
                        <label>Travel Date</label>
                        <asp:TextBox ID="txtTravelDate"
                            runat="server"
                            placeholder="DD/MM/YYYY"/>
                    </div>
                    <div class="form-field">
                        <label>Preferred Time</label>
                        <asp:DropDownList ID="ddlTime"
                            runat="server">
                            <asp:ListItem>Any time</asp:ListItem>
                            <asp:ListItem>
                                Morning (06:00–10:00)
                            </asp:ListItem>
                            <asp:ListItem>
                                Midday (10:00–14:00)
                            </asp:ListItem>
                            <asp:ListItem>
                                Afternoon (14:00–18:00)
                            </asp:ListItem>
                            <asp:ListItem>
                                Evening (18:00–22:00)
                            </asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnSearch"
                        runat="server"
                        Text="Search Routes"
                        CssClass="btn btn-amber"
                        OnClick="btnSearch_Click"/>
                </div>
                <asp:Label ID="lblSearchMsg"
                    runat="server"
                    CssClass="success-msg"/>
            </div>
        </div>

        <!-- SEARCH RESULTS TABLE -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    Route Timetable
                </span>
            </div>
            <asp:GridView ID="gvTimetable"
                runat="server"
                CssClass="data-table"
                AutoGenerateColumns="false"
                EmptyDataText=
                    "No routes found matching your search.
                     Try different stop names or search
                     all routes by leaving the fields empty."
                GridLines="None"
                OnRowCommand="gvTimetable_RowCommand">
                <Columns>
                    <asp:BoundField DataField="RouteID"
                        HeaderText="Route"/>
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
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton
                                ID="btnBookRoute"
                                runat="server"
                                CommandName="BookRoute"
                                CommandArgument='<%# Eval("RouteID") %>'
                                CssClass="btn btn-amber btn-sm"
                                Visible='<%# Eval("Status").ToString() == "Active" %>'>
                                🎟 Book
                            </asp:LinkButton>
                            <asp:Label runat="server"
                                Visible='<%# Eval("Status").ToString() != "Active" %>'
                                Text="❌ Unavailable"
                                style="color:#8B2020;
                                       font-size:12px;
                                       font-weight:600;"/>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <!-- ══ SECTION: AVAILABLE BUSES ══════════════════════ -->
    <div id="secBuses" class="portal-section-area"
         style="display:none;">
        <div class="portal-section">
            🚌 Available Buses Today
        </div>

        <!-- STAT CARDS -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-label">Total Active Buses</div>
                <div class="stat-value text-green">
                    <asp:Label ID="lblActiveBusCount"
                        runat="server" Text="0"/>
                </div>
                <div class="stat-sub">On road today</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">In Maintenance</div>
                <div class="stat-value text-amber">
                    <asp:Label ID="lblMaintBusCount"
                        runat="server" Text="0"/>
                </div>
                <div class="stat-sub">Temporarily off road</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Total Fleet</div>
                <div class="stat-value">
                    <asp:Label ID="lblTotalBusCount"
                        runat="server" Text="0"/>
                </div>
                <div class="stat-sub">Registered buses</div>
            </div>
        </div>

        <div class="panel">
            <asp:GridView ID="gvBuses"
                runat="server"
                CssClass="data-table"
                AutoGenerateColumns="false"
                EmptyDataText=
                    "No buses available right now."
                GridLines="None">
                <Columns>
                    <asp:BoundField DataField="BusID"
                        HeaderText="Reg No."/>
                    <asp:BoundField DataField="Make"
                        HeaderText="Make"/>
                    <asp:BoundField DataField="Model"
                        HeaderText="Model"/>
                    <asp:BoundField DataField="Capacity"
                        HeaderText="Capacity"/>
                    <asp:BoundField DataField="AssignedRoute"
                        HeaderText="Route"/>
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# GetBusStatusClass(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <!-- ══ SECTION: SEAT AVAILABILITY ═══════════════════ -->
    <div id="secSeats" class="portal-section-area"
         style="display:none;">
        <div class="portal-section">
            💺 Check Seat Availability
        </div>
        <div class="panel">
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Select Route</label>
                        <asp:DropDownList ID="ddlSeatRoute"
                            runat="server"/>
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnCheckSeats"
                        runat="server"
                        Text="Check Availability"
                        CssClass="btn btn-amber"
                        OnClick="btnCheckSeats_Click"/>
                </div>
                <asp:Label ID="lblSeatsMsg"
                    runat="server"
                    CssClass="success-msg"/>
            </div>
        </div>

        <!-- SEAT AVAILABILITY RESULT -->
        <asp:Panel ID="pnlSeatResult" runat="server"
            Visible="false">
            <div class="panel">
                <div class="panel-head">
                    <span class="panel-title">
                        Availability Result
                    </span>
                </div>
                <div class="panel-body">
                    <div class="report-row">
                        <span class="report-key">Route</span>
                        <span class="report-val">
                            <asp:Label ID="lblSeatRoute"
                                runat="server"/>
                        </span>
                    </div>
                    <div class="report-row">
                        <span class="report-key">
                            Assigned Bus
                        </span>
                        <span class="report-val">
                            <asp:Label ID="lblSeatBus"
                                runat="server"/>
                        </span>
                    </div>
                    <div class="report-row">
                        <span class="report-key">
                            Total Capacity
                        </span>
                        <span class="report-val">
                            <asp:Label ID="lblSeatCapacity"
                                runat="server"/>
                            seats
                        </span>
                    </div>
                    <div class="report-row">
                        <span class="report-key">
                            Tickets Sold Today
                        </span>
                        <span class="report-val">
                            <asp:Label ID="lblTicketsSold"
                                runat="server"/>
                        </span>
                    </div>
                    <div class="report-row">
                        <span class="report-key">
                            Estimated Available
                        </span>
                        <span class="report-val text-green">
                            <asp:Label ID="lblSeatsLeft"
                                runat="server"/>
                            seats
                        </span>
                    </div>
                    <div class="report-row">
                        <span class="report-key">
                            Availability
                        </span>
                        <span class="report-val">
                            <asp:Label ID="lblSeatStatus"
                                runat="server"/>
                        </span>
                    </div>
                    <div class="form-actions"
                         style="margin-top:16px;">
                        <asp:Button ID="btnGoBook"
                            runat="server"
                            Text="🎟 Book a Ticket on This Route"
                            CssClass="btn btn-amber"
                            OnClick="btnGoBook_Click"/>
                    </div>
                </div>
            </div>
        </asp:Panel>
    </div>

    <!-- ══ SECTION: BOOK TICKET ══════════════════════════ -->
    <div id="secBook" class="portal-section-area"
         style="display:none;">
        <div class="portal-section">🎟 Book Ticket</div>

        <asp:Panel ID="pnlBookForm" runat="server">
            <div class="panel">
                <div class="panel-head">
                    <span class="panel-title">
                        Ticket Details
                    </span>
                </div>
                <div class="panel-body">
                    <div class="form-grid">
                        <div class="form-field">
                            <label>Select Route</label>
                            <asp:DropDownList
                                ID="ddlBookRoute"
                                runat="server"
                                AutoPostBack="false"/>
                        </div>
                        <div class="form-field">
                            <label>Ticket Type</label>
                            <asp:DropDownList
                                ID="ddlTicketType"
                                runat="server">
                                <asp:ListItem Value="">
                                    -- Ticket Type --
                                </asp:ListItem>
                                <asp:ListItem Value="Single">
                                    Single (R5.00)
                                </asp:ListItem>
                                <asp:ListItem Value="Return">
                                    Return (R9.00)
                                </asp:ListItem>
                                <asp:ListItem Value="Day Pass">
                                    Day Pass (R15.00)
                                </asp:ListItem>
                                <asp:ListItem Value="Weekly">
                                    Weekly Pass (R60.00)
                                </asp:ListItem>
                                <asp:ListItem Value="Monthly">
                                    Monthly Pass (R200.00)
                                </asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="form-field">
                            <label>Origin Stop</label>
                            <asp:TextBox ID="txtOrigin"
                                runat="server"
                                placeholder="Where are you boarding?"/>
                        </div>
                        <div class="form-field">
                            <label>Destination Stop</label>
                            <asp:TextBox ID="txtDestination"
                                runat="server"
                                placeholder="Where are you going?"/>
                        </div>
                        <div class="form-field">
                             <label>Payment Method</label>
                             <input type="text" value="Card (pay now)" readonly="readonly" />
                       </div>
                       <div class="form-field">
                            <label>Travel Date</label>
                            <asp:TextBox ID="txtBookDate"
                                runat="server"
                                placeholder="DD/MM/YYYY"/>
                       </div>
                       </div>

                    <!-- CARD PAYMENT FORM -->
<div id="cardInfo" style="background:rgba(232,213,163,0.25);
     border:1px solid rgba(180,150,80,0.3);
     border-radius:10px;
     padding:18px;
     margin-bottom:14px;">
    <strong style="color:#1C3D1E;
                   display:block;
                   margin-bottom:14px;">
        💳 Card Payment Details
    </strong>
    <div class="form-grid">
        <div class="form-field">
            <label>Cardholder Name</label>
            <input type="text"
                id="txtCardName"
                name="txtCardName"
                placeholder="Name on card"
                style="padding:10px 14px;
                       border:1px solid rgba(28,61,30,0.18);
                       border-radius:8px;
                       font-size:14px;
                       width:100%;"/>
        </div>
        <div class="form-field">
            <label>Card Number</label>
            <input type="text"
                id="txtCardNum"
                name="txtCardNum"
                placeholder="XXXX XXXX XXXX XXXX"
                maxlength="19"
                oninput="formatCard(this)"
                style="padding:10px 14px;
                       border:1px solid rgba(28,61,30,0.18);
                       border-radius:8px;
                       font-size:14px;
                       width:100%;"/>
        </div>
        <div class="form-field">
            <label>Expiry Date</label>
            <input type="text"
                id="txtCardExpiry"
                name="txtCardExpiry"
                placeholder="MM/YY"
                maxlength="5"
                style="padding:10px 14px;
                       border:1px solid rgba(28,61,30,0.18);
                       border-radius:8px;
                       font-size:14px;
                       width:100%;"/>
        </div>
        <div class="form-field">
            <label>CVV</label>
            <input type="password"
                id="txtCardCVV"
                name="txtCardCVV"
                placeholder="3 digits"
                maxlength="3"
                style="padding:10px 14px;
                       border:1px solid rgba(28,61,30,0.18);
                       border-radius:8px;
                       font-size:14px;
                       width:100%;"/>
        </div>
    </div>
                        <p style="font-size:12px;
                                  color:#6b7c6b;
                                  margin-top:8px;">
                            🔒 Your card details are used
                            for this transaction only and
                            are not stored on our system.
                        </p>
                    </div>

                    <asp:Label ID="lblBookErr"
                        runat="server"
                        CssClass="login-error"/>

                    <div class="form-actions">
                        <asp:Button ID="btnBookTicket" runat="server"
    Text="Confirm Booking"
    CssClass="btn btn-amber"
    OnClientClick="return validateCard();"
    OnClick="btnBookTicket_Click"/>
                        <asp:Button ID="btnClearBook"
                            runat="server"
                            Text="Clear"
                            CssClass="btn btn-ghost"/>
                    </div>
                </div>
            </div>
        </asp:Panel>

        <!-- TICKET CONFIRMATION -->
        <asp:Panel ID="pnlTicketDone"
            runat="server" Visible="false">
            <div class="panel">
                <div class="panel-body">
                    <div class="reg-success-box">
                        <div class="reg-success-icon">
                            🎫
                        </div>
                        <div class="reg-success-title">
                            Ticket Confirmed!
                        </div>
                        <asp:Label ID="lblTicketDetails"
                            runat="server"
                            CssClass="reg-success-sub"
                            style="display:block;
                                   margin-top:8px;
                                   font-size:15px;
                                   font-weight:700;
                                   color:#1C3D1E;"/>
                        <asp:Label ID="lblTicketPayInfo"
                            runat="server"
                            CssClass="reg-success-sub"
                            style="display:block;
                                   margin-top:8px;"/>
                    </div>
                    <div class="form-actions"
                         style="margin-top:20px;">
                        <asp:Button ID="btnBookAnother"
                            runat="server"
                            Text="Book Another Ticket"
                            CssClass="btn btn-amber"
                            OnClick="btnBookAnother_Click"/>
                        <asp:Button ID="btnViewBookings"
                            runat="server"
                            Text="View My Bookings"
                            CssClass="btn btn-ghost"
                            OnClick="btnViewBookings_Click"/>
                    </div>
                </div>
            </div>
        </asp:Panel>
    </div>

    <!-- ══ SECTION: MY BOOKINGS ══════════════════════════ -->
<div id="secBookings" class="portal-section-area"
     style="display:none;">
    <div class="portal-section">📋 My Bookings</div>

    <div class="panel">
        <div class="panel-head">
            <span class="panel-title">
                Booking History
            </span>
            <span style="font-size:12px;
                         color:#6b7c6b;">
                Last 6 months
            </span>
        </div>
        <div class="panel-body"
             style="padding-bottom:0;">
            <asp:Label ID="lblBookingsInfo"
                runat="server"
                style="font-size:13px;
                       color:#6b7c6b;
                       display:block;
                       margin-bottom:12px;"/>
        </div>
        <asp:GridView ID="gvMyBookings"
            runat="server"
            CssClass="data-table"
            AutoGenerateColumns="false"
            EmptyDataText=
                "No bookings found in the last 6 months."
            GridLines="None"
            OnRowCommand="gvMyBookings_RowCommand">
            <Columns>
                <asp:BoundField DataField="TicketID"
                    HeaderText="Ticket No."/>
                <asp:BoundField
                    DataField="IssueDateTime"
                    HeaderText="Date"
                    DataFormatString=
                        "{0:dd MMM yyyy HH:mm}"/>
                <asp:TemplateField HeaderText="">
                    <ItemTemplate>
                        <asp:LinkButton
                            ID="btnShowTicket"
                            runat="server"
                            CommandName="ShowTicket"
                            CommandArgument='<%# Eval("TicketID") %>'
                            CssClass="btn btn-amber btn-sm">
                            🎫 Show Ticket
                        </asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
    </div>


        <!-- TICKET MODAL -->
    <asp:Panel ID="pnlTicketModal" runat="server" Visible="false">
        <div style="position:fixed;inset:0;background:rgba(0,0,0,0.55);z-index:2000;backdrop-filter:blur(4px);"
             onclick="closeTicket()"></div>
        <div style="position:fixed;top:50%;left:50%;transform:translate(-50%,-50%);z-index:2001;width:min(480px,92vw);">
            <div style="background:#1C3D1E;border-radius:20px;overflow:hidden;box-shadow:0 24px 80px rgba(0,0,0,0.35);">

                <div style="background:#D4A017;padding:16px 28px;display:flex;justify-content:space-between;align-items:center;">
                    <div>
                        <div style="font-size:11px;font-weight:700;letter-spacing:2px;color:#1C3D1E;">FORTE BUS DEPOT</div>
                        <div style="font-size:9px;color:#2A5230;letter-spacing:1px;">TRANSIT MANAGEMENT SYSTEM</div>
                    </div>
                    <div style="font-size:28px;">🚌</div>
                </div>

                <div style="padding:28px;color:#ffffff;">
                    <div style="font-size:11px;letter-spacing:2px;color:#8ab88a;margin-bottom:6px;">TICKET NUMBER</div>
                    <div style="font-size:22px;font-weight:900;color:#D4A017;letter-spacing:2px;margin-bottom:24px;font-family:monospace;">
                        <asp:Label ID="lblModalTicketID" runat="server"/>
                    </div>

                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-bottom:24px;">
                        <div>
                            <div style="font-size:10px;color:#8ab88a;letter-spacing:1.5px;margin-bottom:4px;">ROUTE</div>
                            <div style="font-weight:700;font-size:15px;"><asp:Label ID="lblModalRoute" runat="server"/></div>
                        </div>
                        <div>
                            <div style="font-size:10px;color:#8ab88a;letter-spacing:1.5px;margin-bottom:4px;">TICKET TYPE</div>
                            <div style="font-weight:700;font-size:15px;"><asp:Label ID="lblModalType" runat="server"/></div>
                        </div>
                        <div>
                            <div style="font-size:10px;color:#8ab88a;letter-spacing:1.5px;margin-bottom:4px;">FROM</div>
                            <div style="font-weight:700;font-size:15px;"><asp:Label ID="lblModalFrom" runat="server"/></div>
                        </div>
                        <div>
                            <div style="font-size:10px;color:#8ab88a;letter-spacing:1.5px;margin-bottom:4px;">FARE</div>
                            <div style="font-weight:700;font-size:15px;color:#D4A017;">R<asp:Label ID="lblModalFare" runat="server"/></div>
                        </div>
                        <div>
                            <div style="font-size:10px;color:#8ab88a;letter-spacing:1.5px;margin-bottom:4px;">PAYMENT</div>
                            <div style="font-weight:700;font-size:15px;"><asp:Label ID="lblModalPayment" runat="server"/></div>
                        </div>
                        <div>
                            <div style="font-size:10px;color:#8ab88a;letter-spacing:1.5px;margin-bottom:4px;">ISSUED</div>
                            <div style="font-weight:700;font-size:13px;"><asp:Label ID="lblModalDate" runat="server"/></div>
                        </div>
                        <div>
                            <div style="font-size:10px;color:#8ab88a;letter-spacing:1.5px;margin-bottom:4px;">BUS</div>
                            <div style="font-weight:700;font-size:15px;"><asp:Label ID="lblModalBus" runat="server"/></div>
                        </div>
                        <div>
                            <div style="font-size:10px;color:#8ab88a;letter-spacing:1.5px;margin-bottom:4px;">DRIVER</div>
                            <div style="font-weight:700;font-size:15px;"><asp:Label ID="lblModalDriver" runat="server"/></div>
                        </div>
                    </div>

                    <div style="background:rgba(255,255,255,0.06);border-radius:10px;padding:12px 16px;margin-bottom:20px;">
                        <div style="font-size:10px;color:#8ab88a;letter-spacing:1.5px;margin-bottom:4px;">PASSENGER</div>
                        <div style="font-weight:700;font-size:15px;"><asp:Label ID="lblModalPassenger" runat="server"/></div>
                    </div>

                    <div style="background:rgba(255,255,255,0.08);border-radius:8px;padding:12px;text-align:center;font-family:monospace;font-size:11px;letter-spacing:4px;color:#5a7a5a;">
                        ||| ||| || | || ||| || || ||| ||
                    </div>

                    <div style="text-align:center;margin-top:20px;">
                        <asp:Button ID="btnCloseTicket" runat="server"
                            Text="✕ Close" CssClass="btn btn-ghost"
                            OnClick="btnCloseTicket_Click"
                            style="color:#8ab88a;border-color:#8ab88a;"/>
                    </div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <script>
        function validateCard() {
            var name = document.getElementById('txtCardName').value.trim();
            var num = document.getElementById('txtCardNum').value.replace(/\s/g, '');
            var expiry = document.getElementById('txtCardExpiry').value.trim();
            var cvv = document.getElementById('txtCardCVV').value.trim();

            if (!name) { alert('Please enter the cardholder name.'); return false; }
            if (!/^\d{16}$/.test(num)) { alert('Card number must be 16 digits.'); return false; }

            var m = /^(\d{2})\/(\d{2})$/.exec(expiry);
            if (!m || +m[1] < 1 || +m[1] > 12) {
                alert('Expiry must be in the format MM/YY.'); return false;
            }
            // first day of the month after expiry
            if (new Date(2000 + (+m[2]), +m[1], 1) <= new Date()) {
                alert('This card has expired.'); return false;
            }
            if (!/^\d{3}$/.test(cvv)) { alert('CVV must be 3 digits.'); return false; }
            return true;
        }

        function formatCard(input) {
            var v = input.value.replace(/\D/g, '')
                .replace(/(.{4})/g, '$1 ')
                .trim();
            input.value = v;
        }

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
            if (clickedCard) clickedCard.classList.add('active');

            // Save active section to hidden field
            var hf = document.getElementById(
        '<%= hfActiveSection.ClientID %>');
            if (hf) hf.value = id;

            document.getElementById(id).scrollIntoView(
                { behavior: 'smooth', block: 'start' });
        }

        function closeTicket() {
            var modal = document.getElementById(
        '<%= pnlTicketModal.ClientID %>');
            if (modal) modal.style.display = 'none';
        }

        window.onload = function () {
            // Restore section after postback
            var hfSection = document.getElementById(
        '<%= hfActiveSection.ClientID %>');
    var hfModal = document.getElementById(
        '<%= hfOpenModal.ClientID %>');

    var section = hfSection
        ? hfSection.value : 'secAlerts';
    if (!section || section === '')
        section = 'secAlerts';

    // Find which nav card matches this section
    var cards = document.querySelectorAll(
        '.portal-nav-card');
    var sectionMap = {
        'secSearch':   0,
        'secBuses':    1,
        'secSeats':    2,
        'secBook':     3,
        'secBookings': 4,
        'secAlerts':   5
    };

    var cardIndex = sectionMap[section];
    var matchedCard = (cardIndex !== undefined)
        ? cards[cardIndex] : null;

    // Show section without scrolling on load
    document.querySelectorAll('.portal-section-area')
        .forEach(function(s){
            s.style.display = 'none';
        });
    document.querySelectorAll('.portal-nav-card')
        .forEach(function(c){
            c.classList.remove('active');
        });

    var el = document.getElementById(section);
    if (el) el.style.display = 'block';
    if (matchedCard)
        matchedCard.classList.add('active');

    // Open ticket modal if needed
    if (hfModal && hfModal.value === 'open') {
        var modal = document.getElementById(
            '<%= pnlTicketModal.ClientID %>');
                if (modal) modal.style.display = 'block';
                hfModal.value = '';
            }
        };
    </script>

</asp:Content>