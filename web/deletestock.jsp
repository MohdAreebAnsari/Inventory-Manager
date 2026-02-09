<%@ page import="java.sql.*" %>
<%@ page import="DB.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Delete Stock | Inventory Manager</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0, user-scalable=yes">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* ======== Reset & Base Styling ======== */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        :root {
            --primary-color: #4e54c8;
            --secondary-color: #8f94fb;
            --dark-bg: #141E30;
            --darker-bg: #243B55;
            --light-text: #ffffff;
            --card-bg: rgba(255, 255, 255, 0.15);
            --accent-color: #ff6f61;
            --success-color: #4CAF50;
            --text-light: #d6d6d6;
            --warning-color: #ff9800;
            --danger-color: #f44336;
        }

        html, body {
            height: 100%;
        }

        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background: radial-gradient(circle at top left, var(--dark-bg), var(--darker-bg));
            position: relative;
            overflow-x: hidden;
            color: var(--light-text);
        }

        /* Background blobs */
        body::before, body::after {
            content: "";
            position: fixed;
            border-radius: 50%;
            filter: blur(120px);
            opacity: 0.6;
            animation: float 8s infinite alternate;
            z-index: 0;
        }

        body::before {
            width: min(400px, 40vw);
            height: min(400px, 40vw);
            background: var(--primary-color);
            top: -5%;
            left: -5%;
        }

        body::after {
            width: min(350px, 35vw);
            height: min(350px, 35vw);
            background: var(--secondary-color);
            bottom: -5%;
            right: -5%;
        }

        @keyframes float {
            0% { transform: translateY(0px) scale(1); }
            100% { transform: translateY(-20px) scale(1.05); }
        }

        /* ======== Header Styles ======== */
        header {
            background: rgba(20, 30, 48, 0.85);
            backdrop-filter: blur(15px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
            width: 100%;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            color: white;
            font-weight: 700;
            font-size: 1.4rem;
            text-decoration: none;
        }

        .logo-icon {
            color: var(--secondary-color);
            font-size: 1.8rem;
        }

        .logo-text {
            background: linear-gradient(135deg, var(--light-text), var(--secondary-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        nav ul {
            display: flex;
            list-style: none;
            gap: 2rem;
            align-items: center;
        }

        nav a {
            color: #eaeaea;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 0.5rem 1rem;
            border-radius: 8px;
        }

        nav a:hover {
            background: rgba(255, 255, 255, 0.1);
            transform: translateY(-2px);
        }

        .nav-cta {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            padding: 8px 18px;
            border-radius: 8px;
            color: white !important;
        }

        .nav-cta:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(143, 148, 251, 0.4);
        }

        .mobile-toggle {
            display: none;
            background: none;
            border: none;
            color: white;
            font-size: 1.5rem;
            cursor: pointer;
        }

        /* ======== Main Content ======== */
        main {
            flex: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            padding: 2rem;
            position: relative;
            z-index: 1;
            width: 100%;
        }

        /* ======== Page Header ======== */
        .page-header {
            text-align: center;
            margin-bottom: 2.5rem;
            padding: 0 1rem;
            width: 100%;
            max-width: 900px;
        }

        .page-header h1 {
            font-size: 2.8rem;
            color: #fff;
            margin-bottom: 0.5rem;
            background: linear-gradient(135deg, var(--danger-color), var(--warning-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .page-header p {
            color: #d6d6d6;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        /* ======== Warning Banner ======== */
        .warning-banner {
            background: rgba(255, 111, 97, 0.2);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 111, 97, 0.4);
            border-radius: 15px;
            padding: 1.8rem;
            margin-bottom: 2.5rem;
            width: 100%;
            max-width: 900px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
        }

        .warning-title {
            color: #ff6f61;
            font-size: 1.3rem;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .warning-message {
            color: #eaeaea;
            font-size: 1rem;
            line-height: 1.6;
        }

        /* ======== Products Container ======== */
        .products-container {
            width: 100%;
            max-width: 1200px;
            margin-bottom: 2rem;
        }

        /* ======== Product Grid ======== */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 2rem;
            padding: 1rem;
            width: 100%;
        }

        /* ======== Product Card ======== */
        .product-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 111, 97, 0.3);
            border-radius: 15px;
            padding: 2rem;
            transition: all 0.3s ease;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
            position: relative;
            overflow: hidden;
        }

        .product-card::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, var(--danger-color), var(--warning-color));
        }

        .product-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 35px rgba(255, 111, 97, 0.2);
            border-color: rgba(255, 111, 97, 0.6);
        }

        .product-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1.5rem;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .product-title-section {
            flex: 1;
        }

        .product-title {
            font-size: 1.5rem;
            color: var(--danger-color);
            margin-bottom: 0.5rem;
        }

        .product-category {
            color: #d6d6d6;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .product-category i {
            color: var(--secondary-color);
            font-size: 0.8rem;
        }

        .delete-badge {
            background: rgba(255, 111, 97, 0.3);
            color: var(--danger-color);
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
            border: 2px solid rgba(255, 111, 97, 0.6);
        }

        .delete-badge i {
            font-size: 0.9rem;
        }

        .product-content {
            margin-bottom: 1.5rem;
        }

        .product-section {
            margin-bottom: 1.5rem;
        }

        .section-title {
            color: #fff;
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 0.8rem;
            display: flex;
            align-items: center;
            gap: 8px;
            padding-bottom: 0.5rem;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .section-title i {
            color: var(--secondary-color);
            font-size: 1rem;
        }

        .ingredients-list {
            list-style-type: none;
            padding-left: 0;
        }

        .ingredients-list li {
            padding: 6px 0;
            color: #eaeaea;
            font-size: 0.95rem;
            position: relative;
            padding-left: 25px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .ingredients-list li:before {
            content: "?";
            color: var(--secondary-color);
            position: absolute;
            left: 10px;
            font-size: 1.2rem;
        }

        .instructions-list {
            list-style-type: decimal;
            padding-left: 25px;
            color: #eaeaea;
            font-size: 0.95rem;
        }

        .instructions-list li {
            margin-bottom: 0.5rem;
            padding-left: 10px;
        }

        .product-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 1.5rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            flex-wrap: wrap;
            gap: 1rem;
        }

        .product-id {
            color: #d6d6d6;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .product-id i {
            color: var(--secondary-color);
            font-size: 0.9rem;
        }

        .product-actions {
            display: flex;
            gap: 0.8rem;
        }

        .delete-confirm-btn {
            padding: 10px 20px;
            background: linear-gradient(135deg, var(--danger-color), #ff8a80);
            color: white;
            border: none;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
        }

        .delete-confirm-btn:hover {
            background: linear-gradient(135deg, #ff5a4d, #ff7a6a);
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(255, 111, 97, 0.3);
        }

        .cancel-btn {
            padding: 10px 20px;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .cancel-btn:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateY(-2px);
        }

        /* ======== No Products Message ======== */
        .no-products {
            text-align: center;
            padding: 3rem;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            border: 2px dashed rgba(255, 255, 255, 0.2);
            margin-bottom: 2rem;
            max-width: 600px;
            margin: 0 auto 2rem;
        }

        .no-products i {
            font-size: 3rem;
            color: var(--secondary-color);
            margin-bottom: 1rem;
            opacity: 0.5;
        }

        .no-products h3 {
            color: white;
            margin-bottom: 0.5rem;
        }

        .no-products p {
            color: #d6d6d6;
            margin-bottom: 1.5rem;
        }

        /* ======== Back Button ======== */
        .back-container {
            text-align: center;
            margin-top: 2rem;
        }

        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 12px 25px;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .back-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(78, 84, 200, 0.4);
        }

        /* ======== Footer Styles ======== */
        footer {
            background: rgba(20, 30, 48, 0.9);
            backdrop-filter: blur(15px);
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            padding: 2rem 1.5rem 70px;
            color: #d6d6d6;
            z-index: 100;
            width: 100%;
            margin-top: auto;
        }

        .footer-content {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            gap: 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }

        .footer-section {
            flex: 1;
            min-width: 250px;
        }

        .footer-logo {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 1rem;
            color: white;
            font-weight: 600;
            font-size: 1.2rem;
            text-decoration: none;
        }

        .footer-logo i {
            color: var(--secondary-color);
        }

        .footer-about {
            font-size: 0.9rem;
            line-height: 1.5;
        }

        .footer-heading {
            color: white;
            margin-bottom: 1.2rem;
            font-size: 1.1rem;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .footer-heading i {
            color: var(--secondary-color);
            font-size: 1.2rem;
        }

        .footer-links {
            list-style: none;
        }

        .footer-links li {
            margin-bottom: 0.7rem;
        }

        .footer-links a {
            color: #d6d6d6;
            text-decoration: none;
            transition: color 0.3s;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .footer-links a:hover {
            color: var(--secondary-color);
        }

        .footer-contact p {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 0.8rem;
            font-size: 0.9rem;
        }

        .social-icons {
            display: flex;
            gap: 1rem;
            margin-top: 1.5rem;
        }

        .social-icons a {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            text-decoration: none;
            transition: all 0.3s;
        }

        .social-icons a:hover {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            transform: translateY(-3px);
        }

        .footer-bottom {
            text-align: center;
            padding: 1rem;
            background: rgba(10, 20, 38, 0.95);
            backdrop-filter: blur(15px);
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 0.85rem;
            color: #aaa;
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            z-index: 999;
            box-shadow: 0 -4px 20px rgba(0, 0, 0, 0.2);
        }

        .footer-bottom p {
            max-width: 1200px;
            margin: 0 auto;
        }

        /* ======== Delete Confirmation Modal ======== */
        .delete-modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.8);
            backdrop-filter: blur(5px);
            z-index: 2000;
            align-items: center;
            justify-content: center;
        }

        .modal-content {
            background: rgba(20, 30, 48, 0.95);
            border: 1px solid rgba(255, 111, 97, 0.3);
            border-radius: 15px;
            padding: 2.5rem;
            max-width: 500px;
            width: 90%;
            text-align: center;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.5);
        }

        .modal-icon {
            font-size: 4rem;
            color: var(--danger-color);
            margin-bottom: 1.5rem;
        }

        .modal-title {
            color: #fff;
            font-size: 1.5rem;
            margin-bottom: 1rem;
        }

        .modal-message {
            color: #d6d6d6;
            margin-bottom: 2rem;
            line-height: 1.6;
        }

        .modal-actions {
            display: flex;
            gap: 1rem;
            justify-content: center;
        }

        .modal-btn {
            padding: 12px 30px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
            font-size: 1rem;
            min-width: 120px;
        }

        .modal-cancel {
            background: rgba(255, 255, 255, 0.1);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .modal-cancel:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateY(-2px);
        }

        .modal-confirm {
            background: linear-gradient(135deg, var(--danger-color), var(--accent-color));
            color: white;
        }

        .modal-confirm:hover {
            background: linear-gradient(135deg, #ff5a4d, #ff7a6a);
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(255, 111, 97, 0.4);
        }

        /* ======== Responsive Design ======== */
        @media (max-width: 1024px) {
            .product-grid {
                grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            }
        }

        @media (max-width: 768px) {
            header {
                padding: 1rem;
                flex-wrap: wrap;
            }
            
            .logo {
                font-size: 1.2rem;
            }
            
            nav {
                display: none;
                width: 100%;
                order: 3;
                margin-top: 1rem;
            }
            
            nav.active {
                display: block;
            }
            
            nav ul {
                flex-direction: column;
                gap: 1rem;
                align-items: flex-start;
            }
            
            .mobile-toggle {
                display: block;
            }
            
            .page-header h1 {
                font-size: 2.2rem;
            }
            
            .product-grid {
                grid-template-columns: 1fr;
                max-width: 500px;
                margin: 0 auto;
            }
            
            .product-card {
                padding: 1.5rem;
            }
            
            .product-header {
                flex-direction: column;
            }
            
            .product-footer {
                flex-direction: column;
                align-items: stretch;
            }
            
            .product-actions {
                justify-content: center;
            }
            
            .delete-badge {
                align-self: flex-start;
            }
            
            .modal-actions {
                flex-direction: column;
            }
            
            .modal-btn {
                width: 100%;
            }
        }

        @media (max-width: 480px) {
            body::before, body::after {
                display: none;
            }
            
            .page-header h1 {
                font-size: 1.8rem;
            }
            
            .product-card {
                padding: 1.2rem;
                margin: 0 0.5rem 1rem 0.5rem;
            }
            
            .product-title {
                font-size: 1.3rem;
            }
            
            .delete-confirm-btn {
                padding: 10px 16px;
                font-size: 0.9rem;
            }
            
            footer {
                padding: 1.5rem 1rem;
            }
            
            .footer-content {
                flex-direction: column;
                gap: 2rem;
            }
            
            .mobile-toggle {
                font-size: 1.3rem;
            }
        }
    </style>
</head>
<body>
    <!-- Header Section -->
    <header>
        <a href="#" class="logo">
            <i class="fas fa-boxes logo-icon"></i>
            <span class="logo-text">Inventory Manager</span>
        </a>
        
        <button class="mobile-toggle" id="mobileToggle">
            <i class="fas fa-bars"></i>
        </button>
        
        <nav id="mainNav">
            <ul>
                <li><a href="home.jsp"><i class="fas fa-home"></i> Home</a></li>
                <li><a href="mystock.jsp"><i class="fas fa-box"></i> My Products</a></li>
                <li><a href="viewstock.jsp"><i class="fas fa-eye"></i> Browse</a></li>
                <li><a href="addstock.jsp" class="nav-cta"><i class="fas fa-plus-circle"></i> Add Stock</a></li>
            </ul>
        </nav>
    </header>

    <!-- Main Content -->
    <main>
        <div class="page-header">
            <h1>Delete Stock</h1>
            <p>Remove products permanently from your inventory. This action cannot be undone.</p>
        </div>

        <!-- Warning Banner -->
        <div class="warning-banner">
            <h2 class="warning-title">
                <i class="fas fa-exclamation-triangle"></i>
                Warning!
            </h2>
            <p class="warning-message">
                Deleting a product will permanently remove it from your inventory. All associated data will be lost and cannot be recovered.
            </p>
        </div>

        <div class="products-container">
            <!-- Product Grid -->
            <div class="product-grid" id="productGrid">
                <%
                    Connection con = null;
                    Statement st = null;
                    ResultSet rs = null;
                    int productCounter = 0;

                    try {
                        DBConnection db = new DBConnection();
                        con = db.con;
                        st = con.createStatement();
                        rs = st.executeQuery("SELECT * FROM product ORDER BY id DESC");

                        while(rs.next()) {
                            productCounter++;
                %>
                <div class="product-card">
                    <div class="product-header">
                        <div class="product-title-section">
                            <h2 class="product-title"><%= rs.getString("product_name") %></h2>
                            <div class="product-category">
                                <i class="fas fa-tag"></i>
                                <%= rs.getString("Categoryy") != null ? rs.getString("Categoryy") : "Uncategorized" %>
                            </div>
                        </div>
                        <div class="delete-badge">
                            <i class="fas fa-trash-alt"></i>
                            Delete Pending
                        </div>
                    </div>
                    
                    <div class="product-content">
                        <div class="product-section">
                            <h3 class="section-title">
                                <i class=""></i>
                                Quantity
                            </h3>
                            <ul class="ingredients-list">
                                <%
                                    String purchase_price = rs.getString("quantity");
                                    if (purchase_price != null && !purchase_price.isEmpty()) {
                                        String[] detailList = purchase_price.split("[,\\n]");
                                        for (String item : detailList) {
                                            item = item.trim();
                                            if (!item.isEmpty()) {
                                %>
                                <li><%= item %></li>
                                <%
                                            }
                                        }
                                    } else {
                                %>
                                <li>No details available</li>
                                <%
                                    }
                                %>
                            </ul>
                        </div>
                        
                        
                        <div class="product-section">
                            <h3 class="section-title">
                                <i class=""></i>
                                Selling Price
                            </h3>
                            <ol class="instructions-list">
                                <%
                                    String selling_price = rs.getString("selling_price");
                                    if (selling_price != null && !selling_price.isEmpty()) {
                                        String[] specList = selling_price.split("[,\\n]");
                                        for (String step : specList) {
                                            step = step.trim();
                                            if (!step.isEmpty()) {
                                %>
                                <li><%= step %></li>
                                <%
                                            }
                                        }
                                    } else {
                                %>
                                <li>No specifications provided</li>
                                <%
                                    }
                                %>
                            </ol>
                        </div>
                    </div>
                    
                    <div class="product-footer">
                        <div class="product-id">
                            <i class="fas fa-hashtag"></i>
                            Product ID: <%= rs.getInt("id") %>
                        </div>
                        <div class="product-actions">
                            <a href="<%= request.getContextPath() %>/deleteproduct?id=<%= rs.getInt("id") %>" 
                               class="delete-confirm-btn" 
                               onclick="return confirmDelete('<%= rs.getString("product_name") %>', <%= rs.getInt("id") %>)">
                                <i class="fas fa-trash-alt"></i> Delete Stock
                            </a>
                        </div>
                    </div>
                </div>
                <%
                        }
                        
                        if (productCounter == 0) {
                %>
                <div class="no-products">
                    <i class="fas fa-box-open"></i>
                    <h3>No Products Found</h3>
                    <p>Your inventory is empty. Start by adding some products to manage.</p>
                    <a href="addstock.jsp" class="delete-confirm-btn" style="background: linear-gradient(135deg, var(--primary-color), var(--secondary-color)); border: none; color: white;">
                        <i class="fas fa-plus-circle"></i> Add Your First Product
                    </a>
                </div>
                <%
                        }
                    } catch(Exception e) {
                        out.println("<div class='no-products'><i class='fas fa-exclamation-triangle'></i><h3>Error Loading Products</h3><p>" + e.getMessage() + "</p></div>");
                    } finally {
                        if(rs != null) rs.close();
                        if(st != null) st.close();
                        if(con != null) con.close();
                    }
                %>
            </div>
            
            <!-- Back Button -->
            <div class="back-container">
                <a href="viewstock.jsp" class="back-btn">
                    <i class="fas fa-arrow-left"></i>
                    Back to All Products
                </a>
            </div>
        </div>
    </main>

    <!-- Delete Confirmation Modal -->
    <div class="delete-modal" id="deleteModal">
        <div class="modal-content">
            <div class="modal-icon">
                <i class="fas fa-exclamation-circle"></i>
            </div>
            <h2 class="modal-title">Confirm Deletion</h2>
            <p class="modal-message" id="modalMessage">Are you sure you want to delete this product? This action cannot be undone.</p>
            <div class="modal-actions">
                <button class="modal-btn modal-cancel" id="cancelDelete">Cancel</button>
                <a href="deletestockservlet.java" class="modal-btn modal-confirm" id="confirmDelete">Delete Stock</a>
            </div>
        </div>
    </div>

    <!-- Footer Section -->
    <footer>
        <div class="footer-content">
            <div class="footer-section">
                <a href="index.html" class="footer-logo">
                    <i class="fas fa-boxes"></i>
                    <span>Inventory Manager</span>
                </a>
                <p class="footer-about">
                    Inventory Manager is your ultimate inventory management companion. Track, manage, and optimize your stock with ease.
                </p>
                <div class="social-icons">
                    <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
                    <a href="#" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                    <a href="#" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
                </div>
            </div>
            
            <div class="footer-section">
                <h3 class="footer-heading"><i class="fas fa-link"></i> Quick Links</h3>
                <ul class="footer-links">
                    <li><a href="home.jsp"><i class="fas fa-home"></i> Home</a></li>
                    <li><a href="mystock.jsp"><i class="fas fa-box"></i> My Products</a></li>
                    <li><a href="viewstock.jsp"><i class="fas fa-eye"></i> Browse Products</a></li>
                    <li><a href="addstock.jsp"><i class="fas fa-plus-circle"></i> Add New Product</a></li>
                </ul>
            </div>
            
            <div class="footer-section">
                <h3 class="footer-heading"><i class="fas fa-building"></i> Contact Us</h3>
                <div class="footer-contact">
                    <p><i class="fas fa-map-marker-alt"></i> 123 Business St, City, Country</p>
                    <p><i class="fas fa-phone"></i> +1 (234) 567-890</p>
                    <p><i class="fas fa-envelope"></i> support@inventorymanager.com</p>
                    <p><i class="fas fa-clock"></i> Mon-Fri: 9AM-6PM</p>
                </div>
            </div>
        </div>
        <!-- Fixed Copyright Bar -->
    <div class="footer-bottom">
        <p>&copy; <span id="currentYear"></span> Inventory Manager. All rights reserved. | Made with <i class="fas fa-heart" style="color:var(--secondary-color);"></i> for inventory management</p>
    </div>
    </footer>

    

    <script>
        // Set current year in footer
        document.getElementById('currentYear').textContent = new Date().getFullYear();

        // Mobile navigation toggle
        const mobileToggle = document.getElementById('mobileToggle');
        const mainNav = document.getElementById('mainNav');
        
        mobileToggle.addEventListener('click', () => {
            mainNav.classList.toggle('active');
            const icon = mobileToggle.querySelector('i');
            icon.classList.toggle('fa-bars');
            icon.classList.toggle('fa-times');
        });
        
        // Delete confirmation modal
        const deleteModal = document.getElementById('deleteModal');
        const modalMessage = document.getElementById('modalMessage');
        const confirmDeleteBtn = document.getElementById('confirmDelete');
        const cancelDeleteBtn = document.getElementById('cancelDelete');
        let currentDeleteUrl = '';
        
        function confirmDelete(productName, productId) {
            event.preventDefault();
            currentDeleteUrl = event.currentTarget.href;
            modalMessage.textContent = `Are you sure you want to delete "${productName}" (ID: ${productId})? This action is permanent and cannot be undone.`;
            deleteModal.style.display = 'flex';
            return false;
        }
        
        confirmDeleteBtn.addEventListener('click', (e) => {
            e.preventDefault();
            window.location.href = currentDeleteUrl;
        });
        
        cancelDeleteBtn.addEventListener('click', () => {
            deleteModal.style.display = 'none';
        });
        
        // Close modal when clicking outside
        deleteModal.addEventListener('click', (e) => {
            if (e.target === deleteModal) {
                deleteModal.style.display = 'none';
            }
        });
        
        // Product card hover effects
        document.querySelectorAll('.product-card').forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-8px)';
            });
            
            card.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0)';
            });
        });
        
        // Responsive adjustments
        window.addEventListener('resize', function() {
            if (window.innerWidth > 768) {
                mainNav.classList.remove('active');
                const icon = mobileToggle.querySelector('i');
                icon.classList.add('fa-bars');
                icon.classList.remove('fa-times');
            }
        });
        
        // Toast notification function
        function showToast(message, type = 'info') {
            // Remove existing toast if any
            const existingToast = document.querySelector('.toast-notification');
            if (existingToast) existingToast.remove();
            
            // Create toast element
            const toast = document.createElement('div');
            toast.className = 'toast-notification';
            
            const icon = type === 'success' ? 'fa-check-circle' : 'fa-info-circle';
            const color = type === 'success' ? '#4CAF50' : '#ff6f61';
            
            toast.innerHTML = `
                <i class="fas ${icon}"></i>
                <span>${message}</span>
            `;
            
            // Style the toast
            toast.style.position = 'fixed';
            toast.style.bottom = '80px';
            toast.style.right = '20px';
            toast.style.background = 'rgba(20, 30, 48, 0.9)';
            toast.style.backdropFilter = 'blur(10px)';
            toast.style.border = `1px solid ${color}40`;
            toast.style.borderRadius = '8px';
            toast.style.padding = '12px 20px';
            toast.style.color = 'white';
            toast.style.display = 'flex';
            toast.style.alignItems = 'center';
            toast.style.gap = '10px';
            toast.style.zIndex = '1000';
            toast.style.boxShadow = '0 4px 15px rgba(0, 0, 0, 0.3)';
            toast.style.animation = 'slideIn 0.3s ease';
            
            // Add color to icon
            toast.querySelector('i').style.color = color;
            
            // Add animation keyframes
            const style = document.createElement('style');
            style.textContent = `
                @keyframes slideIn {
                    from { transform: translateX(100%); opacity: 0; }
                    to { transform: translateX(0); opacity: 1; }
                }
                @keyframes slideOut {
                    from { transform: translateX(0); opacity: 1; }
                    to { transform: translateX(100%); opacity: 0; }
                }
            `;
            document.head.appendChild(style);
            
            document.body.appendChild(toast);
            
            // Remove toast after 3 seconds
            setTimeout(() => {
                toast.style.animation = 'slideOut 0.3s ease';
                setTimeout(() => {
                    if (toast.parentNode) {
                        toast.parentNode.removeChild(toast);
                    }
                }, 300);
            }, 3000);
        }
        
        // Close mobile menu when clicking outside
        document.addEventListener('click', (e) => {
            if (!mainNav.contains(e.target) && !mobileToggle.contains(e.target)) {
                mainNav.classList.remove('active');
                const icon = mobileToggle.querySelector('i');
                icon.classList.add('fa-bars');
                icon.classList.remove('fa-times');
            }
        });

        // Close mobile menu when clicking a link
        document.querySelectorAll('nav a').forEach(link => {
            link.addEventListener('click', () => {
                mainNav.classList.remove('active');
                const icon = mobileToggle.querySelector('i');
                icon.classList.add('fa-bars');
                icon.classList.remove('fa-times');
            });
        });
    </script>
</body>
</html>