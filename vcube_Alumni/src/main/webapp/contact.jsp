<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <title>Contact Us - VCube</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet"/>

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f8f9fa;
        }

        /* --- NAVBAR FIX --- */
        .navbar {
            background-color: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        .navbar-brand {
            font-weight: 800;
            color: #003366 !important; /* VCube Blue */
            font-size: 1.2rem;
            display: flex;
            align-items: center;
        }

        /* THIS CLASS FIXES THE LOGO SIZE */
        .navbar-logo {
            height: 40px !important;
            width: auto;
            margin-right: 10px;
            padding: 2px;
            border-radius: 5px;
            background: white;
        }

        /* --- FORM STYLING --- */
        .card {
            border: none;
            border-radius: 15px;
            overflow: hidden;
        }
        
        .card-header-vcube {
            background: linear-gradient(135deg, #003366 0%, #001f3f 100%);
            color: white;
            padding: 30px;
        }

        .btn-vcube {
            background-color: #ff9900; /* VCube Orange */
            border: none;
            font-weight: 600;
            transition: 0.3s;
        }
        .btn-vcube:hover {
            background-color: #e68a00;
            transform: translateY(-2px);
        }
        
        .form-control:focus {
            border-color: #ff9900;
            box-shadow: 0 0 0 0.2rem rgba(255, 153, 0, 0.25);
        }
    </style>
</head>
<body class="bg-light">

    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="home">
                <img src="https://images.speedycourse.com/18b9ef37-e884-4b8f-85f1-b3246f9566c2-20240828130618458.png?scale=down&w=200&h=200&mode=pad&quality=80&bgcolor=fff" 
                     class="navbar-logo" 
                     alt="VCube Logo">
                VCUBE ALUMNI
            </a>
            <div class="ms-auto">
                <a href="home" class="btn btn-secondary btn-sm">
                    <i class="fas fa-home me-1"></i> Home
                </a>
            </div>
        </div>
    </nav>

    <div class="container mt-5 mb-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow-lg">
                    <div class="card-header-vcube text-center">
                        <h3 class="fw-bold mb-1">Get in Touch</h3>
                        <p class="mb-0 small opacity-75">Have questions? Send us a message directly.</p>
                    </div>
                    <div class="card-body p-5">
                        
                        <c:if test="${param.success != null}">
                            <div class="alert alert-success text-center">
                                <i class="fas fa-check-circle me-2"></i> Message sent successfully! We will contact you soon.
                            </div>
                        </c:if>

                        <form action="contact" method="post">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="fw-bold small text-muted">Your Name</label>
                                    <input name="name" class="form-control" required placeholder="John Doe">
                                </div>
                                <div class="col-md-6">
                                    <label class="fw-bold small text-muted">Email Address</label>
                                    <input name="email" type="email" class="form-control" required placeholder="john@example.com">
                                </div>
                                <div class="col-12">
                                    <label class="fw-bold small text-muted">Subject</label>
                                    <input name="subject" class="form-control" required placeholder="Regarding...">
                                </div>
                                <div class="col-12">
                                    <label class="fw-bold small text-muted">Message</label>
                                    <textarea name="message" class="form-control" rows="5" required placeholder="How can we help?"></textarea>
                                </div>
                                <div class="col-12 mt-4">
                                    <button type="submit" class="btn btn-vcube w-100 py-3 text-white">
                                        <i class="fas fa-paper-plane me-2"></i> Send Message
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

</body>
</html>