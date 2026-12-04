<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.flower.entity.Customer" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Customers</title>
</head>
<body>

    <h2>Customer List</h2>

    <table border="1">
        <tr>
            <th>ID</th>
            <th>Name</th>
        </tr>

        <%
            List<Customer> customers =
                (List<Customer>) request.getAttribute("customers");

            if (customers != null) {
                for (Customer customer : customers) {
        %>
        <tr>
            <td><%= customer.getId() %></td>
            <td><%= customer.getName() %></td>
        </tr>
        <%
                }
            }
        %>
    </table>

    <br>
    <a href="addCustomer">Add New Customer</a>

</body>
</html>