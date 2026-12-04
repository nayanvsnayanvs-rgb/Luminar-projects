
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Flower Mart</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #ffffff;
            color: #333333;
        }

        header {
            padding: 22px 8%;
            border-bottom: 1px solid #eeeeee;
        }

        .logo {
            color: #a33c70;
            font-size: 27px;
            font-weight: bold;
            letter-spacing: 2px;
        }

        .hero {
            max-width: 1150px;
            margin: 45px auto;
            padding: 0 25px;
            display: flex;
            align-items: center;
            gap: 45px;
        }

        .hero-text {
            flex: 1;
        }

        .hero-text h1 {
            color: #9b3c6c;
            font-size: 42px;
            margin-bottom: 20px;
        }

        .hero-text p {
            color: #777777;
            font-size: 17px;
            line-height: 1.8;
        }

        .hero img {
            width: 48%;
            height: 320px;
            object-fit: cover;
            border-radius: 15px;
        }

        .section {
            max-width: 1150px;
            margin: 50px auto;
            padding: 0 25px;
        }

        .section h2 {
            text-align: center;
            color: #9b3c6c;
            font-size: 28px;
            margin-bottom: 30px;
        }

        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 22px;
        }

        .card {
            background: #ffffff;
            padding: 25px;
            border: 1px solid #f0dce6;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0, 0, 0, 0.04);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 18px rgba(150, 50, 100, 0.12);
        }

        .card h3 {
            color: #9b3c6c;
            font-size: 21px;
            margin-bottom: 18px;
        }

        .card a {
            display: inline-block;
            padding: 10px 13px;
            margin: 4px 2px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 13px;
            font-weight: bold;
        }

        .add {
            background: #a33c70;
            color: white;
        }

        .view {
            background: #f8eaf1;
            color: #87365f;
        }

        .card a:hover {
            opacity: 0.8;
        }

        footer {
            text-align: center;
            padding: 25px;
            background: #ffffff;
            border-top: 1px solid #eeeeee;
            color: #888888;
            margin-top: 40px;
        }

        @media (max-width: 700px) {
            .hero {
                flex-direction: column;
                margin: 30px auto;
            }

            .hero img {
                width: 100%;
                height: 250px;
            }

            .hero-text h1 {
                font-size: 32px;
            }
        }
    </style>
</head>

<body>

<header>
    <div class="logo">FLOWER MART</div>
</header>

<section class="hero">

    <div class="hero-text">
        <h1>Welcome to Flower Mart</h1>

        <p>
            Fresh Flowers, Beautiful Moments.

            Manage your customers, flower details, rates,
            stock, sales and payments easily with our
            Flower Mart Management System.
        </p>
    </div>

    <img src="https://images.unsplash.com/photo-1490750967868-88aa4486c946?auto=format&fit=crop&w=1000&q=85"
         alt="Aesthetic flower arrangement">

</section>

<section class="section">

    <h2>Management Dashboard</h2>

    <div class="dashboard">

        <div class="card">
            <h3>Customer</h3>
            <a class="add" href="/addCustomer">Add Customer</a>
            <a class="view" href="/viewCustomers">View Customers</a>
        </div>

        <div class="card">
            <h3>Flower Name</h3>
            <a class="add" href="/addFlowerName">Add Flower</a>
            <a class="view" href="/viewFlowerNames">View Flowers</a>
        </div>

        <div class="card">
            <h3>Flower Rate</h3>
            <a class="add" href="/addFlowerRate">Add Rate</a>
            <a class="view" href="/viewFlowerRates">View Rates</a>
        </div>

        <div class="card">
            <h3>Stock</h3>
            <a class="add" href="/addStock">Add Stock</a>
            <a class="view" href="/viewStocks">View Stocks</a>
        </div>

        <div class="card">
            <h3>Sales Main</h3>
            <a class="add" href="/addSalesMain">Add Sales</a>
            <a class="view" href="/viewSalesMain">View Sales</a>
        </div>

        <div class="card">
            <h3>Sales Sub Items</h3>
            <a class="add" href="/addSalesSubItems">Add Items</a>
            <a class="view" href="/viewSalesSubItems">View Items</a>
        </div>

        <div class="card">
            <h3>Payment</h3>
            <a class="add" href="/addPayment">Add Payment</a>
            <a class="view" href="/viewPayments">View Payments</a>
        </div>

    </div>

</section>

<footer>
    Flower Mart Management System | 2026
</footer>

</body>
</html>
