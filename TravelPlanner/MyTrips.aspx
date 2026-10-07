<%@ Page Title="My Trips" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyTrips.aspx.cs" Inherits="TravelPlanner.MyTrips" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-header">
        <div class="container">
            <h1>My Trips</h1>
            <p>Manage your upcoming and past bookings.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">

            <asp:Label ID="lblMessage" runat="server" CssClass="message message-success"></asp:Label>

            <asp:Panel ID="pnlTable" runat="server" CssClass="table-card">
                <asp:Repeater ID="rptTrips" runat="server" OnItemCommand="rptTrips_ItemCommand">
                    <HeaderTemplate>
                        <table class="data-table">
                            <tr>
                                <th>Booking ID</th>
                                <th>Destination</th>
                                <th>Travel Date</th>
                                <th>Travelers</th>
                                <th>Amount</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("BookingCode") %></td>
                            <td><%# Eval("DestinationName") %>, <%# Eval("State") %></td>
                            <td><%# Eval("TravelDateText") %></td>
                            <td><%# Eval("NoOfTravelers") %></td>
                            <td><%# Eval("AmountText") %></td>
                            <td><span class='<%# Eval("StatusCss") %>'><%# Eval("StatusName") %></span></td>
                            <td>
                                <a href='<%# "DestinationDetails.aspx?id=" + Eval("DestinationId") %>'
                                   class="btn btn-outline btn-sm">View Details</a>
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
                    <p style="font-size:15px; font-weight:500; color:#212529;">You have not booked any trips yet</p>
                    <p style="margin-top:6px;">Browse the destinations and plan your first trip.</p>
                    <a href="Destinations.aspx" class="btn btn-primary" style="margin-top:14px;">Explore Destinations</a>
                </div>
            </asp:Panel>

        </div>
    </section>

</asp:Content>
