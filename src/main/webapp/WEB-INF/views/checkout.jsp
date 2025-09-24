<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout - FoodieExpress</title>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/checkout.css' />">

    <script>
        function toggleFields() {
            let method = document.querySelector('input[name="paymentMethod"]:checked')?.value;
            document.getElementById("upiField").style.display = (method === "UPI") ? "block" : "none";
            document.getElementById("cardField").style.display = (method === "Card") ? "block" : "none";
        }
    </script>
</head>
<body>
    <div class="checkout-container">
        <h2>Checkout</h2>
        <p>Select a payment method:</p>

        <form action="${pageContext.request.contextPath}/processPayment" method="post">
            <label>
                <input type="radio" name="paymentMethod" value="UPI" required onclick="toggleFields()"> UPI
            </label><br>
            <label>
                <input type="radio" name="paymentMethod" value="Card" onclick="toggleFields()"> Credit/Debit Card
            </label><br>
            <label>
                <input type="radio" name="paymentMethod" value="COD" onclick="toggleFields()"> Cash on Delivery
            </label><br><br>

            <!-- UPI Field -->
            <div id="upiField" class="hidden">
                <label for="upiId">Enter UPI ID:</label>
                <input type="text" id="upiId" name="upiId" placeholder="example@upi">
            </div>

            <!-- Card Fields -->
            <div id="cardField" class="hidden">
                <div class="form-group">
                    <label for="cardNumber">Card Number:</label>
                    <input type="text" id="cardNumber" name="cardNumber" maxlength="16" placeholder="1234 5678 9012 3456">
                </div>
                <div class="form-group">
                    <label for="expiryDate">Expiry Date:</label>
                    <input type="text" id="expiryDate" name="expiryDate" placeholder="MM/YY">
                </div>
                <div class="form-group">
                    <label for="cvv">CVV:</label>
                    <input type="password" id="cvv" name="cvv" maxlength="3" placeholder="123">
                </div>
            </div>

            <button type="submit" class="btn">Pay Now</button>
        </form>

        <a href="${pageContext.request.contextPath}/cart" class="btn back-btn">Back to Cart</a>
    </div>
</body>
</html>