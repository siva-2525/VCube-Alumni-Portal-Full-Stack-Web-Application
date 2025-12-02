<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <title>Manage Website Content</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root { --primary-color: #003366; --secondary-color: #ff9900; }
        body { font-family: 'Poppins', sans-serif; background-color: #f8f9fa; }
        
        .card-header-vcube { background-color: var(--primary-color); color: white; font-weight: 600; }
        .btn-vcube { background-color: var(--secondary-color); color: white; border: none; font-weight: 600; }
        .btn-vcube:hover { background-color: #e68a00; color: white; }
        
        .nav-pills .nav-link.active { background-color: var(--primary-color); }
        .nav-pills .nav-link { color: var(--primary-color); font-weight: 600; }
    </style>
</head>
<body class="bg-light">

<div class="container mt-5 mb-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3><i class="fas fa-edit text-primary"></i> Manage Homepage Content</h3>
        <a href="${pageContext.request.contextPath}/dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
    </div>

    <ul class="nav nav-pills mb-3" id="pills-tab" role="tablist">
        <li class="nav-item"><button class="nav-link active" data-bs-toggle="pill" data-bs-target="#pills-stories">Success Stories</button></li>
        <li class="nav-item"><button class="nav-link" data-bs-toggle="pill" data-bs-target="#pills-mentors">Mentors</button></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane fade show active" id="pills-stories">
            <div class="row">
                <div class="col-md-4">
                    <div class="card shadow-sm border-0">
                        <div class="card-header card-header-vcube">Add Success Story</div>
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/admin-content" method="post" enctype="multipart/form-data">
                                <input type="hidden" name="formType" value="story">
                                <input name="studentName" class="form-control mb-2" placeholder="Student Name" required>
                                <input name="company" class="form-control mb-2" placeholder="Company" required>
                                <input name="package" class="form-control mb-2" placeholder="Package (e.g. 12 LPA)">
                                <input name="designation" class="form-control mb-2" placeholder="Designation">
                                <input type="file" name="photo" class="form-control mb-3" accept="image/*" required>
                                <button type="submit" class="btn btn-vcube w-100">Add Story</button>
                            </form>
                        </div>
                    </div>
                </div>
                <div class="col-md-8">
                    <div class="card shadow-sm border-0">
                        <div class="card-body p-0">
                            <table class="table table-hover mb-0">
                                <thead class="table-light"><tr><th>Photo</th><th>Name</th><th>Company</th><th>Package</th><th>Action</th></tr></thead>
                                <tbody>
                                    <c:forEach var="s" items="${stories}">
                                        <tr>
                                            <td><img src="${pageContext.request.contextPath}/${s.photoPath}" width="40" height="40" class="rounded-circle" onerror="this.src='https://via.placeholder.com/40'"></td>
                                            <td>${s.studentName}</td>
                                            <td>${s.company}</td>
                                            <td class="text-success fw-bold">${s.salaryPackage}</td>
                                            <td><a href="${pageContext.request.contextPath}/admin-content?action=deleteStory&id=${s.id}" class="btn btn-sm btn-danger" onclick="return confirm('Delete?')"><i class="fas fa-trash"></i></a></td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="tab-pane fade" id="pills-mentors">
             <div class="row">
                <div class="col-md-4">
                    <div class="card shadow-sm border-0">
                        <div class="card-header bg-primary text-white">Add Mentor</div>
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/admin-content" method="post" enctype="multipart/form-data">
                                <input type="hidden" name="formType" value="mentor">
                                <input name="name" class="form-control mb-2" placeholder="Name" required>
                                <input name="expertise" class="form-control mb-2" placeholder="Expertise" required>
                                <input name="experience" class="form-control mb-2" placeholder="Exp">
                                <input type="file" name="photo" class="form-control mb-3" accept="image/*" required>
                                <button type="submit" class="btn btn-primary w-100">Add</button>
                            </form>
                        </div>
                    </div>
                </div>
                <div class="col-md-8">
                    </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>