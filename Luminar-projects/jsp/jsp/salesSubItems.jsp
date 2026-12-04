
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sales Sub Items | Flower Mart</title>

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

    <h2>Add Sales Sub Items</h2>

    <form action="saveSalesSubItems" method="post">

        <label>Flower Name</label>

        <select name="flowerName.id" required>
            <option value="">Select Flower</option>

            <%
            java.util.List<com.flower.entity.FlowerName> flowers =
                (java.util.List<com.flower.entity.FlowerName>)
                request.getAttribute("flowerNames");

            if (flowers != null) {
                for (com.flower.entity.FlowerName flower : flowers) {
            %>

            <option value="<%= flower.getId() %>">
                <%= flower.getFlowerName() %>
            </option>

            <%
                }
            }
            %>
        </select>

        <label>Quantity</label>
        <input type="number" step="0.01" name="quantity"
               placeholder="Enter quantity" required>

        <label>Rate</label>
        <input type="number" step="0.01" name="rate"
               placeholder="Enter rate" required>

        <button type="submit">Save Sales Item</button>

    </form>

    <div class="links">
        <a href="/">Home</a>
        |
        <a href="/viewSalesSubItems">View Sales Items</a>
    </div>

</div>

<footer>
    Flower Mart Management System | 2026
</footer>

</body>
</html>
