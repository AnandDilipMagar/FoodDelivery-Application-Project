<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>FoodieExpress - Home</title>
    <link rel="stylesheet" type="text/css" href="css/home.css">
</head>
<body>

    <!-- Include Header -->
    <%@ include file="header.jsp" %>

	<!-- Hero Section -->
	<section class="hero" style="
	    display: flex;
	    justify-content: center;
	    align-items: center;
	    text-align: center;
	    height: 80vh; /* full screen height */
	    flex-direction: column;
	">
	    <div class="hero-content">
	        <h1 style="
	            font-size: 60px;
	            font-weight: bold;
	            color: #ffffff;
	            text-shadow: 2px 2px 12px rgba(255, 140, 0, 0.9);
	            margin-bottom: 15px;
	        ">
	            Delicious Food, Delivered Fast
	        </h1>

	        <p style="
	            font-size: 24px;
	            font-weight: normal;
	            color: #ffffff;
	            text-shadow: 1px 1px 8px rgba(255, 165, 0, 0.8);
	            margin-bottom: 25px; /* spacing between text and button */
	        ">
	            Order from your favorite restaurants near you.
	        </p>

	        <!-- Order Now Button -->
	        <a href="/products" 
	           style="display:inline-block;
	                  padding:12px 28px;
	                  font-size:28px;
	                  font-weight:bold;
	                  text-decoration:none;
	                  border-radius:30px;
	                  background: linear-gradient(90deg, #ff6600, #ffcc00);
	                  color:white;
	                  box-shadow: 0 4px 12px rgba(0,0,0,0.2);
	                  transition: transform 0.3s ease, box-shadow 0.3s ease;">
	           Order Now
	        </a>
	    </div>
	</section>
            <form action="/restaurants" method="get" class="search-bar">
                <input type="text" name="location" placeholder="Enter your location" required>
                <button type="submit">Find Food</button>
            </form>
        </div>
    </section>

    <!-- Categories -->
    <section class="categories">
        <h2>Popular Categories</h2>
        <div class="category-grid">
            <div class="category-card">
                <img src="images/pizza.jpg" alt="Pizza">
                <h3>Pizza</h3>
            </div>
            <div class="category-card">
                <img src="images/burger.jpg" alt="Burgers">
                <h3>Burgers</h3>
            </div>
            <div class="category-card">
                <img src="images/biryani.jpg" alt="Biryani">
                <h3>Biryani</h3>
            </div>
            <div class="category-card">
                <img src="images/desert.jpg" alt="Desserts">
                <h3>Desserts</h3>
            </div>
        </div>
    </section>

    <!-- Featured Restaurants -->
    <section class="restaurants">
        <h2>Top Restaurants Near You</h2>
        <div class="restaurant-grid">
            <div class="restaurant-card">
                <img src="images/spicy.jpg" alt="Restaurant 1">
                <h3>Spicy Treat</h3>
                <p>⭐ 4.5 • North Indian</p>
            </div>
            <div class="restaurant-card">
                <img src="images/burgerhub.jpg" alt="Restaurant 2">
                <h3>Burger Hub</h3>
                <p>⭐ 4.2 • Fast Food</p>
            </div>
            <div class="restaurant-card">
                <img src="images/pizzapalace.jpg" alt="Restaurant 3">
                <h3>Pizza Palace</h3>
                <p>⭐ 4.7 • Italian</p>
            </div>
        </div>
    </section>

    <!-- Include Footer -->
    <%@ include file="footer.jsp" %>

</body>
</html>