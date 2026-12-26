<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="mechtronics.register" %>
<%@ Register Src="~/Header.ascx" TagName="Header" TagPrefix="uc" %>
<%@ Register Src="~/Footer.ascx" TagName="Footer" TagPrefix="uc" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Register | Mechatronics Autonome</title>
    <link href="css/home.css" rel="stylesheet" type="text/css" />
    <link href="css/register.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <uc:Header ID="HeaderControl" runat="server" />

        <main class="register-page">
            <section class="register-card">
                <div class="register-heading">
                    <p class="eyebrow">Create account</p>
                    <h1>Register with us</h1>
                    <p>
                        Create your Mechatronics Autonome marketplace account.
                    </p>
                </div>

                <asp:ValidationSummary ID="ValidationSummary1"
                    runat="server"
                    CssClass="login-validation"
                    ValidationGroup="RegisterGroup" />

                <asp:Label ID="MessageLabel"
                    runat="server"
                    CssClass="login-message"
                    Visible="false" />

                <div class="register-grid">
                    <div class="login-field">
                        <asp:Label ID="NameLabel"
                            runat="server"
                            AssociatedControlID="NameTextBox"
                            Text="Full name" />

                        <asp:TextBox ID="NameTextBox"
                            runat="server"
                            CssClass="login-input"
                            placeholder="Enter your full name" />

                        <asp:RequiredFieldValidator ID="NameRequiredValidator"
                            runat="server"
                            ControlToValidate="NameTextBox"
                            ErrorMessage="Name is required."
                            CssClass="field-error"
                            ValidationGroup="RegisterGroup" />
                    </div>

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
                            ValidationGroup="RegisterGroup" />

                        <asp:RegularExpressionValidator ID="EmailFormatValidator"
                            runat="server"
                            ControlToValidate="EmailTextBox"
                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                            ErrorMessage="Enter a valid email address."
                            CssClass="field-error"
                            ValidationGroup="RegisterGroup" />
                    </div>

                    <div class="login-field">
                        <asp:Label ID="MobileLabel"
                            runat="server"
                            AssociatedControlID="MobileTextBox"
                            Text="Mobile number" />

                        <asp:TextBox ID="MobileTextBox"
                            runat="server"
                            CssClass="login-input"
                            placeholder="Enter your mobile number" />

                        <asp:RequiredFieldValidator ID="MobileRequiredValidator"
                            runat="server"
                            ControlToValidate="MobileTextBox"
                            ErrorMessage="Mobile number is required."
                            CssClass="field-error"
                            ValidationGroup="RegisterGroup" />
                    </div>

                    <div class="login-field">
                        <asp:Label ID="CityLabel"
                            runat="server"
                            AssociatedControlID="CityTextBox"
                            Text="City" />

                        <asp:TextBox ID="CityTextBox"
                            runat="server"
                            CssClass="login-input"
                            placeholder="Enter your city" />

                        <asp:RequiredFieldValidator ID="CityRequiredValidator"
                            runat="server"
                            ControlToValidate="CityTextBox"
                            ErrorMessage="City is required."
                            CssClass="field-error"
                            ValidationGroup="RegisterGroup" />
                    </div>

                    <div class="login-field">
                        <asp:Label ID="StateLabel"
                            runat="server"
                            AssociatedControlID="StateTextBox"
                            Text="State" />

                        <asp:TextBox ID="StateTextBox"
                            runat="server"
                            CssClass="login-input"
                            placeholder="Enter your state" />

                        <asp:RequiredFieldValidator ID="StateRequiredValidator"
                            runat="server"
                            ControlToValidate="StateTextBox"
                            ErrorMessage="State is required."
                            CssClass="field-error"
                            ValidationGroup="RegisterGroup" />
                    </div>

                    <div class="login-field">
                        <asp:Label ID="PincodeLabel"
                            runat="server"
                            AssociatedControlID="PincodeTextBox"
                            Text="Pincode" />

                        <asp:TextBox ID="PincodeTextBox"
                            runat="server"
                            CssClass="login-input"
                            placeholder="Enter your pincode" />

                        <asp:RequiredFieldValidator ID="PincodeRequiredValidator"
                            runat="server"
                            ControlToValidate="PincodeTextBox"
                            ErrorMessage="Pincode is required."
                            CssClass="field-error"
                            ValidationGroup="RegisterGroup" />

                        <asp:RegularExpressionValidator ID="PincodeFormatValidator"
                            runat="server"
                            ControlToValidate="PincodeTextBox"
                            ValidationExpression="^[0-9]{4,10}$"
                            ErrorMessage="Enter a valid pincode."
                            CssClass="field-error"
                            ValidationGroup="RegisterGroup" />
                    </div>
                </div>

                <div class="login-field">
                    <asp:Label ID="AddressLabel"
                        runat="server"
                        AssociatedControlID="AddressTextBox"
                        Text="Address" />

                    <asp:TextBox ID="AddressTextBox"
                        runat="server"
                        CssClass="login-input register-address"
                        TextMode="MultiLine"
                        Rows="3"
                        placeholder="Enter your complete address" />

                    <asp:RequiredFieldValidator ID="AddressRequiredValidator"
                        runat="server"
                        ControlToValidate="AddressTextBox"
                        ErrorMessage="Address is required."
                        CssClass="field-error"
                        ValidationGroup="RegisterGroup" />
                </div>

                <div class="register-grid">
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
                            ValidationGroup="RegisterGroup" />
                    </div>

                    <div class="login-field">
                        <asp:Label ID="ConfirmPasswordLabel"
                            runat="server"
                            AssociatedControlID="ConfirmPasswordTextBox"
                            Text="Confirm password" />

                        <asp:TextBox ID="ConfirmPasswordTextBox"
                            runat="server"
                            CssClass="login-input"
                            TextMode="Password"
                            placeholder="Confirm your password" />

                        <asp:RequiredFieldValidator ID="ConfirmPasswordRequiredValidator"
                            runat="server"
                            ControlToValidate="ConfirmPasswordTextBox"
                            ErrorMessage="Please confirm your password."
                            CssClass="field-error"
                            ValidationGroup="RegisterGroup" />

                        <asp:CompareValidator ID="PasswordCompareValidator"
                            runat="server"
                            ControlToValidate="ConfirmPasswordTextBox"
                            ControlToCompare="PasswordTextBox"
                            ErrorMessage="Passwords do not match."
                            CssClass="field-error"
                            ValidationGroup="RegisterGroup" />
                    </div>
                </div>

                <asp:Button ID="RegisterButton"
                    runat="server"
                    Text="Create account"
                    CssClass="login-button"
                    ValidationGroup="RegisterGroup"
                    />

                <p class="register-link">
                    Already have an account?
                    <a href="Login.aspx">Sign in</a>
                </p>
            </section>
        </main>

        <uc:Footer ID="FooterControl" runat="server" />
    </form>
</body>
</html>