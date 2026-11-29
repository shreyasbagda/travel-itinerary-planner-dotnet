<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="TravelPlanner.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="form-page">
        <div class="container">
            <div class="form-card">

                <h1>Welcome Back</h1>
                <p class="subtitle">Login to your Travel Planner account</p>

                <div class="form-group">
                    <label class="form-label">Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                 TextMode="Email" placeholder="Enter your email"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="form-label">Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"
                                 TextMode="Password" placeholder="Enter your password"></asp:TextBox>
                </div>

                <asp:Button ID="btnLogin" runat="server" CssClass="btn btn-primary btn-block"
                            Text="Login" OnClick="btnLogin_Click" />

                <asp:Label ID="lblMessage" runat="server" CssClass="message message-error"></asp:Label>

                <p class="form-footer-text">
                    Don't have an account? <a href="Register.aspx">Create Account</a>
                </p>

            </div>
        </div>
    </section>

</asp:Content>
