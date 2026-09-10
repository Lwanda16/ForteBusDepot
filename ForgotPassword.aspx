<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ForgotPassword.aspx.cs"
    Inherits="TechGurusGroup13.ForgotPassword" %>

<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password — Forte Bus Depot</title>
    <meta charset="UTF-8"/>
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0"/>
    <link href="Content/Site.css"
          rel="stylesheet" type="text/css"/>
</head>
<body>
<form id="form1" runat="server">
<div class="login-wrapper">
    <div class="login-box">

        <!-- LOGO -->
        <div class="login-logo">
            <div class="login-logo-title">FORTE BUS</div>
            <div class="login-logo-sub">
                Transit Management System
            </div>
        </div>

        <!-- PANEL 1: FIND ACCOUNT -->
        <asp:Panel ID="pnlFind" runat="server">

            <div class="login-title">Forgot Password</div>
            <div class="login-sub">
                Enter your username and ID number
                to find your account
            </div>

            <div class="login-field">
                <label>Username</label>
                <asp:TextBox ID="txtUser" runat="server"
                    placeholder="Your username"/>
            </div>

            <div class="login-field">
                <label>ID Number</label>
                <asp:TextBox ID="txtID" runat="server"
                    placeholder="Your 13-digit SA ID number"/>
            </div>

            <asp:Label ID="lblFindError" runat="server"
                CssClass="login-error"
                Text=""/>

            <asp:Button ID="btnFind" runat="server"
                Text="Find My Account"
                CssClass="login-btn"
                OnClick="btnFind_Click"/>

        </asp:Panel>

        <!-- PANEL 2: SET NEW PASSWORD -->
        <asp:Panel ID="pnlReset" runat="server"
            Visible="false">

            <div class="login-title">Reset Password</div>
            <div class="login-sub">
                Account found:
                <asp:Label ID="lblName" runat="server"
                    style="color:#1C3D1E;font-weight:700;"/>
                <br/>Enter your new password below.
            </div>

            <div class="login-field">
                <label>New Password</label>
                <asp:TextBox ID="txtNewPwd" runat="server"
                    TextMode="Password"
                    placeholder="Minimum 6 characters"/>
            </div>

            <div class="login-field">
                <label>Confirm New Password</label>
                <asp:TextBox ID="txtConfPwd" runat="server"
                    TextMode="Password"
                    placeholder="Re-enter new password"/>
            </div>

            <asp:Label ID="lblResetError" runat="server"
                CssClass="login-error"
                Text=""/>

            <asp:Button ID="btnReset" runat="server"
                Text="Reset Password"
                CssClass="login-btn"
                OnClick="btnReset_Click"/>

        </asp:Panel>

        <!-- PANEL 3: SUCCESS -->
        <asp:Panel ID="pnlDone" runat="server"
            Visible="false">

            <div class="reg-success-box">
                <div class="reg-success-icon">✅</div>
                <div class="reg-success-title">
                    Password Reset Successfully
                </div>
                <asp:Label ID="lblDoneMsg" runat="server"
                    CssClass="reg-success-sub"
                    Text=""/>
            </div>

            <br/>
            <a href="Login.aspx" class="login-btn"
               style="display:block;
                      text-align:center;
                      text-decoration:none;">
                Go to Login →
            </a>

        </asp:Panel>

        <!-- BACK TO LOGIN LINK -->
        <div style="text-align:center;
                    margin-top:18px;
                    font-size:13px;
                    color:#6b7c6b;">
            Remembered your password?
            <a href="Login.aspx"
               style="color:#1C3D1E;
                      font-weight:600;
                      text-decoration:none;">
                Sign in here            </a>
        </div>

    </div>
</div>
</form>
</body>
</html>