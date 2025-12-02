<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<c:if test="${stories == null}">
    <c:redirect url="home"/>
</c:if>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>VCube Alumni Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700;800&display=swap" rel="stylesheet">
    
    <style>
        /* =========================================
           1. GLOBAL VARIABLES
           ========================================= */
        :root {
            --primary-color: #003366;   /* VCube Deep Blue */
            --secondary-color: #ff9900; /* VCube Orange */
            --light-bg: #f0f2f5;
            --text-dark: #333;
            --white: #ffffff;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--light-bg);
            margin: 0; padding: 0;
            overflow-x: hidden;
        }

        a { text-decoration: none; }

        /* =========================================
           2. NAVIGATION BAR
           ========================================= */
        .top-bar {
            background-color: #f1f1f1; font-size: 14px; padding: 5px 0; border-bottom: 1px solid #ddd;
        }

        .navbar {
            background-color: var(--white) !important;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            padding: 10px 0;
        }

        .navbar-brand {
            font-weight: 800; color: var(--primary-color) !important;
            font-size: 22px; display: flex; align-items: center;
        }

        .navbar-logo {
            height: 45px; margin-right: 10px; padding: 2px; border-radius: 5px; background: white;
        }

        .nav-link {
            color: #333 !important; font-weight: 600; text-transform: uppercase;
            font-size: 13px; letter-spacing: 0.5px; transition: color 0.3s;
        }

        .nav-link:hover, .nav-link.active { color: var(--secondary-color) !important; }

        /* =========================================
           3. PREMIUM HERO CAROUSEL
           ========================================= */
        .hero-carousel { position: relative; }
        .carousel-item { height: 650px; background-color: #000; overflow: hidden; }

        .carousel-item img {
            object-fit: cover; height: 100%; width: 100%; opacity: 0.85;
            animation: zoomEffect 24s infinite alternate; /* Smoother, slower zoom */
        }
        @keyframes zoomEffect { 0% { transform: scale(1); } 100% { transform: scale(1.15); } }

        .carousel-overlay {
            position: absolute; top: 0; left: 0; width: 100%; height: 100%;
            /* Modern Gradient: Darker at bottom/left for text readability */
            background: linear-gradient(to right, rgba(0, 20, 40, 0.8) 0%, rgba(0, 51, 102, 0.4) 100%);
            z-index: 1;
        }

        /* Glassmorphism Caption Box */
        .carousel-caption {
            bottom: 25%; left: 10%; text-align: left; z-index: 2; max-width: 650px;
            padding: 30px;
            background: rgba(255, 255, 255, 0.1); /* Transparent White */
            backdrop-filter: blur(10px); /* Blur Effect */
            border-left: 5px solid var(--secondary-color);
            border-radius: 0 15px 15px 0;
            animation: slideInLeft 1s ease-out;
        }

        @keyframes slideInLeft {
            from { opacity: 0; transform: translateX(-50px); }
            to { opacity: 1; transform: translateX(0); }
        }

        .carousel-caption h3 {
            font-size: 3rem; font-weight: 800; margin-bottom: 10px; text-transform: uppercase;
            line-height: 1.1; color: white; letter-spacing: 1px;
        }
        .carousel-caption p {
            font-size: 1.1rem; font-weight: 300; margin-bottom: 25px; color: rgba(255,255,255,0.9);
        }

        /* Buttons */
        .btn-carousel {
            background-color: var(--secondary-color); color: white; padding: 12px 35px;
            font-weight: 600; border-radius: 50px; text-transform: uppercase; border: none;
            transition: all 0.3s; display: inline-block; margin-right: 10px;
        }
        .btn-carousel:hover { background-color: #e68a00; transform: translateY(-3px); color: white; box-shadow: 0 5px 15px rgba(230, 138, 0, 0.4); }

        .btn-outline-light {
            border: 2px solid white; padding: 10px 30px; border-radius: 50px; font-weight: 600; text-transform: uppercase;
        }
        .btn-outline-light:hover { background-color: white; color: var(--primary-color); }

        /* =========================================
           4. SCROLLING SUCCESS STORIES
           ========================================= */
        .section-title {
            color: var(--primary-color); border-bottom: 3px solid var(--secondary-color);
            display: inline-block; margin-bottom: 30px; padding-bottom: 5px; font-weight: 700; text-transform: uppercase;
        }
        .scroll-container { overflow: hidden; position: relative; width: 100%; padding: 20px 0; }
        .scroll-track { display: flex; width: max-content; animation: scrollStories 35s linear infinite; }
        .scroll-track:hover { animation-play-state: paused; }
        .story-card-wrapper { flex: 0 0 auto; width: 280px; margin-right: 25px; }
        @keyframes scrollStories { 0% { transform: translateX(0); } 100% { transform: translateX(-50%); } }

        /* =========================================
           5. INFO BOXES & FOOTER
           ========================================= */
        .info-box {
            border: none; border-radius: 12px; padding: 25px; background: white;
            height: 100%; box-shadow: 0 10px 30px rgba(0,0,0,0.05); transition: transform 0.3s;
        }
        .info-box:hover { transform: translateY(-5px); }
        .info-header {
            color: var(--primary-color); font-weight: 700; font-size: 1.2rem;
            margin-bottom: 20px; border-bottom: 2px solid #eee; padding-bottom: 10px;
        }
        footer { background-color: #001a33; color: #aaa; padding: 50px 0; margin-top: 80px; text-align: center; }

        /* =========================================
           6. MOBILE RESPONSIVENESS
           ========================================= */
        @media (max-width: 991px) {
            .carousel-item { height: 400px !important; }
            .carousel-caption { bottom: 10%; left: 5%; max-width: 90%; padding: 20px; }
            .carousel-caption h3 { font-size: 1.8rem !important; }
            .carousel-caption p { display: none; } /* Hide text on small screens */
            .btn-carousel, .btn-outline-light { padding: 8px 20px; font-size: 0.8rem; }
        }
    </style>
</head>
<body class="bg-light">

<div class="top-bar">
    <div class="container d-flex justify-content-between align-items-center">
        <div class="social-icons">
            <a href="#" class="text-secondary me-3"><i class="fab fa-facebook-f"></i></a>
            <a href="#" class="text-secondary me-3"><i class="fab fa-linkedin-in"></i></a>
            <a href="#" class="text-secondary me-3"><i class="fab fa-youtube"></i></a>
            <span class="text-muted ms-2 small"><i class="fas fa-phone-alt me-1"></i> +91 7675070124</span>
        </div>
        <div>
            <a href="register.jsp" class="btn btn-sm btn-outline-primary me-2 fw-bold">Alumni Register</a>
            <a href="login.jsp" class="btn btn-sm btn-primary fw-bold px-3">Login</a>
        </div>
    </div>
</div>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
    <div class="container">
        <a class="navbar-brand" href="home">
            <img src="https://images.speedycourse.com/18b9ef37-e884-4b8f-85f1-b3246f9566c2-20240828130618458.png?scale=down&w=200&h=200&mode=pad&quality=80&bgcolor=fff" 
                 alt="VCube Logo" class="navbar-logo">
            VCUBE ALUMNI
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link active" href="home">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="#">Courses</a></li>
                <li class="nav-item"><a class="nav-link" href="alumni">Directory</a></li> 
                <li class="nav-item"><a class="nav-link" href="#">Placements</a></li>
                <li class="nav-item"><a class="nav-link" href="contact.jsp">Contact</a></li>
            </ul>
        </div>
    </div>
</nav>

<div id="homeCarousel" class="carousel slide hero-carousel" data-bs-ride="carousel" data-bs-interval="6000">
    <div class="carousel-indicators">
        <button type="button" data-bs-target="#homeCarousel" data-bs-slide-to="0" class="active"></button>
        <button type="button" data-bs-target="#homeCarousel" data-bs-slide-to="1"></button>
        <button type="button" data-bs-target="#homeCarousel" data-bs-slide-to="2"></button>
    </div>

    <div class="carousel-inner">
        <div class="carousel-item active">
            <div class="carousel-overlay"></div>
            <img src="https://images.unsplash.com/photo-1522071820081-009f0129c71c?q=80&w=2070&auto=format&fit=crop" alt="Team Collaboration">
            <div class="carousel-caption">
                <h3>Virtue. Vigour. Victory.</h3>
                <p>VCube Software Solutions is Hyderabad's premier institute, transforming students into industry-ready professionals through real-time training.</p>
                <a href="register.jsp" class="btn btn-carousel">Join Alumni Network</a>
                <a href="#" class="btn btn-outline-light ms-2">Our Courses</a>
            </div>
        </div>
        
        <div class="carousel-item">
            <div class="carousel-overlay"></div>
            <img src="https://images.unsplash.com/photo-1551836022-d5d88e9218df?q=80&w=2070&auto=format&fit=crop" alt="Success Celebration">
            <div class="carousel-caption">
                <h3>100% Placement Assistance</h3>
                <p>Join the league of 1250+ placed students working in top MNCs like TCS, Infosys, and Capgemini.</p>
                <a href="alumni" class="btn btn-carousel">View Placed Students</a>
            </div>
        </div>

        <div class="carousel-item">
            <div class="carousel-overlay"></div>
            <img src="https://images.unsplash.com/photo-1531482615713-2afd69097998?q=80&w=2070&auto=format&fit=crop" alt="Coding Lab">
            <div class="carousel-caption">
                <h3>Expert Mentorship</h3>
                <p>Learn Java, Python, and Full Stack Development from industry veterans with 15+ years of experience.</p>
                <a href="#" class="btn btn-carousel">Book a Free Demo</a>
            </div>
        </div>
    </div>
    
    <button class="carousel-control-prev" type="button" data-bs-target="#homeCarousel" data-bs-slide="prev"><span class="carousel-control-prev-icon"></span></button>
    <button class="carousel-control-next" type="button" data-bs-target="#homeCarousel" data-bs-slide="next"><span class="carousel-control-next-icon"></span></button>
</div>

<div class="container-fluid py-5 bg-white">
    <div class="container">
        <div class="text-center mb-4">
            <h3 class="section-title">Our Success Stories</h3>
            <p class="text-muted">Celebrating the achievements of our brilliant students.</p>
        </div>
        
        <div class="scroll-container">
            <div class="scroll-track">
                <c:forEach var="s" items="${stories}">
                    <div class="story-card-wrapper">
                        <div class="card h-100 shadow-sm border-0" style="background:#f8f9fa;">
                            <img src="${pageContext.request.contextPath}/${s.photoPath}" 
                                 class="card-img-top rounded-circle mx-auto mt-4" 
                                 style="width:100px; height:100px; object-fit:cover; border:4px solid var(--secondary-color);"
                                 onerror="this.src='https://via.placeholder.com/100?text=Student'">
                            <div class="card-body text-center">
                                <h5 class="card-title text-primary fw-bold mb-1">${s.studentName}</h5>
                                <p class="text-muted mb-1 small text-uppercase">${s.designation}</p>
                                <div class="bg-white rounded p-2 mt-2 border">
                                    <strong class="text-dark d-block">@ ${s.company}</strong>
                                    <span class="badge bg-success mt-1">${s.salaryPackage}</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
                <c:forEach var="s" items="${stories}">
                    <div class="story-card-wrapper">
                        <div class="card h-100 shadow-sm border-0" style="background:#f8f9fa;">
                            <img src="${pageContext.request.contextPath}/${s.photoPath}" 
                                 class="card-img-top rounded-circle mx-auto mt-4" 
                                 style="width:100px; height:100px; object-fit:cover; border:4px solid var(--secondary-color);"
                                 onerror="this.src='https://via.placeholder.com/100?text=Student'">
                            <div class="card-body text-center">
                                <h5 class="card-title text-primary fw-bold mb-1">${s.studentName}</h5>
                                <p class="text-muted mb-1 small text-uppercase">${s.designation}</p>
                                <div class="bg-white rounded p-2 mt-2 border">
                                    <strong class="text-dark d-block">@ ${s.company}</strong>
                                    <span class="badge bg-success mt-1">${s.salaryPackage}</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>

        <c:if test="${empty stories}">
            <div class="text-center text-muted py-3">
                <p><i>No success stories added yet. Admin can add them via Dashboard.</i></p>
            </div>
        </c:if>
    </div>
</div>

<div class="container mt-5">
    <div class="row g-4">
        
        <div class="col-md-4">
            <div class="info-box">
                <div class="info-header"><i class="fas fa-bullhorn me-2"></i> Institute Updates</div>
                <ul class="list-unstyled">
                    <c:if test="${empty recentUpdates}">
                        <li class="text-muted small text-center p-3">No recent updates posted.</li>
                    </c:if>
                    <c:forEach var="u" items="${recentUpdates}">
                        <li class="mb-3 border-bottom pb-2">
                            <div class="d-flex align-items-start">
                                <i class="fas fa-check-circle text-success me-2 mt-1"></i>
                                <div>
                                    <strong class="d-block text-dark">${u.title}</strong>
                                    <small class="text-muted"><i class="far fa-calendar-alt me-1"></i> ${u.eventDate}</small>
                                </div>
                            </div>
                        </li>
                    </c:forEach>
                </ul>
            </div>
        </div>

        <div class="col-md-4">
            <div class="info-box">
                <div class="info-header"><i class="fas fa-chalkboard-teacher me-2"></i> Meet Our Mentors</div>
                <ul class="list-unstyled">
                    <c:if test="${empty mentors}"><li class="text-muted small text-center">Mentors listing updating...</li></c:if>
                    <c:forEach var="m" items="${mentors}">
                        <li class="mb-3 d-flex align-items-center bg-light p-2 rounded">
                            <img src="${pageContext.request.contextPath}/${m.photoPath}" class="rounded-circle me-3 border" width="50" height="50" style="object-fit:cover;" onerror="this.src='https://via.placeholder.com/50?text=M'">
                            <div>
                                <strong class="d-block text-primary">${m.name}</strong>
                                <small class="text-dark fw-bold">${m.expertise}</small>
                                <span class="text-muted small ms-1">(${m.experience})</span>
                            </div>
                        </li>
                    </c:forEach>
                </ul>
            </div>
        </div>

        <div class="col-md-4">
            <div class="info-box">
                <div class="info-header"><i class="fas fa-briefcase me-2"></i> Recent Job Alerts</div>
                <ul class="list-unstyled">
                    <c:if test="${empty recentJobs}">
                        <li class="text-muted small text-center p-3">No job openings currently.</li>
                    </c:if>
                    <c:forEach var="j" items="${recentJobs}">
                        <li class="mb-3 border-bottom pb-2">
                            <strong class="text-primary d-block">${j.title}</strong>
                            <small class="text-muted"><i class="fas fa-map-marker-alt me-1 text-danger"></i> ${j.location}</small>
                            <span class="badge bg-warning text-dark float-end" style="font-size:0.7rem;">Apply</span>
                        </li>
                    </c:forEach>
                </ul>
            </div>
        </div>

    </div>
</div>

<footer>
    <div class="container text-center">
        <img src="https://images.speedycourse.com/18b9ef37-e884-4b8f-85f1-b3246f9566c2-20240828130618458.png?scale=down&w=200&h=200&mode=pad&quality=80&bgcolor=fff" 
             height="40" class="mb-3 bg-white rounded p-1">
        <p class="mb-0 text-white-50">&copy; 2025 VCube Software Solutions Pvt Ltd. All rights reserved.</p>
        <small class="text-white-50">Kukatpally, Hyderabad | contact@vcubegroup.com</small>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>