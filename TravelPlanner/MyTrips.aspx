<%@ Page Title="My Trips" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyTrips.aspx.cs" Inherits="TravelPlanner.MyTrips" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-header">
        <div class="container">
            <h1>My Trips</h1>
            <p>Review your saved itineraries and travel dates.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">

            <asp:Label ID="lblMessage" runat="server" CssClass="message message-success"></asp:Label>

            <p class="trip-status-note">Upcoming: before the start date. Ongoing: start date through last day. Completed: after the last day. Status updates when this page loads; cancelled trips stay cancelled. Older trips without an itinerary count as one day.</p>
            <asp:Panel ID="pnlTable" runat="server" CssClass="table-card">
                <asp:Repeater ID="rptTrips" runat="server" OnItemCommand="rptTrips_ItemCommand">
                    <HeaderTemplate>
                        <table class="data-table">
                            <tr>
                                <th>Destination</th>
                                <th>Travel Dates</th>
                                <th>Travelers</th>
                                <th>Estimate</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("DestinationName") %>, <%# Eval("State") %></td>
                            <td><%# Eval("TravelDatesText") %></td>
                            <td><%# Eval("NoOfTravelers") %></td>
                            <td><%# Eval("AmountText") %></td>
                            <td><span class='<%# Eval("StatusCss") %>'><%# Eval("StatusName") %></span></td>
                            <td>
                                <a href='<%# "BookingConfirmation.aspx?code=" + Eval("BookingCode") %>'
                                   class="btn btn-outline btn-sm">View Itinerary</a>
                                <asp:LinkButton ID="btnCancel" runat="server"
                                                CssClass="btn btn-danger-outline btn-sm"
                                                CommandName="CancelTrip"
                                                CommandArgument='<%# Eval("BookingId") %>'
                                                Visible='<%# Eval("StatusName").ToString() == "Upcoming" %>'
                                                Text="Cancel" />
                            </td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>
            </asp:Panel>

            <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
                <div class="empty-box">
                    <p style="font-size:15px; font-weight:500; color:#212529;">You have not saved any trips yet</p>
                    <p style="margin-top:6px;">Browse the destinations and plan your first trip.</p>
                    <a href="Destinations.aspx" class="btn btn-primary" style="margin-top:14px;">Explore Destinations</a>
                </div>
            </asp:Panel>

        </div>
    </section>

</asp:Content>
