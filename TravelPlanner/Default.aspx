<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="TravelPlanner.Default" %>
<%@ Import Namespace="TravelPlanner" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- ===== Hero section ===== -->
    <section class="hero">
        <div class="container">
            <h1>Plan Your Perfect Trip</h1>
            <p>Search destinations across India, plan your itinerary and manage your saved trips &mdash; all in one place.</p>

            <div class="hero-search">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                             placeholder="Search destinations e.g. Goa, Jaipur, Manali..."></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary"
                            Text="Search" OnClick="btnSearch_Click" />
            </div>
        </div>
    </section>

    <!-- ===== Popular destinations (read from the Destinations table) ===== -->
    <section class="section">
        <div class="container">

            <div class="section-head">
                <h2 class="section-title" style="margin-bottom:0;">Popular Destinations</h2>
                <a href="Destinations.aspx">View All &rarr;</a>
            </div>

            <div class="row">
                <asp:Repeater ID="rptDestinations" runat="server">
                    <ItemTemplate>
                        <div class="col-3">
                            <div class="card">
                                <img src='<%# Eval("ImagePath") %>' alt='<%# Eval("DestinationName") %>' class="card-image" />
                                <div class="card-content">
                                    <div class="card-title-row">
                                        <h3><%# Eval("DestinationName") %></h3>
                                        <span class="rating"><%# Helper.Stars(Eval("AverageRating")) %> <%# Eval("RatingText") %></span>
                                    </div>
                                    <p class="card-location"><i class="bi bi-geo-alt"></i> <%# Eval("FullLocation") %></p>
                                    <div class="card-footer-row">
                                        <span class="price"><%# Eval("PriceText") %></span>
                                        <a href='<%# "DestinationDetails.aspx?id=" + Eval("DestinationId") %>'
                                           class="btn btn-outline btn-sm">View Details</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

        </div>
    </section>

</asp:Content>
