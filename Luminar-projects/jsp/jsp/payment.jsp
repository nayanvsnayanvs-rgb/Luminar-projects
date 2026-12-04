
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.flower.entity.SalesMain" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment | Flower Mart</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background: white;
        color: #333;
    }

    header {
        padding: 22px 8%;
        border-bottom: 1px solid #eeeeee;
    }

    .logo {
        color: #a33c70;
        font-size: 26px;
        font-weight: bold;
        letter-spacing: 2px;
    }

    .container {
        width: 90%;
        max-width: 480px;
        margin: 65px auto;
        padding: 35px;
        border: 1px solid #f0dce6;
        border-radius: 14px;
        box-shadow: 0 5px 20px rgba(150, 50, 100, 0.08);
    }

    h2 {
        text-align: center;
        color: #9b3c6c;
        margin-bottom: 30px;
    }

    label {
        display: block;
        margin-bottom: 9px;
        color: #555;
        font-weight: bold;
    }

    input, select {
        width: 100%;
        padding: 12px;
        margin-bottom: 22px;
        border: 1px solid #e5cbd8;
        border-radius: 7px;
        outline: none;
        font-size: 15px;
        background: white;
    }

    input:focus, select:focus {
        border-color: #a33c70;
    }

    button {
        width: 100%;
        padding: 13px;
        background: #a33c70;
        color: white;
        border: none;
        border-radius: 7px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
    }

    button:hover {
        background: #87365f;
    }

    .links {
        text-align: center;
        margin-top: 22px;
    }

    .links a {
        color: #9b3c6c;
        text-decoration: none;
        margin: 0 8px;
        font-size: 14px;
    }

    footer {
        text-align: center;
        color: #888;
        margin-top: 50px;
        padding: 20px;
    }
</style>
</head>

<body>

<header>
    <div class="logo">FLOWER MART</div>
</header>

<div class="container">

    <h2>Add Payment</h2>

    <form action="savePayment" method="post">

        <label>Sale ID</label>

        <select name="salesMain.id" required>
            <option value="">Select Sale ID</option>

            <%
            List<SalesMain> salesMains =
                (List<SalesMain>) request.getAttribute("salesMains");

            if (salesMains != null) {
                for (SalesMain sale : salesMains) {
            %>

            <option value="<%= sale.getId() %>">
                <%= sale.getId() %>
            </option>

            <%
                }
            }
            %>
        </select>

        <label>Payment Date</label>
        <input type="date" name="date" required>

        <label>Payment Mode</label>
        <select name="mode" required>
            <option value="">Select Mode</option>
            <option value="Cash">Cash</option>
            <option value="Card">Card</option>
            <option value="UPI">UPI</option>
        </select>

        <button type="submit">Save Payment</button>

    </form>

    <div class="links">
        <a href="/">Home</a>
        |
        <a href="/viewPayments">View Payments</a>
    </div>

</div>

<footer>
    Flower Mart Management System | 2026
</footer>

</body>
</html>
