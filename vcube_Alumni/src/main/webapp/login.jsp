<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login - VCube Alumni</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        body {
            background-color: #f0f2f5;
            font-family: 'Poppins', sans-serif;
        }
        
        .navbar-brand img {
            height: 40px; /* Logo height for Navbar */
            border-radius: 5px;
        }

        .login-container {
            margin-top: 60px;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            overflow: hidden;
            min-height: 500px;
        }

        /* Branding Side (Left) */
        .brand-side {
            background: linear-gradient(135deg, #003366 0%, #001f3f 100%);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            color: white;
            padding: 40px;
            text-align: center;
        }

        .brand-logo {
            width: 150px;
            background: white;
            border-radius: 15px;
            padding: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            margin-bottom: 20px;
        }

        /* Form Side (Right) */
        .form-side {
            padding: 50px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-title {
            font-weight: 700;
            color: #003366;
            margin-bottom: 10px;
            font-size: 28px;
        }

        .form-control {
            padding: 12px;
            border-radius: 5px;
            border: 1px solid #ddd;
            background-color: #f9f9f9;
        }
        .form-control:focus {
            box-shadow: none;
            border-color: #003366;
            background-color: #fff;
        }

        .btn-login {
            background-color: #ff9900;
            color: white;
            padding: 12px;
            font-weight: 600;
            border: none;
            width: 100%;
            border-radius: 5px;
            margin-top: 20px;
            transition: all 0.3s;
        }
        .btn-login:hover {
            background-color: #e68a00;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

<nav class="navbar navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="index.jsp">
            <img src="https://images.speedycourse.com/18b9ef37-e884-4b8f-85f1-b3246f9566c2-20240828130618458.png?scale=down&w=200&h=200&mode=pad&quality=80&bgcolor=fff" alt="Logo" class="me-2">
            <span style="color: #003366; font-weight: 700; font-size: 1.2rem;">VCUBE ALUMNI</span>
        </a>
    </div>
</nav>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-10">
            <div class="login-container">
                <div class="row h-100">
                    
                    <div class="col-md-6 brand-side">
                        <img src="https://images.speedycourse.com/18b9ef37-e884-4b8f-85f1-b3246f9566c2-20240828130618458.png?scale=down&w=200&h=200&mode=pad&quality=80&bgcolor=fff" 
                             alt="VCube Logo" class="brand-logo">
                        <h3>Welcome Back!</h3>
                        <p class="opacity-75">Sign in to access the alumni directory, post jobs, and connect with your batchmates.</p>
                        <a href="register.jsp" class="btn btn-outline-light mt-3 rounded-pill px-4">Create Account</a>
                    </div>

                    <div class="col-md-6 form-side">
                        <h2 class="form-title">Log In</h2>
                        <p class="text-muted mb-4">Enter your credentials to access your account.</p>
                        
                        <c:if test="${param.error != null}">
                            <div class="alert alert-danger py-2 small"><i class="fas fa-exclamation-circle"></i> Invalid credentials.</div>
                        </c:if>
                        <c:if test="${param.registered != null}">
                            <div class="alert alert-success py-2 small"><i class="fas fa-check-circle"></i> Registration successful! Please login.</div>
                        </c:if>

                        <form method="post" action="login">
                            <div class="mb-3">
                                <label class="form-label small fw-bold">Email Address</label>
                                <input type="email" name="email" class="form-control" placeholder="example@vcube.com" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label small fw-bold">Password</label>
                                <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                            </div>

                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <div class="form-check">
                                    <input type="checkbox" class="form-check-input" id="rememberMe">
                                    <label class="form-check-label small" for="rememberMe">Remember me</label>
                                </div>
                                <a href="#" class="text-muted small text-decoration-none">Forgot Password?</a>
                            </div>

                            <button type="submit" class="btn btn-login">LOGIN</button>
                        </form>
                        
                        <div class="text-center mt-4 d-block d-md-none">
                            <small>Don't have an account? <a href="register.jsp">Register here</a></small>
                        </div>

                    </div>

                </div>
            </div>
        </div>
    </div>
</div>

<div class="text-center mt-5 text-muted small">
    &copy; 2025 VCube Alumni Association. All rights reserved.
</div>

</body>
</html>