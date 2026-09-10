<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="TechGurusGroup13.Register" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register — Forte Bus Depot</title>
    <meta charset="UTF-8" />
    <meta name="viewport" 
          content="width=device-width, initial-scale=1.0"/>
    <link href="<%= ResolveUrl("~/Content/Site.css") %>"
          rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-wrapper">
    <div class="register-box">

        <div class="login-logo">
            <div class="login-logo-title">FORTE BUS</div>
            <div class="login-logo-sub">
                Transit Management System
            </div>
        </div>

        <div class="login-title">Create Account</div>
        <div class="login-sub">
            Register to use the Forte Bus Depot system
        </div>

        <!-- STEP INDICATOR -->
        <div class="reg-steps">
            <div class="reg-step" id="ind1">
                <div class="reg-step-num">1</div>
                <div class="reg-step-label">Personal</div>
            </div>
            <div class="reg-step-line"></div>
            <div class="reg-step" id="ind2">
                <div class="reg-step-num">2</div>
                <div class="reg-step-label">Account</div>
            </div>
            <div class="reg-step-line"></div>
            <div class="reg-step" id="ind3">
                <div class="reg-step-num">3</div>
                <div class="reg-step-label">Confirm</div>
            </div>
        </div>

        <!-- STEP 1 -->
        <div id="divStep1">
            <div class="login-field">
                <label>Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server"
                    placeholder="Enter your full name" />
            </div>
            <div class="login-field">
                <label>ID Number</label>
                <asp:TextBox ID="txtIDNumber" runat="server"
                    placeholder="13-digit SA ID number" />
            </div>
            <div class="login-field">
                <label>Phone Number</label>
                <asp:TextBox ID="txtPhone" runat="server"
                    placeholder="e.g. 072 123 4567" />
            </div>
            <div class="login-field">
                <label>Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server"
                    placeholder="your@email.com" />
            </div>
            <div class="login-field">
                <label>Register as</label>
                <asp:DropDownList ID="ddlRole" runat="server">
                    <asp:ListItem Value="passenger">
                        Passenger
                    </asp:ListItem>
                    <asp:ListItem Value="driver">
                        Bus Driver
                    </asp:ListItem>
                </asp:DropDownList>
            </div>
            <asp:Label ID="lblStep1Err" runat="server"
                CssClass="login-error" />
            <button type="button" class="login-btn"
                onclick="goStep2()">
                Next →
            </button>
        </div>

        <!-- STEP 2 -->
        <div id="divStep2" style="display:none;">
            <div class="login-field">
                <label>Choose Username</label>
                <asp:TextBox ID="txtUsername" runat="server"
                    placeholder="Choose a username" />
            </div>
            <div class="login-field">
                <label>Choose Password</label>
                <asp:TextBox ID="txtPassword" runat="server"
                    TextMode="Password"
                    placeholder="Minimum 6 characters" />
            </div>
            <div class="login-field">
                <label>Confirm Password</label>
                <asp:TextBox ID="txtConfirmPass" runat="server"
                    TextMode="Password"
                    placeholder="Re-enter your password" />
            </div>
            <asp:Label ID="lblStep2Err" runat="server"
                CssClass="login-error" />
            <div style="display:flex;gap:10px;margin-top:8px;">
                <button type="button" class="login-btn"
                    style="background:rgba(28,61,30,0.15);
                           color:#1C3D1E;flex:1;"
                    onclick="goStep1()">
                    ← Back
                </button>
                <button type="button" class="login-btn"
                    style="flex:2;"
                    onclick="goStep3()">
                    Next →
                </button>
            </div>
        </div>

        <!-- STEP 3 -->
        <div id="divStep3" style="display:none;">
            <div class="reg-confirm-box">
                <div class="reg-confirm-title">
                    Confirm your details
                </div>
                <div class="reg-confirm-row">
                    <span class="reg-confirm-key">Full Name</span>
                    <span class="reg-confirm-val" 
                        id="cName"></span>
                </div>
                <div class="reg-confirm-row">
                    <span class="reg-confirm-key">ID Number</span>
                    <span class="reg-confirm-val" 
                        id="cID"></span>
                </div>
                <div class="reg-confirm-row">
                    <span class="reg-confirm-key">Phone</span>
                    <span class="reg-confirm-val" 
                        id="cPhone"></span>
                </div>
                <div class="reg-confirm-row">
                    <span class="reg-confirm-key">Email</span>
                    <span class="reg-confirm-val" 
                        id="cEmail"></span>
                </div>
                <div class="reg-confirm-row">
                    <span class="reg-confirm-key">Username</span>
                    <span class="reg-confirm-val" 
                        id="cUser"></span>
                </div>
                <div class="reg-confirm-row">
                    <span class="reg-confirm-key">Role</span>
                    <span class="reg-confirm-val" 
                        id="cRole"></span>
                </div>
            </div>

            <div class="reg-terms">
                <asp:CheckBox ID="chkTerms" runat="server" />
                <label>
                    I agree to the 
                    <strong>Terms and Conditions</strong>
                </label>
            </div>

            <asp:Label ID="lblRegErr" runat="server"
                CssClass="login-error" />

            <div style="display:flex;gap:10px;margin-top:8px;">
                <button type="button" class="login-btn"
                    style="background:rgba(28,61,30,0.15);
                           color:#1C3D1E;flex:1;"
                    onclick="goStep2()">
                    ← Back
                </button>
                <asp:Button ID="btnRegister" runat="server"
                    Text="Create Account"
                    CssClass="login-btn"
                    style="flex:2;border:none;cursor:pointer;"
                    OnClick="btnRegister_Click" />
            </div>
        </div>

        <!-- SUCCESS -->
        <div id="divSuccess" style="display:none;">
            <div class="reg-success-box">
                <div class="reg-success-icon">✅</div>
                <div class="reg-success-title">
                    Account Created!
                </div>
                <asp:Label ID="lblSuccessMsg" runat="server"
                    CssClass="reg-success-sub" />
            </div>
            <a href="/Login.aspx" class="login-btn"
                style="display:block;text-align:center;
                       text-decoration:none;margin-top:16px;">
                Go to Login →
            </a>
        </div>

        <div class="reg-login-link" id="backToLogin">
            Already have an account?
            <a href="/Login.aspx">Sign in here</a>
        </div>

    </div>
