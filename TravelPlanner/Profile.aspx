<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="TravelPlanner.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-header">
        <div class="container">
            <h1>My Profile</h1>
            <p>View and manage your account information.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="two-col">

                <!-- ===== Left: profile card ===== -->
                <div class="col-fixed">
                    <div class="card profile-card">
                        <img src="Images/avatar.jpg" alt="Profile photo" class="avatar" />
                        <h2 style="font-size:19px; font-weight:600;">
                            <asp:Literal ID="litName" runat="server"></asp:Literal></h2>
                        <p class="text-muted" style="font-size:13px; margin-top:6px;">
                            <asp:Literal ID="litEmail" runat="server"></asp:Literal></p>
                        <p class="text-muted" style="font-size:12px; margin-top:6px;">
                            Member since <asp:Literal ID="litMember" runat="server"></asp:Literal></p>
                    </div>
                </div>

                <!-- ===== Right: profile information ===== -->
                <div class="col-main">
                    <div class="card">
                        <div class="card-body">

                            <h2 style="font-size:18px; font-weight:600; margin-bottom:16px;">Profile Information</h2>

                            <!-- View mode -->
                            <asp:Panel ID="pnlView" runat="server">
                                <div class="info-row"><span class="k">Name</span>
                                    <span class="v"><asp:Literal ID="litVName" runat="server"></asp:Literal></span></div>
                                <div class="info-row"><span class="k">Email</span>
                                    <span class="v"><asp:Literal ID="litVEmail" runat="server"></asp:Literal></span></div>
                                <div class="info-row"><span class="k">Phone</span>
                                    <span class="v"><asp:Literal ID="litVPhone" runat="server"></asp:Literal></span></div>
                                <div class="info-row"><span class="k">City</span>
                                    <span class="v"><asp:Literal ID="litVCity" runat="server"></asp:Literal></span></div>
                                <br />
                                <asp:Button ID="btnEdit" runat="server" CssClass="btn btn-primary"
                                            Text="Edit Profile" OnClick="btnEdit_Click" />
                            </asp:Panel>

                            <!-- Edit mode (hidden until Edit Profile is clicked) -->
                            <asp:Panel ID="pnlEdit" runat="server" Visible="false">
                                <div class="form-group">
                                    <label class="form-label">Name</label>
                                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Email</label>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Phone</label>
                                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">City</label>
                                    <asp:TextBox ID="txtCity" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary"
                                            Text="Save Changes" OnClick="btnSave_Click" />
                                <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-outline"
                                            Text="Cancel" OnClick="btnCancel_Click" />
                            </asp:Panel>

                            <asp:Label ID="lblMessage" runat="server" CssClass="message message-success"></asp:Label>

                        </div>
                    </div>
                </div>

            </div>
        </div>
    </section>

</asp:Content>
