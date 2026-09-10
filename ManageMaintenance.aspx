<%@ Page Title="Manage Maintenance" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageMaintenance.aspx.cs" Inherits="TechGurusGroup13.ManageMaintenance" %>

<asp:Content ID="HeadContent" 
    ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" 
    ContentPlaceHolderID="MainContent" runat="server">

    <div class="stats-grid">
    <div class="stat-card">
        <div class="stat-label">Overdue</div>
        <div class="stat-value text-red">
            <asp:Label ID="lblOverdue" runat="server" Text="0" />
        </div>
        <div class="stat-sub">Immediate action needed</div>
    </div>

    <div class="stat-card">
        <div class="stat-label">Due Soon</div>
        <div class="stat-value text-amber">
            <asp:Label ID="lblDueSoon" runat="server" Text="0" />
        </div>
        <div class="stat-sub">Within 7 days</div>
    </div>

    <div class="stat-card">
        <div class="stat-label">Up to Date</div>
        <div class="stat-value text-green">
            <asp:Label ID="lblOK" runat="server" Text="0" />
        </div>
        <div class="stat-sub">No action needed</div>
    </div>

    <div class="stat-card">
        <div class="stat-label">Total Records</div>
        <div class="stat-value">
            <asp:Label ID="lblJobsDone" runat="server" Text="0" />
        </div>
        <div class="stat-sub">All time</div>
    </div>
</div>

    <div class="two-col">

        <!-- LOG SERVICE -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    🔧 Log Completed Service
                </span>
            </div>
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Bus Reg.</label>
                        <asp:DropDownList ID="ddlMaintBus" 
                            runat="server">
                            <asp:ListItem>FB-001</asp:ListItem>
                            <asp:ListItem>FB-003</asp:ListItem>
                            <asp:ListItem>FB-007</asp:ListItem>
                            <asp:ListItem>FB-014</asp:ListItem>
                            <asp:ListItem>FB-018</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Service Type</label>
                        <asp:DropDownList ID="ddlService" 
                            runat="server">
                            <asp:ListItem>Oil Change</asp:ListItem>
                            <asp:ListItem>Brake Inspection</asp:ListItem>
                            <asp:ListItem>Tyre Rotation</asp:ListItem>
                            <asp:ListItem>Engine Service</asp:ListItem>
                            <asp:ListItem>Full 3-Month</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Date Performed</label>
                        <asp:TextBox ID="txtDatePerformed" 
                            runat="server" 
                            placeholder="DD/MM/YYYY" />
                    </div>
                    <div class="form-field">
                        <label>Next Due Date</label>
                        <asp:TextBox ID="txtNextDue" runat="server" 
                            placeholder="DD/MM/YYYY" />
                    </div>
                    <div class="form-field">
                        <label>Mechanic / Workshop</label>
                        <asp:TextBox ID="txtMechanic" runat="server" 
                            placeholder="Name or workshop" />
                    </div>
                    <div class="form-field">
                        <label>Cost (R)</label>
                        <asp:TextBox ID="txtCost" runat="server" 
                            placeholder="0.00" />
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnLogService" runat="server" 
                        Text="Save Service Record" 
                        CssClass="btn btn-amber"
                        OnClick="btnLogService_Click" />
                    <asp:Button ID="btnClearMaint" runat="server" 
                        Text="Clear" CssClass="btn btn-ghost" />
                </div>
                <asp:Label ID="lblMaintMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>

        <!-- REPORT ISSUE -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    ⚠️ Report Maintenance Issue
                </span>
            </div>
            <div class="panel-body">
                <div class="form-grid">
                    <div class="form-field">
                        <label>Bus Reg.</label>
                        <asp:DropDownList ID="ddlIssueBus" 
                            runat="server">
                            <asp:ListItem>FB-001</asp:ListItem>
                            <asp:ListItem>FB-002</asp:ListItem>
                            <asp:ListItem>FB-003</asp:ListItem>
                            <asp:ListItem>FB-005</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Issue Type</label>
                        <asp:DropDownList ID="ddlIssueType" 
                            runat="server">
                            <asp:ListItem>Engine Problem</asp:ListItem>
                            <asp:ListItem>Brake Fault</asp:ListItem>
                            <asp:ListItem>Tyre Damage</asp:ListItem>
                            <asp:ListItem>Electrical Fault</asp:ListItem>
                            <asp:ListItem>Accident Damage</asp:ListItem>
                            <asp:ListItem>Other</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Priority</label>
                        <asp:DropDownList ID="ddlPriority" 
                            runat="server">
                            <asp:ListItem>High — Bus off road</asp:ListItem>
                            <asp:ListItem>Medium — Monitor</asp:ListItem>
                            <asp:ListItem>Low — Next service</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-field">
                        <label>Date Reported</label>
                        <asp:TextBox ID="txtIssueDate" runat="server" 
                            placeholder="DD/MM/YYYY" />
                    </div>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnReportIssue" runat="server" 
                        Text="Report Issue" CssClass="btn btn-amber"
                        OnClick="btnReportIssue_Click" />
                </div>
                <asp:Label ID="lblIssueMsg" runat="server" 
                    CssClass="success-msg" />
            </div>
        </div>
    </div>

    <!-- MAINTENANCE RECORDS -->
<div class="panel">
    <div class="panel-head">
        <span class="panel-title">
            Maintenance Records
        </span>
    </div>

    <div class="panel-body">

        <asp:GridView ID="gvMaint"
            runat="server"
            CssClass="data-table"
            AutoGenerateColumns="false"
            EmptyDataText="No maintenance records yet. Log your first service above."
            GridLines="None">

            <Columns>

                <asp:BoundField
                    DataField="BusID"
                    HeaderText="Bus" />

                <asp:BoundField
                    DataField="ServiceType"
                    HeaderText="Service Type" />

                <asp:BoundField
                    DataField="DatePerformed"
                    HeaderText="Date Done"
                    DataFormatString="{0:dd MMM yyyy}" />

                <asp:BoundField
                    DataField="NextDueDate"
                    HeaderText="Next Due"
                    DataFormatString="{0:dd MMM yyyy}" />

                <asp:BoundField
                    DataField="DaysUntilDue"
                    HeaderText="Days" />

                <asp:BoundField
                    DataField="MechanicName"
                    HeaderText="Mechanic" />

                <asp:BoundField
                    DataField="Cost"
                    HeaderText="Cost (R)"
                    DataFormatString="{0:N2}" />

            </Columns>

        </asp:GridView>

    </div>
</div>

</asp:Content>