</div>

<script>
    function getVal(id) {
        var el = document.querySelector('[id$="' + id + '"]');
        return el ? el.value.trim() : '';
    }

    function showErr(id, msg) {
        var el = document.querySelector('[id$="' + id + '"]');
        if (el) el.innerText = msg;
    }

    function clearErr(id) {
        var el = document.querySelector('[id$="' + id + '"]');
        if (el) el.innerText = '';
    }

    function getRoleText() {
        var el = document.querySelector('[id$="ddlRole"]');
        return el ? el.options[el.selectedIndex].text : '';
    }

    // ── VALIDATORS ────────────────────────────────────────
    function isValidName(val) {
        // At least 2 words, letters only
        return /^[a-zA-Z]+(\s[a-zA-Z]+)+$/.test(val);
    }

    function isValidID(val) {
        // Exactly 13 digits
        return /^\d{13}$/.test(val);
    }

    function isValidPhone(val) {
        // 10 digits, may have spaces or dashes
        return /^(\d[\s-]?){10}$/.test(
            val.replace(/\s|-/g, ''));
    }

    function isValidEmail(val) {
        return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(val);
    }

    function isValidPassword(val) {
        // Min 6 chars, 1 uppercase, 1 lowercase,
        // 1 number, 1 special character
        var minLen = val.length >= 6;
        var hasUpper = /[A-Z]/.test(val);
        var hasLower = /[a-z]/.test(val);
        var hasNum = /[0-9]/.test(val);
        var hasSpec = /[!@#$%^&*()_+\-=\[\]{}|;':",.<>?\/\\`~]/.test(val);
        return minLen && hasUpper && hasLower
            && hasNum && hasSpec;
    }

    function isValidUsername(val) {
        // 4-20 chars, letters, numbers, underscores only
        return /^[a-zA-Z0-9_]{4,20}$/.test(val);
    }

    // ── STEP NAVIGATION ───────────────────────────────────
    function setActive(step) {
        for (var i = 1; i <= 3; i++) {
            var el = document.getElementById('ind' + i);
            if (el) el.className =
                'reg-step' + (i <= step ? ' active' : '');
        }
    }

    function hideAll() {
        ['divStep1', 'divStep2', 'divStep3', 'divSuccess']
            .forEach(function (id) {
                var el = document.getElementById(id);
                if (el) el.style.display = 'none';
            });
    }

    function goStep1() {
        hideAll();
        document.getElementById('divStep1')
            .style.display = 'block';
        setActive(1);
    }

    function goStep2() {
        clearErr('lblStep1Err');

        var name = getVal('txtFullName');
        var id = getVal('txtIDNumber');
        var phone = getVal('txtPhone');
        var email = getVal('txtEmail');

        if (!name) {
            showErr('lblStep1Err',
                '⚠️ Full name is required.');
            return;
        }
        if (!isValidName(name)) {
            showErr('lblStep1Err',
                '⚠️ Enter your full name ' +
                '(first and last name, letters only).');
            return;
        }
        if (!id) {
            showErr('lblStep1Err',
                '⚠️ ID number is required.');
            return;
        }
        if (!isValidID(id)) {
            showErr('lblStep1Err',
                '⚠️ ID number must be exactly 13 digits.');
            return;
        }
        if (!phone) {
            showErr('lblStep1Err',
                '⚠️ Phone number is required.');
            return;
        }
        if (!isValidPhone(phone)) {
            showErr('lblStep1Err',
                '⚠️ Enter a valid 10-digit phone number.');
            return;
        }
        if (!email) {
            showErr('lblStep1Err',
                '⚠️ Email address is required.');
            return;
        }
        if (!isValidEmail(email)) {
            showErr('lblStep1Err',
                '⚠️ Enter a valid email address ' +
                'e.g. name@example.com');
            return;
        }

        hideAll();
        document.getElementById('divStep2')
            .style.display = 'block';
        setActive(2);
    }

    function goStep3() {
        clearErr('lblStep2Err');

        var user = getVal('txtUsername');
        var pass = getVal('txtPassword');
        var conf = getVal('txtConfirmPass');

        if (!user) {
            showErr('lblStep2Err',
                '⚠️ Username is required.');
            return;
        }
        if (!isValidUsername(user)) {
            showErr('lblStep2Err',
                '⚠️ Username must be 4–20 characters. ' +
                'Letters, numbers and underscores only. ' +
                'No spaces.');
            return;
        }
        if (!pass) {
            showErr('lblStep2Err',
                '⚠️ Password is required.');
            return;
        }
        if (!isValidPassword(pass)) {
            showErr('lblStep2Err',
                '⚠️ Password must be at least 6 characters ' +
                'and include: one uppercase letter (A-Z), ' +
                'one lowercase letter (a-z), ' +
                'one number (0-9), and one special character ' +
                '(e.g. @#$%!).');
            return;
        }
        if (!conf) {
            showErr('lblStep2Err',
                '⚠️ Please confirm your password.');
            return;
        }
        if (pass !== conf) {
            showErr('lblStep2Err',
                '⚠️ Passwords do not match.');
            return;
        }

        // Populate confirm panel
        document.getElementById('cName').textContent =
            getVal('txtFullName');
        document.getElementById('cID').textContent =
            getVal('txtIDNumber');
        document.getElementById('cPhone').textContent =
            getVal('txtPhone');
        document.getElementById('cEmail').textContent =
            getVal('txtEmail');
        document.getElementById('cUser').textContent =
            getVal('txtUsername');
        document.getElementById('cRole').textContent =
            getRoleText();

        hideAll();
        document.getElementById('divStep3')
            .style.display = 'block';
        setActive(3);
    }

    window.onload = function () { goStep1(); };
        </script>

    </form>
</body>
</html>
