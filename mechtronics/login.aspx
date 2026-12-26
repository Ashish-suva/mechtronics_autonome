<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="mechtronics.login" %>
<%@ Register Src="~/Header.ascx" TagName="Header" TagPrefix="uc" %>
<%@ Register Src="~/Footer.ascx" TagName="Footer" TagPrefix="uc" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Login | Mechatronics Autonome</title>
    <link href="css/home.css" rel="stylesheet" type="text/css" />
    <link href="css/login.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <uc:Header ID="HeaderControl" runat="server" />

        <main class="login-page">
            <section class="login-card">
                <div class="login-heading">
                    <p class="eyebrow">Welcome back</p>
                    <h1>Sign in to your account</h1>
                    <p>
                        Access your Mechatronics Autonome marketplace account.
                    </p>
                </div>

                <asp:ValidationSummary ID="ValidationSummary1"
                    runat="server"
                    CssClass="login-validation"
                    ValidationGroup="LoginGroup" />

                <asp:Label ID="MessageLabel"
                    runat="server"
                    CssClass="login-message"
                    Visible="false" />

                <div class="login-field">
                    <asp:Label ID="EmailLabel"
                        runat="server"
                        AssociatedControlID="EmailTextBox"
                        Text="Email address" />

                    <asp:TextBox ID="EmailTextBox"
                        runat="server"
                        CssClass="login-input"
                        TextMode="Email"
                        placeholder="Enter your email address" />

                    <asp:RequiredFieldValidator ID="EmailRequiredValidator"
                        runat="server"
                        ControlToValidate="EmailTextBox"
                        ErrorMessage="Email address is required."
                        CssClass="field-error"
                        ValidationGroup="LoginGroup" />
                </div>

                <div class="login-field">
                    <asp:Label ID="PasswordLabel"
                        runat="server"
                        AssociatedControlID="PasswordTextBox"
                        Text="Password" />

                    <asp:TextBox ID="PasswordTextBox"
                        runat="server"
                        CssClass="login-input"
                        TextMode="Password"
                        placeholder="Enter your password" />

                    <asp:RequiredFieldValidator ID="PasswordRequiredValidator"
                        runat="server"
                        ControlToValidate="PasswordTextBox"
                        ErrorMessage="Password is required."
                        CssClass="field-error"
                        ValidationGroup="LoginGroup" />
                </div>

                <div class="login-options">
                    <label class="remember-option">
                        <asp:CheckBox ID="RememberMeCheckBox" runat="server" />
                        <span>Remember me</span>
                    </label>

                    <a href="forgot-password.aspx">Forgot password?</a>
                </div>

                <asp:Button ID="LoginButton"
                    runat="server"
                    Text="Sign in"
                    CssClass="login-button"
                    ValidationGroup="LoginGroup"
                     />

                <p class="register-link">
                    Do not have an account?
                    <a href="register.aspx">Create an account</a>
                </p>
            </section>
        </main>

        <uc:Footer ID="FooterControl" runat="server" />
    </form>
</body>
</html>