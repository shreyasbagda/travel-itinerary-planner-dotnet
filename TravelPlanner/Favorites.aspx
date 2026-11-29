<%@ Page Title="Favorites" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Favorites.aspx.cs" Inherits="TravelPlanner.Favorites" %>
<%@ Import Namespace="TravelPlanner" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-header">
        <div class="container">
            <h1>My Favorites</h1>
            <p>Destinations you have saved for later.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">

            <p class="text-muted" style="font-size:13px; margin-bottom:12px;">
                <asp:Literal ID="litCount" runat="server"></asp:Literal></p>

            <asp:Label ID="lblMessage" runat="server" CssClass="message message-success"></asp:Label>

            <div class="row" style="margin-top:14px;">
                <asp:Repeater ID="rptFavorites" runat="server" OnItemCommand="rptFavorites_ItemCommand">
                    <ItemTemplate>
                        <div class="col-3">
                            <div class="card">
                                <img src='<%# Eval("ImagePath") %>' alt='<%# Eval("DestinationName") %>' class="card-image" />
                                <div class="card-content">
                                    <div class="card-title-row">
                                        <h3><%# Eval("DestinationName") %></h3>
                                        <i class="bi bi-heart-fill" style="color:#DC3545;"></i>
                                    </div>
                                    <p class="card-location">
                                        <i class="bi bi-geo-alt"></i> <%# Eval("FullLocation") %>
                                        <span class="stars" style="margin-left:8px; font-size:12px;"><%# Helper.Stars(Eval("AverageRating")) %></span>
                                    </p>
                                    <div class="card-footer-row">
                                        <span class="price"><%# Eval("PriceText") %></span>
                                        <asp:LinkButton ID="btnRemove" runat="server"
                                                        CssClass="btn btn-danger-outline btn-sm"
                                                        CommandName="RemoveFavorite"
                                                        CommandArgument='<%# Eval("DestinationId") %>'
                                                        Text="Remove" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
                <div class="empty-box">
                    <p style="font-size:15px; font-weight:500; color:#212529;">No saved destinations yet</p>
                    <p style="margin-top:6px;">Open a destination and click Add to Favorites to save it here.</p>
                    <a href="Destinations.aspx" class="btn btn-primary" style="margin-top:14px;">Explore Destinations</a>
                </div>
            </asp:Panel>

        </div>
    </section>

</asp:Content>
