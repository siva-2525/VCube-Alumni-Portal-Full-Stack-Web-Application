<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<c:if test="${sessionScope.user == null}"><c:redirect url="login.jsp"/></c:if>

<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <title>Photo Gallery - VCube</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet"/>
    
    <style>
        /* --- INTERNAL FIXES --- */
        
        /* 1. Logo Fix: Force specific height */
        .navbar-logo {
            height: 40px !important; /* Forces the logo to be small */
            width: auto;             /* Maintains aspect ratio */
            margin-right: 10px;
            padding: 2px;
            background: white;
            border-radius: 5px;
        }

        /* 2. Gallery Image Styling */
        .gallery-img {
            width: 100%; 
            height: 250px; 
            object-fit: cover;
            border-radius: 10px 10px 0 0; 
            transition: 0.3s;
        }
        
        /* 3. Card Hover Effect */
        .gallery-card {
            border: none; 
            border-radius: 10px; 
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s; 
            overflow: hidden;
            background: white;
        }
        .gallery-card:hover { 
            transform: translateY(-5px); 
            box-shadow: 0 10px 25px rgba(0,0,0,0.1); 
        }
        
        /* 4. Admin Delete Button (Hidden by default, visible on hover) */
        .btn-delete {
            position: absolute; 
            top: 10px; 
            right: 10px;
            background: rgba(220, 53, 69, 0.9); /* Red color */
            color: white; 
            border: none;
            border-radius: 50%; 
            width: 35px; 
            height: 35px;
            display: flex; 
            align-items: center; 
            justify-content: center;
            opacity: 0; 
            transition: 0.3s;
            cursor: pointer;
            text-decoration: none; /* Removes underline from link */
        }
        .btn-delete:hover {
            background: #c82333; 
            color: white;
        }
        .gallery-card:hover .btn-delete { 
            opacity: 1; 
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
                <span style="font-weight: 700; color: #003366; font-size: 1.2rem;">VCUBE ALUMNI</span>
            </a>
            
            <div class="ms-auto">
                <c:choose>
                    <c:when test="${sessionScope.user.role == 'ADMIN'}">
                        <a href="dashboard.jsp" class="btn btn-outline-secondary btn-sm">
                            <i class="fas fa-arrow-left me-1"></i> Back to Admin
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="main-menu.jsp" class="btn btn-outline-secondary btn-sm">
                            <i class="fas fa-arrow-left me-1"></i> Back to Dashboard
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </nav>

    <div class="container mt-5 mb-5">
        <h3 class="text-center mb-4" style="color: #003366; font-weight: 700; border-bottom: 3px solid #ff9900; display: inline-block; padding-bottom: 5px;">
            Campus Life & Events
        </h3>
        <div class="text-center w-100 mb-5"></div> <c:if test="${sessionScope.user.role == 'ADMIN'}">
            <div class="card p-4 mb-5 border-0 shadow-sm bg-white">
                <h5 class="text-primary mb-3"><i class="fas fa-cloud-upload-alt"></i> Upload New Photo</h5>
                <form action="gallery" method="post" enctype="multipart/form-data" class="row g-3">
                    <div class="col-md-4">
                        <input type="file" name="photo" class="form-control" accept="image/*" required>
                    </div>
                    <div class="col-md-3">
                        <input name="caption" class="form-control" placeholder="Caption (e.g. Convocation)">
                    </div>
                    <div class="col-md-3">
                        <select name="category" class="form-select">
                            <option value="EVENTS">Events</option>
                            <option value="CAMPUS">Campus</option>
                            <option value="CONVOCATION">Convocation</option>
                        </select>
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-success w-100">Upload</button>
                    </div>
                </form>
            </div>
        </c:if>

        <div class="row g-4">
            <c:forEach var="img" items="${images}">
                <div class="col-md-4 col-sm-6">
                    <div class="gallery-card h-100 position-relative">
                        
                        <c:choose>
                            <c:when test="${fn:startsWith(img.imagePath, 'http')}">
                                <img src="${img.imagePath}" class="gallery-img">
                            </c:when>
                            <c:otherwise>
                                <img src="${pageContext.request.contextPath}/${img.imagePath}" class="gallery-img">
                            </c:otherwise>
                        </c:choose>

                        <div class="p-3">
                            <h6 class="fw-bold text-dark mb-1">${img.caption}</h6>
                            <small class="badge bg-secondary">${img.category}</small>
                        </div>

                        <c:if test="${sessionScope.user.role == 'ADMIN'}">
                            <a href="gallery?action=delete&id=${img.id}" class="btn-delete" onclick="return confirm('Delete this photo?')">
                                <i class="fas fa-trash"></i>
                            </a>
                        </c:if>

                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

</body>
</html>