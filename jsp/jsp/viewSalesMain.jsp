
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.flower.entity.SalesMain" %>

<html>
<head>
    <title>View Sales</title>
</head>
<body>

<h2>Sales Details</h2>

<table border="1" cellpadding="10">
    <tr>
        <th>ID</th>
        <th>Customer ID</th>
        <th>Sales Date</th>
    </tr>

<%
List<SalesMain> sales =
    (List<SalesMain>) request.getAttribute("salesMains");

if (sales != null) {
    for (SalesMain s : sales) {
%>
    <tr>
        <td><%= s.getId() %></td>
        <td><%= s.getCustomer().getId() %></td>
        <td><%= s.getSalesDate() %></td>
    </tr>
<%
    }
}
%>

</table>

<br>
<a href="addSalesMain">Add Sales</a>

</body>
</html>
