<!DOCTYPE html>
<html>
<head>
    <title>Payment - FoodieExpress</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f9f9f9;
            padding: 30px;
        }
        .payment-container {
            max-width: 500px;
            margin: auto;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        h2 { text-align: center; margin-bottom: 20px; }
        .form-group { margin-bottom: 15px; }
        label { font-weight: bold; display: block; margin-bottom: 5px; }
        input[type="text"], input[type="number"], select {
            width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px;
        }
        button {
            width: 100%; padding: 12px;
            background: #f44336; color: white;
            border: none; border-radius: 5px;
            font-size: 16px; cursor: pointer;
        }
        button:hover { background: #d32f2f; }

        #upiField, #cardField { display: none; }
    </style>

    <script>
        function togglePaymentFields() {
            let method = document.getElementById("paymentMethod").value;
            document.getElementById("upiField").style.display = (method === "upi") ? "block" : "none";
            document.getElementById("cardField").style.display = (method === "card") ? "block" : "none";
        }
    </script>
</head>
<body>

<div class="payment-container">
    <h2>Complete Your Payment</h2>
    <form action="processPayment" method="post">
        <div class="form-group">
            <label for="paymentMethod">Select Payment Method:</label>
            <select id="paymentMethod" name="paymentMethod" onchange="togglePaymentFields()">
                <option value="cod">Cash on Delivery</option>
                <option value="upi">UPI</option>
                <option value="card">Credit/Debit Card</option>
            </select>
        </div>

        <!-- UPI Field -->
        <div class="form-group" id="upiField">
            <label for="upiId">Enter UPI ID:</label>
            <input type="text" id="upiId" name="upiId" placeholder="example@upi">
        </div>

        <!-- Card Fields -->
        <div id="cardField">
            <div class="form-group">
                <label for="cardNumber">Card Number:</label>
                <input type="text" id="cardNumber" name="cardNumber" placeholder="1234 5678 9012 3456" maxlength="16">
            </div>
            <div class="form-group">
                <label for="expiryDate">Expiry Date:</label>
                <input type="text" id="expiryDate" name="expiryDate" placeholder="MM/YY">
            </div>
            <div class="form-group">
                <label for="cvv">CVV:</label>
                <input type="password" id="cvv" name="cvv" placeholder="123" maxlength="3">
            </div>
        </div>

        <button type="submit">Pay Now</button>
    </form>
</div>

</body>
</html>