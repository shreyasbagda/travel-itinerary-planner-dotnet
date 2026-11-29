<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="TravelPlanner.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-header">
        <div class="container">
            <h1>Contact Us</h1>
            <p>Have a question or feedback? Send us a message.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="two-col">

                <!-- ===== Left: contact form ===== -->
                <div class="col-main">
                    <div class="card">
                        <div class="card-body">

                            <h2 style="font-size:18px; font-weight:600; margin-bottom:18px;">Send a Message</h2>

                            <div class="form-group">
                                <label class="form-label">Name</label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control"
                                             placeholder="Enter your name"></asp:TextBox>
                            </div>

                            <div class="form-group">
                                <label class="form-label">Email</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                             TextMode="Email" placeholder="Enter your email"></asp:TextBox>
                            </div>

                            <div class="form-group">
                                <label class="form-label">Message</label>
                                <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control"
                                             TextMode="MultiLine" placeholder="Write your message here..."></asp:TextBox>
                            </div>

                            <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary btn-block"
                                        Text="Submit" OnClick="btnSubmit_Click" />

                            <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>

                        </div>
                    </div>
                </div>

                <!-- ===== Right: contact information ===== -->
                <div class="col-side">

                    <h2 style="font-size:18px; font-weight:600; margin-bottom:16px;">Contact Information</h2>

                    <div class="contact-tile">
                        <div class="icon"><i class="bi bi-envelope-fill"></i></div>
                        <div>
                            <div class="t">Email</div>
                            <div class="s">support@travelplanner.com</div>
                        </div>
                    </div>

                    <div class="contact-tile">
                        <div class="icon"><i class="bi bi-telephone-fill"></i></div>
                        <div>
                            <div class="t">Phone</div>
                            <div class="s">+91 98765 43210</div>
                        </div>
                    </div>

                    <div class="contact-tile">
                        <div class="icon"><i class="bi bi-geo-alt-fill"></i></div>
                        <div>
                            <div class="t">Address</div>
                            <div class="s">Ahmedabad, Gujarat, India</div>
                        </div>
                    </div>

                </div>

            </div>
        </div>
    </section>

</asp:Content>
