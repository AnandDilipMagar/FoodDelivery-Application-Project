<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurants - FoodieExpress</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        background: linear-gradient(to right, #f8a186, #f7d28c);
    }
    .header {
        background-color: #f44336;
        color: white;
        padding: 15px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }
    .header-logo { font-size: 24px; font-weight: bold; }
    .header-nav a {
        color: white; text-decoration: none; margin-left: 20px; font-weight: bold;
    }
    .main-content { padding: 40px 20px; display: flex; flex-direction: column; align-items: center; }
    h1 { margin-bottom: 30px; font-size: 32px; color: #222; }
    .restaurant-list { display: flex; flex-direction: column; gap: 20px; width: 80%; max-width: 900px; }
    .restaurant-box {
        background-color: white; border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        padding: 20px; display: flex; flex-direction: column; gap: 15px;
    }
    .restaurant-header { display: flex; gap: 20px; align-items: flex-start; }
    .restaurant-image { width: 120px; height: 120px; border-radius: 8px; object-fit: cover; }
	.restaurant-info {
	    flex-grow: 1;
	    display: flex;
	    justify-content: space-between; /* pushes button to right */
	    align-items: center;
	}
    .restaurant-name { font-size: 22px; font-weight: bold; margin-bottom: 8px; color: #333; }
    .restaurant-cuisine { font-size: 16px; color: #555; margin-bottom: 8px; }
    .restaurant-contact { font-size: 14px; color: #777; }
    .restaurant-contact span { display: block; margin-top: 4px; }
	.order-btn {
	    padding: 10px 20px;
	    background: #f44336;
	    color: white;
	    border-radius: 5px;
	    text-decoration: none;
	    font-weight: bold;
	    transition: background 0.3s;
	}
	.order-btn:hover {
	    background: #d32f2f;
	}
    .menu-list { display: none; margin-top: 15px; }
    .menu-item { display: flex; justify-content: space-between; margin: 5px 0; }
    .add-btn {
        background: #4CAF50; color: white; border: none; padding: 4px 10px;
        border-radius: 4px; cursor: pointer; font-size: 14px;
    }
    .add-btn:hover { background: #388E3C; }
</style>

<script>
function toggleMenu(id) {
    var menu = document.getElementById("menu-" + id);
    menu.style.display = (menu.style.display === "block") ? "none" : "block";
}
</script>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <div class="header-logo">FoodieExpress</div>
        <div class="header-nav">
            <a href="/home">Home</a>
            <a href="/products">Products</a>
            <a href="/cart">Cart</a>
            <a href="/login">Login</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <h1>All Restaurants</h1>
        <div class="restaurant-list">
            <c:forEach var="restaurant" items="${restaurants}">
                <div class="restaurant-box">
                    <div class="restaurant-header">
                        <img src="${empty restaurant.imageUrl ? 'images/default-restaurant.png' : restaurant.imageUrl}" 
                             alt="${restaurant.name}" class="restaurant-image">
                        <div class="restaurant-info">
                            <div class="restaurant-name">${restaurant.name}</div>
                            <div class="restaurant-cuisine">📍 ${restaurant.address}</div>
                            <div class="restaurant-contact">
                                <span>☎ ${restaurant.phone}</span>
                                <span>✉ ${restaurant.email}</span>
                            </div>
							<!-- Order Now Button aligned right -->
							        <div style="display:flex; align-items:center;">
							            <a href="restaurant/${restaurant.id}/menu" 
							               style="padding:10px 20px; background:#f44336; color:white; 
							                      border-radius:5px; text-decoration:none; font-weight:bold;">
							                Order Now
							            </a>
                        </div>
                    </div>

                    <!-- Menu Items -->
                    <div id="menu-${restaurant.id}" class="menu-list">
                        <c:forEach var="item" items="${restaurant.menuItems}">
                            <div class="menu-item">
                                <span>${item.name} - ₹${item.price}</span>
                                <form action="/cart/add" method="post" style="margin:0;">
                                    <input type="hidden" name="restaurantId" value="${restaurant.id}">
                                    <input type="hidden" name="itemName" value="${item.name}">
                                    <input type="hidden" name="price" value="${item.price}">
                                    <button type="submit" class="add-btn">Add</button>
                                </form>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>