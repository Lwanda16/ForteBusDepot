<%@ Page Title="Report User" Language="C#" MasterPageFile="~/PortalMaster.Master" AutoEventWireup="true" CodeBehind="ReportUser.aspx.cs" Inherits="TechGurusGroup13.ReportUser" %>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent" runat="server">

    <div style="margin-bottom:16px;">
    <a href="javascript:history.back()"
       class="btn btn-ghost btn-sm"
       style="text-decoration:none;">
        ← Back
    </a>
</div>

    <div class="portal-section">🚩 Report Someone</div>

    <asp:Panel ID="pnlForm" runat="server">
        <div class="panel" style="max-width:600px;
                                  margin:0 auto;">
            <div class="panel-head">
                <span class="panel-title">
                    Submit a Report
                </span>
            </div>
            <div class="panel-body">
                <div class="alert-strip alert-strip-amber"
                     style="margin-bottom:16px;">
                    ℹ️ Reports are reviewed by the System
                    Administrator. Please only submit
                    genuine reports.
                </div>

                <div class="form-field">
                    <label>
                        Username of person you are reporting
                    </label>
                    <asp:TextBox ID="txtReportedUser"
                        runat="server"
                        placeholder="Enter their username"/>
                </div>

                <div class="form-field">
                    <label>Reason for Report</label>
                    <asp:DropDownList ID="ddlReason"
                        runat="server">
                        <asp:ListItem Value="">
                            -- Select a reason --
                        </asp:ListItem>
                        <asp:ListItem Value="Harassment">
                            Harassment or Bullying
                        </asp:ListItem>
                        <asp:ListItem Value="Fraud">
                            Fraud or Dishonesty
                        </asp:ListItem>
                        <asp:ListItem Value="Misconduct">
                            Misconduct
                        </asp:ListItem>
                        <asp:ListItem Value="Safety">
                            Safety Concern
                        </asp:ListItem>
                        <asp:ListItem Value="Discrimination">
                            Discrimination
                        </asp:ListItem>
                        <asp:ListItem Value="Other">
                            Other
                        </asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-field">
                    <label>
                        Details 
                        <span style="color:#6b7c6b;
                                     font-size:12px;">
                            (optional — max 500 characters)
                        </span>
                    </label>
                    <asp:TextBox ID="txtDetails"
                        runat="server"
                        TextMode="MultiLine"
                        Rows="4"
                        MaxLength="500"
                        placeholder="Describe what happened..."/>
                </div>

                <asp:Label ID="lblReportErr"
                    runat="server"
                    CssClass="login-error"/>

                <div class="form-actions">
                    <a href="javascript:history.back()"
                       class="btn btn-ghost">
                        Cancel
                    </a>
                    <asp:Button ID="btnSubmitReport"
                        runat="server"
                        Text="Submit Report"
                        CssClass="btn btn-amber"
                        OnClick="btnSubmitReport_Click"/>
                </div>
            </div>
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlDone" runat="server"
        Visible="false">
        <div class="panel" style="max-width:600px;
                                  margin:0 auto;">
            <div class="panel-body">
                <div class="reg-success-box">
                    <div class="reg-success-icon">✅</div>
                    <div class="reg-success-title">
                        Report Submitted
                    </div>
                    <div class="reg-success-sub">
                        Your report has been submitted and
                        will be reviewed by the System
                        Administrator.
                    </div>
                </div>
                <br/>
                <a href="javascript:history.back()"
                   class="login-btn"
                   style="display:block;
                          text-align:center;
                          text-decoration:none;">
                    Go Back
                </a>
            </div>
        </div>
    </asp:Panel>

</asp:Content>
