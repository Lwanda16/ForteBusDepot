<%@ Page Title="Ticketing" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Tickets.aspx.cs"
    Inherits="TechGurusGroup13.Tickets" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-label">Tickets Today</div>
            <div class="stat-value">1,847</div>
            <div class="stat-sub">All routes combined</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Revenue Today</div>
            <div class="stat-value">R9,235</div>
            <div class="stat-sub"><span class="text-green">+8%</span> vs yesterday</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Monthly Revenue</div>
            <div class="stat-value">R184k</div>
            <div class="stat-sub">March 2026</div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Refunds</div>
            <div class="stat-value">7</div>
            <div class="stat-sub">Pending review</div>
        </div>
    </div>

    <div class="two-col">

        <!-- ISSUE TICKET FORM -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">Issue Ticket</span>
            </div>
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Ticket Type</label>
                        <asp:DropDownList ID="ddlTicketType" runat="server">
                            <asp:ListItem>Single</asp:ListItem>
                            <asp:ListItem>Return</asp:ListItem>
                            <asp:ListItem>Day Pass</asp:ListItem>
                            <asp:ListItem>Weekly</asp:ListItem>
                            <asp:ListItem>Monthly</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Route</label>
                        <asp:DropDownList ID="ddlTicketRoute" runat="server">
                            <asp:ListItem>R01 Town–Harbour</asp:ListItem>
                            <asp:ListItem>R02 West Loop</asp:ListItem>
                            <asp:ListItem>R03 Industrial</asp:ListItem>
                            <asp:ListItem>R04 East Suburbs</asp:ListItem>
                            <asp:ListItem>R05 Airport Express</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Passenger Name</label>
                        <asp:TextBox ID="txtPassengerName" runat="server" placeholder="Optional" />
                    </div>
                    <div class="form-field">
                        <label>Fare (R)</label>
                        <asp:TextBox ID="txtFare" runat="server" placeholder="5.00" />
                    </div>
                    <div class="form-field">
                        <label>Payment Method</label>
                        <asp:DropDownList ID="ddlPayment" runat="server">
                            <asp:ListItem>Cash</asp:ListItem>
                            <asp:ListItem>Card</asp:ListItem>
                            <asp:ListItem>Mobile</asp:ListItem>
                            <asp:ListItem>Pass</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Origin Stop</label>
                        <asp:TextBox ID="txtOrigin" runat="server" placeholder="e.g. Central Station" />
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnIssueTicket" runat="server" Text="Issue Ticket"
                        CssClass="btn btn-amber" OnClick="btnIssueTicket_Click" />
                    <asp:Button ID="btnClearTicket" runat="server" Text="Clear"
                        CssClass="btn btn-ghost" />
                </div>
                <asp:Label ID="lblTicketMsg" runat="server" CssClass="success-msg" />
            </div>
        </div>

        <!-- RECENT TRANSACTIONS -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">Recent Transactions</span>
            </div>
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Ticket No.</th>
                        <th>Route</th>
                        <th>Type</th>
                        <th>Fare</th>
                        <th>Method</th>
                        <th>Time</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>TKT-1847</td><td>R01</td><td>Single</td>
                        <td>R5.00</td><td>Card</td><td>08:39</td>
                    </tr>
                    <tr>
                        <td>TKT-1846</td><td>R04</td><td>Return</td>
                        <td>R9.00</td><td>Cash</td><td>08:37</td>
                    </tr>
                    <tr>
                        <td>TKT-1845</td><td>R02</td><td>Day Pass</td>
                        <td>R18.00</td><td>Mobile</td><td>08:35</td>
                    </tr>
                    <tr>
                        <td>TKT-1844</td><td>R01</td><td>Single</td>
                        <td>R5.00</td><td>Cash</td><td>08:34</td>
                    </tr>
                    <tr>
                        <td>TKT-1843</td><td>R05</td><td>Single</td>
                        <td>R12.00</td><td>Card</td><td>08:31</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

</asp:Content>
