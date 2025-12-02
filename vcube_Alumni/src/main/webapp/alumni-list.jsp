<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %> 
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Alumni Directory - VCube</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        /* --- GLOBAL THEME --- */
        :root {
            --primary-color: #003366; 
            --secondary-color: #ff9900; 
            --light-bg: #f8f9fa;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--light-bg);
        }

        /* --- NAVBAR STYLES --- */
        .navbar {
            background-color: white !important; 
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            padding: 10px 0;
        }
        
        .navbar-brand {
            font-weight: 800;
            color: var(--primary-color) !important;
            font-size: 22px;
            display: flex;
            align-items: center;
        }

        /* --- THE FIX IS HERE: LOGO STYLE --- */
        .navbar-logo {
            height: 40px; 
            margin-right: 10px; 
            padding: 2px; 
            border-radius: 5px; 
            background: white;
        }

        .nav-link {
            color: #333 !important;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
            transition: color 0.3s;
        }
        
        .nav-link:hover, .nav-link.active {
            color: var(--secondary-color) !important;
        }

        /* --- PAGE CONTENT STYLES --- */
        .card {
            border: none;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            border-radius: 10px;
        }
        
        .table-hover tbody tr:hover {
            background-color: rgba(0, 51, 102, 0.05);
        }
        
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        .btn-primary:hover {
            background-color: #002244;
        }
        
        .btn-warning {
            background-color: var(--secondary-color);
            border: none;
            color: white;
            font-weight: 600;
        }
        .btn-warning:hover {
            background-color: #e68a00;
            color: white;
        }
    </style>
</head>
<body class="bg-light">

    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <img src="https://images.speedycourse.com/18b9ef37-e884-4b8f-85f1-b3246f9566c2-20240828130618458.png?scale=down&w=200&h=200&mode=pad&quality=80&bgcolor=fff" 
                     alt="VCube Logo"
                     class="navbar-logo"> <span>VCUBE ALUMNI</span>
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item"><a class="nav-link" href="home">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Courses</a></li>
                    <li class="nav-item"><a class="nav-link active" href="alumni">Directory</a></li> 
                    <li class="nav-item"><a class="nav-link" href="#">Placements</a></li>
                    
                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <li class="nav-item dropdown ms-3">
                                <a class="nav-link dropdown-toggle btn btn-light px-3 rounded-pill border" href="#" role="button" data-bs-toggle="dropdown">
                                    <i class="fas fa-user-circle me-1 text-primary"></i> ${sessionScope.user.name}
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end shadow border-0">
                                    <li>
                                        <a class="dropdown-item" href="${sessionScope.user.role == 'ADMIN' ? 'dashboard.jsp' : 'main-menu.jsp'}">
                                            <i class="fas fa-tachometer-alt me-2 text-secondary"></i> Dashboard
                                        </a>
                                    </li>
                                    <li><hr class="dropdown-divider"></li>
                                    <li>
                                        <a class="dropdown-item text-danger" href="logout">
                                            <i class="fas fa-sign-out-alt me-2"></i> Logout
                                        </a>
                                    </li>
                                </ul>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item ms-2">
                                <a class="nav-link btn btn-primary text-white px-4 rounded-pill" href="login.jsp" style="color: white !important;">
                                    Login
                                </a>
                            </li>
                        </c:otherwise>
                    </c:choose>
                    
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        
        <div class="card p-4 mb-4">
            <h5 class="mb-3 text-secondary fw-bold"><i class="fas fa-filter me-2"></i>Find Alumni</h5>
            <form action="alumni" method="get" class="row g-3">
                <div class="col-md-3">
                    <select name="year" class="form-select">
                        <option value="">Select Year</option>
                        <option value="2025">2025</option>
                        <option value="2024">2024</option>
                        <option value="2023">2023</option>
                    </select>
                </div>
                <div class="col-md-3">
                    <select name="branch" class="form-select">
                        <option value="">Select Branch</option>
                        <option value="CSE">CSE</option>
                        <option value="ECE">ECE</option>
                        <option value="EEE">EEE</option>
                        <option value="MECH">MECH</option>
                        <option value="CIVIL">CIVIL</option>
                    </select>
                </div>
                <div class="col-md-4">
                    <input type="text" name="search" class="form-control" placeholder="Search by Name...">
                </div>
                <div class="col-md-2">
                    <button type="submit" class="btn btn-warning w-100">
                        <i class="fas fa-search me-2"></i> Search
                    </button>
                </div>
            </form>
        </div>

        <div class="card shadow-sm">
            <div class="table-responsive">
                <table class="table table-hover bg-white mb-0 align-middle">
                    <thead class="table-light">
                        <tr>
                            <th class="py-3 ps-4">#</th>
                            <th class="py-3">Name</th>
                            <th class="py-3">Branch</th>
                            <th class="py-3">Year</th>
                            <th class="py-3">Company</th>
                            <th class="py-3 text-center">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:if test="${empty alumniList}">
                            <tr>
                                <td colspan="6" class="text-center py-5 text-muted">
                                    <i class="fas fa-user-slash fa-3x mb-3 text-secondary opacity-50"></i><br>
                                    No alumni found matching your criteria.
                                </td>
                            </tr>
                        </c:if>

                        <c:forEach var="a" items="${alumniList}" varStatus="status">
                            <tr>
                                <td class="ps-4 text-muted">${status.count}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty a.profilePic}">
                                            <img src="${pageContext.request.contextPath}/${a.profilePic}"
                                                width="40" height="40" class="rounded-circle me-2 border"
                                                style="object-fit: cover;"
                                                onerror="this.src='https://cdn-icons-png.flaticon.com/512/3135/3135715.png'">
                                        </c:when>
                                        <c:otherwise>
                                            <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
                                                width="40" height="40" class="rounded-circle me-2 border">
                                        </c:otherwise>
                                    </c:choose>
                                    <span class="fw-bold text-dark">${a.name}</span>
                                </td>
                                <td><span class="badge bg-light text-dark border">${a.branch}</span></td>
                                <td>${a.passoutYear}</td>
                                <td class="text-primary fw-bold">${a.company}</td>
                                <td class="text-center">
                                    <a href="alumni-view?id=${a.id}" class="btn btn-sm btn-outline-primary rounded-pill px-3">
                                        View Profile
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>