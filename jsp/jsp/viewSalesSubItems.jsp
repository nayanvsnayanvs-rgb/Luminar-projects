
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.flower.entity.SalesSubItems" %>

<html>
<head>
    <title>View Sales Sub Items</title>
</head>
<body>

<h2>Sales Sub Items Details</h2>

<table border="1" cellpadding="10">
    <tr>
        <th>ID</th>
        <th>Flower ID</th>
        <th>Quantity</th>
        <th>Rate</th>
    </tr>

<%
List<SalesSubItems> items =
    (List<SalesSubItems>) request.getAttribute("salesSubItems");

if (items != null) {
    for (SalesSubItems item : items) {
%>
    <tr>
        <td><%= item.getId() %></td>
        <td><%= item.getFlowerName().getId() %></td>
        <td><%= item.getQuantity() %></td>
        <td><%= item.getRate() %></td>
    </tr>
<%
    }
}
%>

</table>

<br>
<a href="addSalesSubItems">Add Sales Sub Items</a>

</body>
</html>
