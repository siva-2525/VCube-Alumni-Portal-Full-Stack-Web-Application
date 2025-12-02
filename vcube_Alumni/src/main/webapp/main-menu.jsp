<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<c:if test="${sessionScope.user == null}">
    <c:redirect url="login.jsp" />
</c:if>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard - VCube Alumni</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    
    <style>
        :root { --primary-color: #003366; --secondary-color: #ff9900; --bg-light: #f4f7f6; }
        body { font-family: 'Poppins', sans-serif; background-color: var(--bg-light); color: #333; }

        /* Navbar */
        .navbar { background-color: white; box-shadow: 0 2px 15px rgba(0,0,0,0.05); padding: 10px 0; }
        .navbar-brand { font-weight: 700; color: var(--primary-color) !important; font-size: 1.4rem; display: flex; align-items: center; }
        .navbar-logo { height: 40px; margin-right: 10px; padding: 2px; border-radius: 5px; }
        .nav-profile-img { width: 40px; height: 40px; border-radius: 50%; object-fit: cover; border: 2px solid var(--secondary-color); }

        /* Hero */
        .hero-section { background: linear-gradient(135deg, var(--primary-color) 0%, #001f3f 100%); color: white; padding: 40px 0 80px 0; border-radius: 0 0 30px 30px; margin-bottom: -50px; }

        /* Profile Card */
        .profile-summary-card { background: white; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); padding: 30px; text-align: center; }
        .profile-big-img { width: 120px; height: 120px; border-radius: 50%; object-fit: cover; border: 4px solid white; box-shadow: 0 5px 15px rgba(0,0,0,0.2); margin-bottom: 15px; background-color: #eee; }

        /* Referral Card (New) */
        .referral-card { background: white; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); overflow: hidden; margin-top: 20px; }
        .referral-header { background-color: white; padding: 20px; border-bottom: 1px solid #eee; font-weight: 700; color: var(--primary-color); }
        
        /* Grid Cards */
        .feature-card { background: white; border: none; border-radius: 12px; padding: 25px; text-align: center; transition: all 0.3s ease; height: 100%; display: block; color: #555; box-shadow: 0 5px 15px rgba(0,0,0,0.03); text-decoration: none; }
        .feature-card:hover { transform: translateY(-10px); box-shadow: 0 15px 30px rgba(0,0,0,0.1); color: var(--primary-color); }
        .icon-circle { width: 70px; height: 70px; line-height: 70px; border-radius: 50%; background-color: rgba(0, 51, 102, 0.05); color: var(--primary-color); font-size: 28px; margin: 0 auto 20px auto; transition: 0.3s; }
        .feature-card:hover .icon-circle { background-color: var(--primary-color); color: white; }

        footer { margin-top: 60px; background-color: white; padding: 20px 0; border-top: 1px solid #eee; color: #777; }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-light fixed-top">
        <div class="container">
            <a class="navbar-brand" href="#">
                <img src="https://images.speedycourse.com/18b9ef37-e884-4b8f-85f1-b3246f9566c2-20240828130618458.png?scale=down&w=200&h=200&mode=pad&quality=80&bgcolor=fff" alt="VCube Logo" class="navbar-logo">
                VCUBE ALUMNI
            </a>
            <div class="d-flex align-items-center ms-auto">
                <span class="me-3 d-none d-md-block fw-bold text-secondary">Hello, ${sessionScope.user.name}</span>
                <c:choose>
                    <c:when test="${not empty sessionScope.user.profilePic}">
                        <img src="${pageContext.request.contextPath}/${sessionScope.user.profilePic}" class="nav-profile-img" onerror="this.src='https://cdn-icons-png.flaticon.com/512/3135/3135715.png'">
                    </c:when>
                    <c:otherwise><img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" class="nav-profile-img"></c:otherwise>
                </c:choose>
                <a href="logout" class="btn btn-outline-danger btn-sm ms-3"><i class="fas fa-power-off"></i> Logout</a>
            </div>
        </div>
    </nav>

    <div style="height: 80px;"></div>

    <div class="hero-section text-center">
        <div class="container">
            <h2 class="fw-bold">Alumni Dashboard</h2>
            <p class="opacity-75">Connect, Network, and Grow with your Alma Mater</p>
        </div>
    </div>

    <div class="container" style="margin-top: -30px;">
        <div class="row g-4">
            
            <div class="col-lg-4">
                <div class="profile-summary-card">
                    <c:choose>
                        <c:when test="${not empty sessionScope.user.profilePic}">
                            <img src="${pageContext.request.contextPath}/${sessionScope.user.profilePic}" class="profile-big-img" onerror="this.src='https://cdn-icons-png.flaticon.com/512/3135/3135715.png'">
                        </c:when>
                        <c:otherwise><img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" class="profile-big-img"></c:otherwise>
                    </c:choose>
                    <h4 class="fw-bold">${sessionScope.user.name}</h4>
                    <p class="text-muted mb-1">${not empty sessionScope.user.designation ? sessionScope.user.designation : 'Alumni Member'}</p>
                    <p class="text-primary fw-bold mb-3">${not empty sessionScope.user.company ? sessionScope.user.company : 'VCube Solutions'}</p>
                    <hr>
                    <div class="row text-start mt-3">
                        <div class="col-6 mb-3"><small class="text-muted d-block">Batch</small><strong>${sessionScope.user.passoutYear}</strong></div>
                        <div class="col-6 mb-3"><small class="text-muted d-block">Branch</small><strong>${sessionScope.user.branch}</strong></div>
                        <div class="col-12"><small class="text-muted d-block">Location</small><strong>${not empty sessionScope.user.location ? sessionScope.user.location : 'India'}</strong></div>
                    </div>
                    <a href="update-profile.jsp" class="btn btn-primary w-100 mt-4 rounded-pill"><i class="fas fa-edit me-2"></i> Update Profile</a>
                </div>

                <div class="referral-card">
                    <div class="referral-header d-flex justify-content-between align-items-center">
                        <span><i class="fas fa-history me-2"></i> My Referrals</span>
                        <a href="post-job.jsp" class="btn btn-sm btn-outline-primary rounded-pill"><i class="fas fa-plus"></i></a>
                    </div>
                    <div class="p-0">
                        <c:if test="${empty myReferrals}">
                            <div class="text-center text-muted py-4 small">
                                You haven't posted any jobs yet.<br>Share an opportunity to help juniors!
                            </div>
                        </c:if>
                        <ul class="list-group list-group-flush">
                            <c:forEach var="job" items="${myReferrals}">
                                <li class="list-group-item d-flex justify-content-between align-items-center py-3">
                                    <div>
                                        <strong class="d-block text-dark small">${job.companyName}</strong>
                                        <small class="text-muted" style="font-size:0.75rem;">${job.jobRole}</small>
                                    </div>
                                    <c:choose>
                                        <c:when test="${job.status == 'APPROVED'}"><span class="badge bg-success rounded-pill" style="font-size:0.6rem;">Live</span></c:when>
                                        <c:when test="${job.status == 'REJECTED'}"><span class="badge bg-danger rounded-pill" style="font-size:0.6rem;">Rejected</span></c:when>
                                        <c:otherwise><span class="badge bg-warning text-dark rounded-pill" style="font-size:0.6rem;">Pending</span></c:otherwise>
                                    </c:choose>
                                </li>
                            </c:forEach>
                        </ul>
                    </div>
                </div>
            </div>

            <div class="col-lg-8">
                <div class="row g-3">
                    <div class="col-md-6">
                        <a href="alumni" class="feature-card">
                            <div class="icon-circle"><i class="fas fa-users"></i></div>
                            <h5 class="card-title">Alumni Directory</h5>
                            <p class="card-desc">Search and connect with over 1000+ alumni across the globe.</p>
                        </a>
                    </div>
                    <div class="col-md-6">
                        <a href="student-events" class="feature-card">
                            <div class="icon-circle"><i class="fas fa-calendar-alt"></i></div>
                            <h5 class="card-title">Events & Reunions</h5>
                            <p class="card-desc">Register for upcoming meetups, webinars, and college fests.</p>
                        </a>
                    </div>
                    <div class="col-md-6">
                        <div class="feature-card h-100 p-4">
                            <div class="icon-circle"><i class="fas fa-briefcase"></i></div>
                            <h5 class="card-title">Career & Jobs</h5>
                            <p class="card-desc mb-4">Explore opportunities or help juniors get hired.</p>
                            <div class="d-flex gap-2 w-100">
                                <a href="student-events?type=PLACEMENT" class="btn btn-outline-primary flex-fill btn-sm"><i class="fas fa-search me-1"></i> Find</a>
                                <a href="post-job.jsp" class="btn btn-primary flex-fill text-white btn-sm"><i class="fas fa-plus me-1"></i> Refer</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                       <a href="gallery" class="feature-card">
                            <div class="icon-circle"><i class="fas fa-images"></i></div>
                            <h5 class="card-title">Photo Gallery</h5>
                            <p class="card-desc">Relive the golden memories of your campus days.</p>
                        </a>
                    </div>
                </div>
            </div>
            
        </div>
    </div>

    <footer class="text-center">
        <div class="container"><small>&copy; 2025 VCube Alumni Association. All rights reserved.</small></div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>