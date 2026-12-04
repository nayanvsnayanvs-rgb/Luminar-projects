<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<html>
<head>
<title>View Flower Rates</title>
</head>
<body>

<h2>Flower Rate Details</h2>

<table border="1" cellpadding="10">
    <tr>
        <th>ID</th>
        <th>Flower ID</th>
        <th>Date</th>
        <th>Rate</th>
    </tr>

    <%
        java.util.List<com.flower.entity.FlowerRate> rates =
            (java.util.List<com.flower.entity.FlowerRate>) request.getAttribute("flowerRates");

        if (rates != null) {
            for (com.flower.entity.FlowerRate rate : rates) {
    %>
    <tr>
        <td><%= rate.getId() %></td>
        <td><%= rate.getFlowerId() %></td>
        <td><%= rate.getDate() %></td>
        <td><%= rate.getRate() %></td>
    </tr>
    <%
            }
        }
    %>
</table>

<br>
<a href="addFlowerRate">Add Flower Rate</a>

</body>
</html>