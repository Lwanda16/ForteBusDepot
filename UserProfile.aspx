<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/PortalMaster.Master" AutoEventWireup="true" CodeBehind="UserProfile.aspx.cs" Inherits="TechGurusGroup13.UserProfile" %>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent" runat="server">

    <div style="margin-bottom:16px;">
    <a href="javascript:history.back()"
       class="btn btn-ghost btn-sm"
       style="text-decoration:none;">
        ← Back
    </a>
</div>

    <div class="portal-section">👤 My Profile</div>

    <div class="two-col">

        <!-- VIEW PROFILE -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    Profile Details
                </span>
            </div>
            <div class="panel-body">
                <div class="profile-avatar-large">
                    <asp:Label ID="lblBigInitial"
                        runat="server" Text="U"/>
                </div>
                <div class="report-row">
                    <span class="report-key">Full Name</span>
                    <span class="report-val">
                        <asp:Label ID="lblPFullName"
                            runat="server"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">Username</span>
                    <span class="report-val">
                        <asp:Label ID="lblPUsername"
                            runat="server"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">Role</span>
                    <span class="report-val">
                        <asp:Label ID="lblPRole"
                            runat="server"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">Phone</span>
                    <span class="report-val">
                        <asp:Label ID="lblPPhone"
                            runat="server"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">Email</span>
                    <span class="report-val">
                        <asp:Label ID="lblPEmail"
                            runat="server"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">
                        Registered On
                    </span>
                    <span class="report-val">
                        <asp:Label ID="lblPDate"
                            runat="server"/>
                    </span>
                </div>
                <div class="report-row">
                    <span class="report-key">Status</span>
                    <span class="report-val text-green">
                        <asp:Label ID="lblPStatus"
                            runat="server"/>
                    </span>
                </div>
            </div>
        </div>

        <!-- EDIT PROFILE -->
        <div class="panel">
            <div class="panel-head">
                <span class="panel-title">
                    ✏️ Update My Details
                </span>
            </div>
            <div class="panel-body">
                <div class="form-field">
                    <label>Phone Number</label>
                    <asp:TextBox ID="txtUpdPhone"
                        runat="server"
                        placeholder="Update phone number"/>
                </div>
                <div class="form-field">
                    <label>Email Address</label>
                    <asp:TextBox ID="txtUpdEmail"
                        runat="server"
                        placeholder="Update email address"/>
                </div>
                <div class="panel-head"
                     style="margin-top:16px;">
                    <span class="panel-title">
                        🔑 Change Password
                    </span>
                </div>
                <div class="form-field">
                    <label>Current Password</label>
                    <asp:TextBox ID="txtCurrPwd"
                        runat="server"
                        TextMode="Password"
                        placeholder="Enter current password"/>
                </div>
                <div class="form-field">
                    <label>New Password</label>
                    <asp:TextBox ID="txtNewPwd"
                        runat="server"
                        TextMode="Password"
                        placeholder="Min 6 chars, upper, lower, number, special"/>
                </div>
                <div class="form-field">
                    <label>Confirm New Password</label>
                    <asp:TextBox ID="txtConfPwd"
                        runat="server"
                        TextMode="Password"
                        placeholder="Re-enter new password"/>
                </div>
                <div class="form-actions">
                    <asp:Button ID="btnUpdate"
                        runat="server"
                        Text="Save Changes"
                        CssClass="btn btn-amber"
                        OnClick="btnUpdate_Click"/>
                </div>
                <asp:Label ID="lblUpdateMsg"
                    runat="server"
                    CssClass="success-msg"/>
            </div>
        </div>
    </div>

</asp:Content>