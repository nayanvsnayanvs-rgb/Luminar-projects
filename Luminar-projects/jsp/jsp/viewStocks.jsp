<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<html>
<head>
    <title>View Stocks</title>
</head>
<body>

<h2>Stock Details</h2>

<table border="1" cellpadding="10">
    <tr>
        <th>ID</th>
        <th>Flower ID</th>
        <th>Quantity</th>
        <th>Status</th>
    </tr>

    <%
    java.util.List<com.flower.entity.Stock> stocks =
        (java.util.List<com.flower.entity.Stock>)
        request.getAttribute("stocks");

    if (stocks != null) {
        for (com.flower.entity.Stock stock : stocks) {
    %>

    <tr>
        <td><%= stock.getId() %></td>
        <td><%= stock.getFlowerId() %></td>
        <td><%= stock.getQuantity() %></td>
        <td><%= stock.getStatus() %></td>
    </tr>

    <%
        }
    }
    %>

</table>

<br>
<a href="addStock">Add Stock</a>

</body>
</html>