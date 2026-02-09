<html>
<head>
    <title>Inventory Manager</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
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

        /* ======== Fixed Header Styles ======== */
        header {
            background: rgba(20, 30, 48, 0.95);
            backdrop-filter: blur(15px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: fixed; /* Changed from sticky to fixed */
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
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
            margin-top: 80px; /* Added to account for fixed header */
            margin-bottom: 60px; /* Added to account for fixed footer copyright bar */
        }

        /* ======== Welcome Banner ======== */
        .welcome-banner {
            text-align: center;
            margin-bottom: 2.5rem;
            padding: 0 1rem;
        }

        .welcome-banner h1 {
            font-size: 2.8rem;
            color: #fff;
            margin-bottom: 0.5rem;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .welcome-banner p {
            color: #d6d6d6;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        /* ======== Container Styling ======== */
        .container {
            background: var(--card-bg);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 18px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
            padding: 2.5rem;
            width: min(100%, 800px);
            text-align: center;
            color: #fff;
            z-index: 2;
            margin-bottom: 2rem;
        }

        .container h2 {
            color: #e0e0e0;
            font-weight: 400;
            margin-bottom: 25px;
            font-size: 1.3rem;
        }

        /* ======== Buttons Grid ======== */
        .btn-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin-top: 2rem;
        }

        .btn {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 1.5rem 1rem;
            text-decoration: none;
            color: #fff;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            transition: all 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.2);
            min-height: 120px;
        }

        .btn:hover {
            transform: translateY(-5px);
            background: rgba(255, 255, 255, 0.2);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            border-color: rgba(143, 148, 251, 0.4);
        }

        .btn i {
            font-size: 2.2rem;
            margin-bottom: 0.8rem;
            color: var(--secondary-color);
        }

        .btn span {
            font-size: 1.1rem;
            font-weight: 500;
        }

        .btn-description {
            font-size: 0.85rem;
            color: #d6d6d6;
            margin-top: 0.5rem;
            opacity: 0.9;
        }

        /* ======== Stats Section ======== */
        .stats-section {
            width: 100%;
            max-width: 1200px;
            margin-top: 3rem;
            padding: 0 1rem;
        }

        .section-title {
            color: #fff;
            font-size: 1.8rem;
            margin-bottom: 1.5rem;
            text-align: center;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .section-title i {
            color: var(--secondary-color);
        }

        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-top: 1.5rem;
        }

        .stat-card {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            padding: 1.5rem;
            text-align: center;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-3px);
            background: rgba(255, 255, 255, 0.15);
        }

        .stat-card i {
            font-size: 2rem;
            color: var(--secondary-color);
            margin-bottom: 1rem;
        }

        .stat-number {
            font-size: 2.2rem;
            font-weight: 700;
            color: #fff;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            color: #d6d6d6;
            font-size: 0.9rem;
        }

        /* ======== Footer Styles ======== */
        footer {
            background: rgba(20, 30, 48, 0.9);
            backdrop-filter: blur(15px);
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            padding: 2rem 1.5rem;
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
            padding: 1.5rem 1rem 0;
            margin-top: 2rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 0.9rem;
            color: #aaa;
            width: 100%;
            max-width: 1200px;
            margin-left: auto;
            margin-right: auto;
        }

        .footer-bottom a {
            color: var(--secondary-color);
            text-decoration: none;
            margin: 0 0.5rem;
        }

        .footer-bottom a:hover {
            text-decoration: underline;
        }

        /* ======== Responsive Design ======== */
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
            
            .form-container {
                padding: 1.8rem 1.5rem;
                margin: 1rem;
            }
            
            .form-title {
                font-size: 1.7rem;
            }
            
            .price-fields {
                flex-direction: column;
                gap: 1.5rem;
            }
            
            .form-group input[type="number"] {
                width: 100%;
            }
            
            .form-buttons {
                flex-direction: column;
            }
            
            .submit-btn, .cancel-btn {
                width: 100%;
                min-width: auto;
            }
        }

        @media (max-width: 480px) {
            body::before, body::after {
                display: none;
            }
            
            .page-header h1 {
                font-size: 1.8rem;
            }
            
            .form-container {
                padding: 1.5rem 1.2rem;
            }
            
            .form-title {
                font-size: 1.5rem;
                flex-direction: column;
                gap: 8px;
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
            }
        }
    </style>
