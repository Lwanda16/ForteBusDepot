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
    </div>

        <!-- POST SERVICE ALERT -->
<div class="panel">
    <div class="panel-head">
        <span class="panel-title">
            📢 Post Service Alert
        </span>
        <span style="font-size:12px;color:#6b7c6b;">
            Alerts are visible to all passengers
        </span>
    </div>
    <div class="panel-body">
        <div class="form-grid">
            <div class="form-field">
                <label>Affected Route</label>
                <asp:DropDownList ID="ddlAlertRoute"
                    runat="server"/>
            </div>
            <div class="form-field">
                <label>Alert Type</label>
                <asp:DropDownList ID="ddlAlertType"
                    runat="server">
                    <asp:ListItem Value="Delay">
                        Delay
                    </asp:ListItem>
                    <asp:ListItem Value="Cancellation">
                        Cancellation
                    </asp:ListItem>
                    <asp:ListItem Value="Diversion">
                        Diversion
                    </asp:ListItem>
                    <asp:ListItem Value="Bus Breakdown">
                        Bus Breakdown
                    </asp:ListItem>
                    <asp:ListItem Value="General Notice">
                        General Notice
                    </asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>
        <div class="form-field">
            <label>Alert Message</label>
            <asp:TextBox ID="txtAlertMessage"
                runat="server"
                TextMode="MultiLine"
                Rows="3"
                MaxLength="500"
                placeholder="Describe the disruption or notice..."/>
        </div>
        <div class="form-actions">
            <asp:Button ID="btnPostAlert"
                runat="server"
                Text="Post Alert"
                CssClass="btn btn-amber"
                OnClick="btnPostAlert_Click"/>
        </div>
        <asp:Label ID="lblAlertMsg"
            runat="server"
            CssClass="success-msg"/>
    </div>
</div>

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
                <label>Bus Registration</label>
                <asp:DropDownList ID="ddlIssueBus"
                    runat="server"/>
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
                <label>Date Reported</label>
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
                placeholder="Describe the issue..."/>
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


        <div style="display:flex; gap:16px; margin-top:20px; width:100%;">

    <!-- ACTIVE SERVICE ALERTS BUTTON -->
    <button type="button"
            onclick="openDataModal('📢 Active Service Alerts', 'alertData')"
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
            📢
        </div>
        <div style="flex:1;">
            <div style="font-size:16px;
                        font-weight:700;
                        color:#e8d5a3;
                        margin-bottom:4px;">
                Active Service Alerts
            </div>
            <div style="font-size:13px;
                        color:#8ab88a;
                        line-height:1.4;">
                View all current passenger facing alerts
            </div>
        </div>
        <div style="font-size:20px;
                    color:#e8d5a3;
                    opacity:0.6;">
            →
        </div>
    </button>

    <!-- REPORTED ISSUES BUTTON -->
    <button type="button"
            onclick="openDataModal('⚠️ Reported Issues', 'issueData')"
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
            ⚠️
        </div>
        <div style="flex:1;">
            <div style="font-size:16px;
                        font-weight:700;
                        color:#e8d5a3;
                        margin-bottom:4px;">
                Reported Issues
            </div>
            <div style="font-size:13px;
                        color:#8ab88a;
                        line-height:1.4;">
                View all bus faults reported by drivers
            </div>
        </div>
        <div style="font-size:20px;
                    color:#e8d5a3;
                    opacity:0.6;">
            →
        </div>
    </button>

    <!-- MAINTENANCE RECORDS BUTTON -->
    <button type="button"
            onclick="openDataModal('🔧 Maintenance Records', 'maintData')"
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
            🔧
        </div>
        <div style="flex:1;">
            <div style="font-size:16px;
                        font-weight:700;
                        color:#e8d5a3;
                        margin-bottom:4px;">
                Maintenance Records
            </div>
            <div style="font-size:13px;
                        color:#8ab88a;
                        line-height:1.4;">
                Full service history for all buses
            </div>
        </div>
        <div style="font-size:20px;
                    color:#e8d5a3;
                    opacity:0.6;">
            →
        </div>
    </button>

</div>

<div id="alertData" style="display:none;">
    <asp:GridView ID="gvAlerts" runat="server"
        CssClass="data-table"
        AutoGenerateColumns="false"
        EmptyDataText="No active alerts."
        GridLines="None">
        <Columns>
            <asp:BoundField DataField="RouteID"
                HeaderText="Route"/>
            <asp:BoundField DataField="AlertType"
                HeaderText="Type"/>
            <asp:BoundField DataField="AlertMessage"
                HeaderText="Message"/>
            <asp:BoundField DataField="PostedBy"
                HeaderText="Posted By"/>
            <asp:BoundField DataField="PostedOn"
                HeaderText="Date"
                DataFormatString=
                    "{0:dd MMM yyyy HH:mm}"/>
        </Columns>
    </asp:GridView>
</div>

<div id="issueData" style="display:none;">
    <asp:GridView ID="gvIssues" runat="server"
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
            <asp:BoundField DataField="ReportedBy"
                HeaderText="Reported By"/>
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

<div id="maintData" style="display:none;">
    <asp:GridView ID="gvMaint" runat="server"
        CssClass="data-table"
        AutoGenerateColumns="false"
        EmptyDataText="No records yet."
        GridLines="None">
        <Columns>
            <asp:BoundField DataField="BusID"
                HeaderText="Bus"/>
            <asp:BoundField DataField="ServiceType"
                HeaderText="Service"/>
            <asp:BoundField DataField="DatePerformed"
                HeaderText="Performed"
                DataFormatString="{0:dd MMM yyyy}"/>
            <asp:BoundField DataField="NextDueDate"
                HeaderText="Next Due"
                DataFormatString="{0:dd MMM yyyy}"/>
            <asp:BoundField DataField="MechanicName"
                HeaderText="Mechanic"/>
            <asp:BoundField DataField="Cost"
                HeaderText="Cost (R)"
                DataFormatString="{0:N2}"/>
        </Columns>
    </asp:GridView>
</div>

</asp:Content>