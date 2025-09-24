<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Products - FoodieExpress</title>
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
    .header-logo {
        font-size: 24px;
        font-weight: bold;
    }
    .header-nav a {
        color: white;
        text-decoration: none;
        margin-left: 20px;
        font-weight: bold;
    }
    .main-content {
        padding: 40px 20px;
        display: flex;
        flex-direction: column;
        align-items: center;
    }
    h1 {
        margin-bottom: 30px;
        font-size: 32px;
        color: #222;
    }
    /* Product list - stacked vertically */
    .product-list {
        display: flex;
        flex-direction: column;
        gap: 20px;
        width: 80%;
        max-width: 900px;
    }
    /* Product box (similar to restaurant-box) */
    .product-box {
        background-color: white;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        padding: 20px;
        display: flex;
        align-items: flex-start;
        gap: 20px;
        transition: transform 0.3s ease-in-out;
    }
    .product-box:hover {
        transform: translateY(-5px);
    }
    .product-image {
        width: 120px;
        height: 120px;
        border-radius: 8px;
        object-fit: cover;
    }
	.product-info {
		    flex-grow: 1;
		    display: flex;
		    flex-direction: column;
		    justify-content: space-between;
		}

		.product-extra {
		    margin-left: auto; /* pushes it to right side */
		    font-size: 14px;
		    font-weight: bold;
		    color: #555;
		    background: #fff3e0;
		    padding: 8px 12px;
		    border-radius: 6px;
		    align-self: flex-start;
		}
    .product-name {
        font-size: 22px;
        font-weight: bold;
        margin-bottom: 8px;
        color: #333;
    }
    .product-description {
        font-size: 16px;
        color: #555;
        margin-bottom: 8px;
    }
    .product-price {
        font-size: 18px;
        font-weight: bold;
        color: #e91e63;
        margin-bottom: 10px;
    }
	/* Quantity box */
	.quantity-input {
	    width: 80px;
	    padding: 10px;
	    font-size: 16px;
	    border: 1px solid #ccc;
	    border-radius: 5px;
	    text-align: center;
	    margin-right: 12px;
	}

	/* Add to Cart button - red theme */
	.add-to-cart-btn {
	    padding: 12px 20px;
	    font-size: 16px;
	    background-color: #f44336; /* red theme */
	    color: white;
	    border: none;
	    border-radius: 6px;
	    cursor: pointer;
	    transition: background 0.3s, transform 0.2s;
	}

	.add-to-cart-btn:hover {
	    background-color: #d32f2f; /* darker red on hover */
	    transform: translateY(-2px);
	}

	/* Align quantity and button in one row */
	.add-to-cart-form {
	    display: flex;
	    align-items: center;
	    margin-top: 10px;
	}
	
</style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <div class="header-logo">FoodieExpress</div>
        <div class="header-nav">
            <a href="/home">Home</a>
            <a href="/restaurants">Restaurants</a>
            <a href="/cart">Cart</a>
            <a href="/login">Login</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <h1>All Products</h1>
        <div class="product-list">
            <c:if test="${not empty products}">
                <c:forEach var="product" items="${products}">
                    <div class="product-box">
                        <img src="${empty product.imageUrl ? 'images/default-product.png' : product.imageUrl}" 
                             alt="${product.name}" class="product-image">
                        <div class="product-info">
                            <div class="product-name">${product.name}</div>
                            <div class="product-price">₹ ${product.price}</div>
							<form action="${pageContext.request.contextPath}/addItem" method="post" class="add-to-cart-form">
							    <input type="hidden" name="productName" value="${product.name}" />
							    <input type="hidden" name="price" value="${product.price}" />
							    <input type="number" name="quantity" value="1" min="1" class="quantity-input" />
							    <button type="submit" class="add-to-cart-btn">Add to Cart</button>
							</form>
                        </div>
						
                    </div>
                </c:forEach>
            </c:if>
            <c:if test="${empty products}">
                <p>No products available.</p>
            </c:if>
        </div>
    </div>
</body>
</html>