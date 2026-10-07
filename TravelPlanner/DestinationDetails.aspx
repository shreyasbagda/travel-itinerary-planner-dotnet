<%@ Page Title="Destination Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DestinationDetails.aspx.cs" Inherits="TravelPlanner.DestinationDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container">
        <p class="breadcrumb">
            <a href="Default.aspx">Home</a> /
            <a href="Destinations.aspx">Destinations</a> /
            <span class="current"><asp:Literal ID="litCrumb" runat="server"></asp:Literal></span>
        </p>
    </div>

    <section class="section" style="padding-top:24px;">
        <div class="container">
            <div class="two-col">

                <!-- ===== Left: destination photo ===== -->
                <div class="col-main">
                    <asp:Image ID="imgDestination" runat="server" CssClass="detail-image" />
                </div>

                <!-- ===== Right: destination information ===== -->
                <div class="col-side">

                    <h1 class="detail-title"><asp:Literal ID="litName" runat="server"></asp:Literal></h1>

                    <div class="rating-big">
                        <span class="stars"><asp:Literal ID="litStars" runat="server"></asp:Literal></span>
                        <span class="score"><asp:Literal ID="litScore" runat="server"></asp:Literal></span>
                        <span class="count">(<asp:Literal ID="litCount" runat="server"></asp:Literal>)</span>
                    </div>

                    <div class="detail-row">
                        <i class="bi bi-geo-alt"></i>
                        <asp:Literal ID="litLocation" runat="server"></asp:Literal>
                    </div>

                    <hr class="divider" />

                    <h3 style="font-size:15px; margin-bottom:8px;">About this destination</h3>
                    <p class="text-muted" style="font-size:14px;">
                        <asp:Literal ID="litDescription" runat="server"></asp:Literal></p>

                    <div class="budget-box">
                        <i class="bi bi-wallet2 text-blue" style="font-size:20px;"></i>
                        <span class="label">Estimated Budget</span>
                        <span class="value"><asp:Literal ID="litBudget" runat="server"></asp:Literal></span>
                    </div>

                    <asp:Button ID="btnPlanTrip" runat="server" CssClass="btn btn-primary"
                                Text="Plan This Trip" OnClick="btnPlanTrip_Click" />

                    <asp:Button ID="btnFavorite" runat="server" CssClass="btn btn-outline"
                                Text="Add to Favorites" OnClick="btnFavorite_Click" />

                    <asp:Label ID="lblMessage" runat="server" CssClass="message message-success"></asp:Label>

                </div>

            </div>

            <!-- ===== Reviews ===== -->
            <div style="margin-top:48px;">
                <h2 style="font-size:22px; font-weight:700; margin-bottom:4px;">Reviews &amp; Ratings</h2>
                <p class="text-muted" style="font-size:13px;">
                    <asp:Literal ID="litReviewSummary" runat="server"></asp:Literal></p>

                <div class="card" style="margin-top:16px;">
                    <div class="card-body" style="padding-top:8px; padding-bottom:8px;">

                        <asp:Repeater ID="rptReviews" runat="server">
                            <ItemTemplate>
                                <div class="review">
                                    <div class="review-head">
                                        <span class="review-name"><%# Eval("UserName") %></span>
                                        <span class="stars" style="font-size:13px;"><%# Eval("StarsHtml") %></span>
                                        <span class="review-date"><%# Eval("ReviewDateText") %></span>
                                    </div>
                                    <p class="review-text"><%# Eval("Comment") %></p>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                        <asp:Panel ID="pnlNoReviews" runat="server" Visible="false">
                            <p class="text-muted" style="font-size:13px; padding:18px 0;">
                                No reviews yet. Be the first one to write a review.</p>
                        </asp:Panel>

                    </div>
                </div>

                <!-- write a review -->
                <asp:Panel ID="pnlReviewForm" runat="server" CssClass="review-form">
                    <h3 style="font-size:16px; font-weight:600; margin-bottom:14px;">Write a Review</h3>

                    <div style="display:flex; gap:16px; align-items:flex-end; flex-wrap:wrap;">
                        <div class="form-group" style="margin-bottom:0;">
                            <label class="form-label">Your Rating</label>
                            <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-control" Width="180px">
                                <asp:ListItem Text="5 - Excellent" Value="5"></asp:ListItem>
                                <asp:ListItem Text="4 - Very Good" Value="4"></asp:ListItem>
                                <asp:ListItem Text="3 - Good" Value="3"></asp:ListItem>
                                <asp:ListItem Text="2 - Average" Value="2"></asp:ListItem>
                                <asp:ListItem Text="1 - Poor" Value="1"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="form-group" style="margin-bottom:0; flex:1; min-width:280px;">
                            <label class="form-label">Your Comment</label>
                            <asp:TextBox ID="txtComment" runat="server" CssClass="form-control"
                                         placeholder="Tell other travellers about this place..."></asp:TextBox>
                        </div>
                        <asp:Button ID="btnReview" runat="server" CssClass="btn btn-primary"
                                    Text="Submit Review" OnClick="btnReview_Click" />
                    </div>

                    <asp:Label ID="lblReviewMessage" runat="server" CssClass="message message-error"></asp:Label>
                </asp:Panel>

                <asp:Panel ID="pnlReviewLogin" runat="server" Visible="false" CssClass="review-form">
                    <p style="font-size:14px;">
                        Please <a href="Login.aspx">login</a> to write a review for this destination.</p>
                </asp:Panel>

            </div>

        </div>
    </section>

</asp:Content>
