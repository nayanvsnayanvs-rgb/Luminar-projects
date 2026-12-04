
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Customer | Flower Mart</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background: #ffffff;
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

    input {
        width: 100%;
        padding: 12px;
        margin-bottom: 22px;
        border: 1px solid #e5cbd8;
        border-radius: 7px;
        outline: none;
        font-size: 15px;
    }

    input:focus {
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

    <h2>Add Customer</h2>

    <form action="/saveCustomer" method="post">

        <label>Customer Name</label>
        <input type="text" name="name"
               placeholder="Enter customer name" required>

        <label>Phone Number</label>
        <input type="tel" name="phone"
               placeholder="Enter phone number" required>

        <button type="submit">Save Customer</button>

    </form>

    <div class="links">
        <a href="/">Home</a>
        |
        <a href="/viewCustomers">View Customers</a>
    </div>

</div>

<footer>
    Flower Mart Management System | 2026
</footer>

</body>
</html>
