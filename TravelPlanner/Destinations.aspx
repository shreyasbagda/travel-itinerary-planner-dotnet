<%@ Page Title="Destinations" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Destinations.aspx.cs" Inherits="TravelPlanner.Destinations" %>
<%@ Import Namespace="TravelPlanner" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-header">
        <div class="container">
            <h1>Explore Destinations</h1>
            <p>Browse popular Indian destinations and find your next trip.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">

            <!-- ===== Search ===== -->
            <div style="display:flex; gap:12px;">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control"
                             placeholder="Search destinations..." Width="420px"></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary"
                            Text="Search" OnClick="btnSearch_Click" />
                <asp:Button ID="btnClear" runat="server" CssClass="btn btn-outline"
                            Text="Clear" OnClick="btnClear_Click" />
            </div>

            <!-- ===== Category filter (values come from the Categories table) ===== -->
            <div class="filters">
                <a href='<%= ChipUrl(0) %>' class='<%= ChipClass(0) %>'>All</a>
                <asp:Repeater ID="rptCategories" runat="server">
                    <ItemTemplate>
                        <a href='<%# ChipUrl(Eval("CategoryId")) %>'
                           class='<%# ChipClass(Eval("CategoryId")) %>'><%# Eval("CategoryName") %></a>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <p class="text-muted" style="font-size:13px; margin-bottom:20px;">
                <asp:Literal ID="litCount" runat="server"></asp:Literal></p>

            <!-- ===== Results ===== -->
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

            <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
                <div class="empty-box">
                    <p style="font-size:15px; font-weight:500; color:#212529;">No destinations found</p>
                    <p style="margin-top:6px;">Try another name, or choose a different category.</p>
                </div>
            </asp:Panel>

        </div>
    </section>

</asp:Content>
