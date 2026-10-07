<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="TravelPlanner.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="form-page">
        <div class="container">
            <div class="form-card">

                <h1>Create Account</h1>
                <p class="subtitle">Register to start planning your trips</p>

                <div class="form-group">
                    <label class="form-label">Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control"
                                 placeholder="Enter your full name"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="form-label">Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                 TextMode="Email" placeholder="Enter your email"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="form-label">Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"
                                 TextMode="Password" placeholder="Create a password"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="form-label">Confirm Password</label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control"
                                 TextMode="Password" placeholder="Re-enter your password"></asp:TextBox>
                </div>

                <asp:Button ID="btnRegister" runat="server" CssClass="btn btn-primary btn-block"
                            Text="Register" OnClick="btnRegister_Click" />

                <asp:Label ID="lblMessage" runat="server" CssClass="message message-error"></asp:Label>

                <p class="form-footer-text">
                    Already have an account? <a href="Login.aspx">Login</a>
                </p>

            </div>
        </div>
    </section>

</asp:Content>