</head>
<body>
    <!-- Fixed Header Section -->
    <header>
        <a href="index.jsp" class="logo">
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
        <div class="welcome-banner">
            <h1>Welcome to Inventory Manager</h1>
            <p>Track, manage, and optimize your inventory with our powerful and intuitive system.</p>
        </div>

        <div class="container">
            <h2>Manage Your Inventory</h2>
            
            <div class="btn-grid">
                <a href="addstock.jsp" class="btn">
                    <i class="fas fa-plus-circle"></i>
                    <span>Add Stock</span>
                    <div class="btn-description">Create new product entry</div>
                </a>
                
                <a href="editstock.jsp" class="btn">
                    <i class="fas fa-edit"></i>
                    <span>Edit Product</span>
                    <div class="btn-description">Modify existing product</div>
                </a>
                
                <a href="viewstock.jsp" class="btn">
                    <i class="fas fa-list"></i>
                    <span>View All Products</span>
                    <div class="btn-description">Browse your inventory</div>
                </a>
                
                <a href="recentstock.jsp" class="btn">
                    <i class="fas fa-clock"></i>
                    <span>Recent Products</span>
                    <div class="btn-description">Latest additions</div>
                </a>
                
                <a href="deletestock.jsp" class="btn">
                    <i class="fas fa-trash-alt"></i>
                    <span>Delete Product</span>
                    <div class="btn-description">Remove products</div>
                </a>
                
                <a href="mystock.jsp" class="btn">
                    <i class="fas fa-box"></i>
                    <span>My Products</span>
                    <div class="btn-description">Personal collection</div>
                </a>
            </div>
        </div>
    </main>

    <!-- Footer Section -->
    <footer>
        <div class="footer-content">
            <div class="footer-section">
                <a href="index.jsp" class="footer-logo">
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
                    <li><a href="mystock.jsp"><i class="fas fa-box"></i> My Stock</a></li>
                    <li><a href="viewstock.jsp"><i class="fas fa-eye"></i> Browse Stocks</a></li>
                    <li><a href="addstock.jsp"><i class="fas fa-plus-circle"></i> Add New Stock</a></li>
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
        <div class="footer-bottom">
            <p>&copy; <span id="currentYear"></span> Inventory Manager. All rights reserved. | 
                <a href="privacy.html">Privacy Policy</a> | 
                <a href="terms.html">Terms of Service</a> | 
                <a href="cookies.html">Cookie Policy</a>
            </p>
            <p>Made with <i class="fas fa-heart" style="color:var(--secondary-color);"></i> for inventory management</p>
        </div>
    </footer>

    

    <script>
        // Mobile navigation toggle
        const mobileToggle = document.getElementById('mobileToggle');
        const mainNav = document.getElementById('mainNav');
        
        mobileToggle.addEventListener('click', () => {
            mainNav.classList.toggle('active');
            const icon = mobileToggle.querySelector('i');
            icon.classList.toggle('fa-bars');
            icon.classList.toggle('fa-times');
        });
        
        // Animated statistics counter
        function animateCounter(elementId, targetValue, duration = 2000) {
            const element = document.getElementById(elementId);
            if (!element) return;
            
            let start = 0;
            const increment = targetValue / (duration / 16); // 60fps
            const timer = setInterval(() => {
                start += increment;
                if (start >= targetValue) {
                    element.textContent = targetValue;
                    clearInterval(timer);
                } else {
                    element.textContent = Math.floor(start);
                }
            }, 16);
        }
        
        // Initialize statistics
        window.addEventListener('DOMContentLoaded', () => {
            // Set current year in footer
            document.getElementById('currentYear').textContent = new Date().getFullYear();
            
            // Initialize counters with sample data
            setTimeout(() => {
                animateCounter('totalProducts', 42);
                animateCounter('recentProducts', 7);
                animateCounter('popularProducts', 15);
                animateCounter('favoriteProducts', 23);
            }, 500);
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
        
        // Button hover effects enhancement
        document.querySelectorAll('.btn').forEach(btn => {
            btn.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-5px)';
            });
            
            btn.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0)';
            });
        });

        // Back to top button
        const backToTop = document.getElementById('backToTop');
        
        window.addEventListener('scroll', () => {
            if (window.pageYOffset > 300) {
                backToTop.classList.add('visible');
            } else {
                backToTop.classList.remove('visible');
            }
        });

        backToTop.addEventListener('click', (e) => {
            e.preventDefault();
            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        });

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