<%@ Page Title="Delete Account" Language="C#" MasterPageFile="~/PortalMaster.Master" AutoEventWireup="true" CodeBehind="DeleteAccount.aspx.cs" Inherits="TechGurusGroup13.DeleteAccount" %>

<asp:Content ID="MainContent"
    ContentPlaceHolderID="MainContent" runat="server">

    <div class="portal-section">🗑 Delete My Account</div>

    <asp:Panel ID="pnlConfirm" runat="server">
        <div class="panel" style="max-width:560px;
                                  margin:0 auto;">
            <div class="panel-body">
                <div class="reg-success-box"
                     style="background:rgba(139,32,32,0.08);
                            border-color:rgba(139,32,32,0.25);">
                    <div style="font-size:40px;">
                        ⚠️
                    </div>
                    <div class="reg-success-title"
                         style="color:#8B2020;">
                        Are you sure you want to
                        delete your account?
                    </div>
                    <div class="reg-success-sub"
                         style="margin-top:8px;">
                        This action is permanent and
                        cannot be undone. All your data
                        will be removed from the system.
                    </div>
                </div>

                <div class="form-field"
                     style="margin-top:20px;">
                    <label>
                        Enter your password to confirm
                    </label>
                    <asp:TextBox ID="txtDelPwd"
                        runat="server"
                        TextMode="Password"
                        placeholder="Enter your password"/>
                </div>

                <div class="form-field">
                    <label>
                        Type DELETE to confirm
                    </label>
                    <asp:TextBox ID="txtDelConfirm"
                        runat="server"
                        placeholder="Type DELETE"/>
                </div>

                <asp:Label ID="lblDelErr"
                    runat="server"
                    CssClass="login-error"/>

                <div class="form-actions"
                     style="margin-top:16px;">
                    <a href="javascript:history.back()"
                       class="btn btn-ghost">
                        Cancel
                    </a>
                    <asp:Button ID="btnDelete"
                        runat="server"
                        Text="Delete My Account"
                        CssClass="btn btn-danger"
                        OnClick="btnDelete_Click"/>
                </div>
            </div>
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlDelDone" runat="server"
        Visible="false">
        <div class="panel" style="max-width:560px;
                                  margin:0 auto;">
            <div class="panel-body">
                <div class="reg-success-box">
                    <div class="reg-success-icon">✅</div>
                    <div class="reg-success-title">
                        Account Deleted
                    </div>
                    <div class="reg-success-sub">
                        Your account has been removed.
                        Thank you for using Forte Bus Depot.
                    </div>
                </div>
                <br/>
                <a href="/Login.aspx"
                   class="login-btn"
                   style="display:block;
                          text-align:center;
                          text-decoration:none;">
                    Back to Login
                </a>
            </div>
        </div>
    </asp:Panel>

</asp:Content>