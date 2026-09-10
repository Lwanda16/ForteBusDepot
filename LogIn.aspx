<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="TechGurusGroup13.Login" %>

<!DOCTYPE html>
<html>
<head>
    <title>Login — Forte Bus Depot</title>
    <meta charset="UTF-8" />
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0"/>
    <link href="<%= ResolveUrl("~/Content/Site.css") %>"
          rel="stylesheet" type="text/css" />
</head>
<body>
<form id="form1" runat="server">
<div class="login-wrapper">
    <div class="login-box">

        <div class="login-logo">
            <div class="login-logo-title">FORTE BUS</div>
            <div class="login-logo-sub">
                Transit Management System
            </div>
        </div>

        <div class="login-title">Welcome</div>
        <div class="login-sub">
            Sign in to access your portal
        </div>

        <div class="login-field">
            <label>Username</label>
            <asp:TextBox ID="txtUsername" runat="server"
                placeholder="Enter your username" />
        </div>

        <div class="login-field">
            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server"
                TextMode="Password"
                placeholder="Enter your password" />
        </div>

        <!-- Admin sees all 3 roles.
             Registered users only see their own role.
             This dropdown is for admin only — 
             normal users are redirected automatically -->
        <div class="login-field" id="roleField" 
             style="display:none;">
            <label>Login as (Admin only)</label>
            <asp:DropDownList ID="ddlAdminRole" runat="server">
                <asp:ListItem Value="admin">
                    System Administrator
                </asp:ListItem>
                <asp:ListItem Value="driver">
                    Bus Driver (view driver portal)
                </asp:ListItem>
                <asp:ListItem Value="passenger">
                    Passenger (view passenger portal)
                </asp:ListItem>
            </asp:DropDownList>
        </div>

        <asp:Button ID="btnLogin" runat="server"
            Text="Sign In"
            CssClass="login-btn"
            OnClick="btnLogin_Click" />

        <asp:Label ID="lblError" runat="server"
            CssClass="login-error" />

        <div style="text-align:center;margin-top:18px;
            font-size:13px;color:#6b7c6b;">
    Don't have an account?
    <a href="/Register.aspx"
       style="color:#1C3D1E;font-weight:600;
              text-decoration:none;">
        Register here
    </a>
</div>

<div style="text-align:center;margin-top:10px;
            font-size:13px;color:#6b7c6b;">
    Forgot your password?
    <a href="/ForgotPassword.aspx"
       style="color:#1C3D1E;font-weight:600;
              text-decoration:none;">
        Reset it here
    </a>
</div>

    </div>
</div>

<script>
    // Show role dropdown only when username is 'admin'
    document.querySelector('[id$="txtUsername"]')
        .addEventListener('input', function() {
        var roleDiv = document.getElementById('roleField');
        roleDiv.style.display =
            this.value.trim().toLowerCase() === 'admin'
            ? 'block' : 'none';
    });
</script>

</form>
</body>
</html>