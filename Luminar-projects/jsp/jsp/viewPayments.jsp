<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.flower.entity.Payment" %>

<html>
<head>
    <title>View Payments</title>
</head>
<body>
    <h2>Payment Details</h2>

    <table border="1">
        <tr>
            <th>ID</th>
            <th>Sale ID</th>
            <th>Payment Date</th>
            <th>Payment Mode</th>
        </tr>

        <%
            List<Payment> payments =
                (List<Payment>) request.getAttribute("payments");

            for (Payment p : payments) {
        %>
        <tr>
            <td><%= p.getId() %></td>
            <%= p.getSalesMain().getId() %>
            <td><%= p.getDate() %></td>
            <td><%= p.getMode() %></td>
        </tr>
        <% } %>
    </table>

    <br>
    <a href="addPayment">Add Payment</a>
</body>
</html>